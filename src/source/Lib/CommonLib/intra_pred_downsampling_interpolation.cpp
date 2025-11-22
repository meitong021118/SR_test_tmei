/* The copyright in this software is being made available under the BSD
* License, included below. This software may be subject to other third party
* and contributor rights, including patent rights, and no such rights are
* granted under this license.
*
* Copyright (c) 2010-2022, ITU/ISO/IEC
* All rights reserved.
*
* Redistribution and use in source and binary forms, with or without
* modification, are permitted provided that the following conditions are met:
*
*  * Redistributions of source code must retain the above copyright notice,
*    this list of conditions and the following disclaimer.
*  * Redistributions in binary form must reproduce the above copyright notice,
*    this list of conditions and the following disclaimer in the documentation
*    and/or other materials provided with the distribution.
*  * Neither the name of the ITU/ISO/IEC nor the names of its contributors may
*    be used to endorse or promote products derived from this software without
*    specific prior written permission.
*
* THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS"
* AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
* IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE
* ARE DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS
* BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
* CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF
* SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS
* INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN
* CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE)
* ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF
* THE POSSIBILITY OF SUCH DAMAGE.
*/

#include "intra_pred_downsampling_interpolation.h"

#if JVET_AB0149_INTRA_PRED
#if JVET_AI0130_COMB_NN_INTRA
int are_splits_horizontal_vertical_allowed(const std::vector<std::pair<unsigned int, unsigned int>>& vector_pairs_height_width, const unsigned int& height_unsplit, const unsigned int& width_unsplit, const bool& is_nn_isp_restricted, const bool& is_septree, bool& is_split_horizontal_allowed, bool& is_split_vertical_allowed)
{
    is_split_horizontal_allowed = false;
    is_split_vertical_allowed = false;
    if (!is_septree || height_unsplit < 4 || width_unsplit < 4 || (height_unsplit != 4 && width_unsplit != 4) || (is_nn_isp_restricted ? height_unsplit <= 16 && width_unsplit <= 16 : false))
    {
        return 0;
    }
    if (height_unsplit % 4 != 0)
    {
        std::cerr << "`height_unsplit` is larger than 4 and `height_unsplit` is not divisible by 4." << std::endl;
        return -1;
    }
    if (width_unsplit % 4 != 0)
    {
        std::cerr << "`width_unsplit` is larger than 4 and `width_unsplit` is not divisible by 4." << std::endl;
        return -1;
    }
    transformations_context_prediction transfos;
    const unsigned int height_divided_4 = height_unsplit/4;
    const unsigned int width_divided_4 = width_unsplit/4;
    if (height_divided_4 >= 4)
    {
        const std::pair<unsigned int, unsigned int> pair_height_width_before_tr(height_divided_4, width_unsplit);
        is_split_horizontal_allowed = find_equivalent_p(vector_pairs_height_width, pair_height_width_before_tr, transfos);
    }
    if (width_divided_4 >= 4)
    {
        const std::pair<unsigned int, unsigned int> pair_height_width_before_tr(height_unsplit, width_divided_4);
        is_split_vertical_allowed = find_equivalent_p(vector_pairs_height_width, pair_height_width_before_tr, transfos);
    }
    return 0;
}
#endif

bool find_equivalent_p(const std::vector<SizeNn>& vector_pairs_height_width, const SizeNn& pair_height_width_before_tr, transformations_context_prediction& transfos)
{
    auto it = std::find(vector_pairs_height_width.begin(), vector_pairs_height_width.end(), pair_height_width_before_tr);
    if (it != vector_pairs_height_width.end())
    {
        transfos.pair_height_width_after_tr = pair_height_width_before_tr;
        transfos.factor_downsampling_horizontal = 1;
        transfos.factor_downsampling_vertical = 1;
        transfos.is_transposed = false;
        return true;
    }
    SizeNn pair_height_width_temp{pair_height_width_before_tr.second, pair_height_width_before_tr.first};
    it = std::find(vector_pairs_height_width.begin(), vector_pairs_height_width.end(), pair_height_width_temp);
    if (it != vector_pairs_height_width.end())
    {
        transfos.pair_height_width_after_tr = pair_height_width_temp;
        transfos.factor_downsampling_horizontal = 1;
        transfos.factor_downsampling_vertical = 1;
        transfos.is_transposed = true;
        return true;
    }
    const bool is_8_32 = pair_height_width_before_tr.first == 8 && pair_height_width_before_tr.second == 32, is_32_8 = pair_height_width_before_tr.first == 32 && pair_height_width_before_tr.second == 8;
    if (is_8_32 || is_32_8)
    {
        pair_height_width_temp.first = 8;
        pair_height_width_temp.second = 16;
        it = std::find(vector_pairs_height_width.begin(), vector_pairs_height_width.end(), pair_height_width_temp);
        if (it != vector_pairs_height_width.end())
        {
            transfos.pair_height_width_after_tr = pair_height_width_temp;
            transfos.factor_downsampling_horizontal = is_8_32 ? 2 : 1;
            transfos.factor_downsampling_vertical = is_8_32 ? 1 : 2;
            transfos.is_transposed = is_32_8;
            return true;
        }
        pair_height_width_temp.first = 16;
        pair_height_width_temp.second = 8;
        it = std::find(vector_pairs_height_width.begin(), vector_pairs_height_width.end(), pair_height_width_temp);
        if (it != vector_pairs_height_width.end())
        {
            transfos.pair_height_width_after_tr = pair_height_width_temp;
            transfos.factor_downsampling_horizontal = is_8_32 ? 2 : 1;
            transfos.factor_downsampling_vertical = is_8_32 ? 1 : 2;
            transfos.is_transposed = is_8_32;
            return true;
        }
    }
    if ((pair_height_width_before_tr.first == 128 && pair_height_width_before_tr.second == 128) || (pair_height_width_before_tr.first == 64 && pair_height_width_before_tr.second == 64) || (pair_height_width_before_tr.first == 32 && pair_height_width_before_tr.second == 32)|| (pair_height_width_before_tr.first == 16 && pair_height_width_before_tr.second == 32)|| (pair_height_width_before_tr.first == 32 && pair_height_width_before_tr.second == 16))
    {
        pair_height_width_temp.first = 16;
        pair_height_width_temp.second = 16;
        it = std::find(vector_pairs_height_width.begin(), vector_pairs_height_width.end(), pair_height_width_temp);
        if (it != vector_pairs_height_width.end())
        {
            transfos.pair_height_width_after_tr = pair_height_width_temp;
            transfos.factor_downsampling_horizontal = pair_height_width_before_tr.second/16;
            transfos.factor_downsampling_vertical = pair_height_width_before_tr.first/16;
            transfos.is_transposed = false;
            return true;
        }
    }
    return false;
}
#endif
