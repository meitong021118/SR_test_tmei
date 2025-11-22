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

#ifndef INTRA_PRED_DOWNSAMPLING_INTERPOLATION_H
#define INTRA_PRED_DOWNSAMPLING_INTERPOLATION_H

#include <cmath>
#include "CommonDef.h"

#if JVET_AB0149_INTRA_PRED
struct transformations_context_prediction
{
    SizeNn pair_height_width_after_tr;
    int factor_downsampling_vertical;
    int factor_downsampling_horizontal;
    bool is_transposed;
};

template<typename T>
T divide_integers_closest(const T& value, const T& divisor)
{
    const bool are_opposite_signs = (value < 0 && divisor > 0) || (value > 0 && divisor < 0);
    return (value + (are_opposite_signs ? -1 : 1)*(divisor/2))/divisor;
}

template <typename T>
int redPrimary(const T* ptr_top_left_rectangle, const int factor_downsampling_vertical, const int factor_downsampling_horizontal, const int stride_picture, T& value_downsampling)
{
    if (ptr_top_left_rectangle == nullptr)
    {
        std::cerr << "`ptr_top_left_rectangle` is equal to `nullptr`." << std::endl;
        return -1;
    }
    if (factor_downsampling_vertical < 1)
    {
        std::cerr << "`factor_downsampling_vertical` is not larger than 1." << std::endl;
        return -1;
    }
    if (factor_downsampling_horizontal < 1)
    {
        std::cerr << "`factor_downsampling_horizontal` is not larger than 1." << std::endl;
        return -1;
    }
    if (factor_downsampling_horizontal > stride_picture)
    {
        std::cerr << "`factor_downsampling_horiontal` is not smaller than `stride_picture`." << std::endl;
        return -1;
    }
    if (factor_downsampling_vertical == 1 && factor_downsampling_horizontal == 1)
    {
        value_downsampling = ptr_top_left_rectangle[0];
    }
    else
    {
        int accumulation = 0;
        int i = 0;
        int j = 0;
        for (i = 0; i < factor_downsampling_vertical; i++)
        {
            for (j = 0; j < factor_downsampling_horizontal; j++)
            {
                accumulation += ptr_top_left_rectangle[j];
            }
            ptr_top_left_rectangle += stride_picture;
        }
        value_downsampling = static_cast<T>(divide_integers_closest(accumulation, factor_downsampling_vertical*factor_downsampling_horizontal));
    }
    return 0;
}

#if JVET_AI0130_COMB_NN_INTRA
int are_splits_horizontal_vertical_allowed(const std::vector<std::pair<unsigned int, unsigned int>>& vector_pairs_height_width, const unsigned int& height_unsplit, const unsigned int& width_unsplit, const bool& is_nn_isp_restricted, const bool& is_septree, bool& is_split_horizontal_allowed, bool& is_split_vertical_allowed);
#endif

bool find_equivalent_p(const std::vector<SizeNn>& vector_pairs_height_width, const SizeNn& pair_height_width_before_tr, transformations_context_prediction& transfos);

template <typename T>
int ulSecondary(const T* const ptr_src, T* const ptr_dst, const T* const ptr_boundary, const int size_dim_src_upsampled, const int size_dim_src_orth, const int step_src_upsampled, const int step_src_orth, const int step_dst_upsampled, const int step_dst_orth, const int step_boundary, const int factor_upsampling)
{
    if (ptr_src == nullptr)
    {
        std::cerr << "`ptr_src` is equal to `nullptr`." << std::endl;
        return -1;
    }
    if (ptr_dst == nullptr)
    {
        std::cerr << "`ptr_dst` is equal to `nullptr`." << std::endl;
        return -1;
    }
    if (ptr_boundary == nullptr)
    {
        std::cerr << "`ptr_boundary` is equal to `nullptr`." << std::endl;
        return -1;
    }
    if (factor_upsampling < 1)
    {
        std::cerr << "`factor_upsampling` is strictly smaller than 1." << std::endl;
        return -1;
    }
    const T* ptr_src_temp = ptr_src;
    T* ptr_dst_temp = ptr_dst;
    const T* ptr_boundary_temp = ptr_boundary;
    const T* ptr_before = nullptr;
    const T* ptr_after = nullptr;
    T* ptr_current_dst = nullptr;
    int i = 0;
    int j = 0;
    int k = 0;
    for (i = 0; i < size_dim_src_orth; i++)
    {
        ptr_before = ptr_boundary_temp;
        ptr_after = ptr_src_temp;
        ptr_current_dst = ptr_dst_temp;
        for (j = 0; j < size_dim_src_upsampled; j++)
        {
            for (k = 1; k <= factor_upsampling; k++)
            {
                *ptr_current_dst = divide_integers_closest<int>((factor_upsampling - k)*(*ptr_before) + k*(*ptr_after), factor_upsampling);
                ptr_current_dst += step_dst_upsampled;
            }
            ptr_before = ptr_after;
            ptr_after += step_src_upsampled;
        }
        ptr_src_temp += step_src_orth;
        ptr_dst_temp += step_dst_orth;
        ptr_boundary_temp += step_boundary;
    }
    return 0;
}

template <typename T>
int ulPrimary(const T* const ptr_src, T* const ptr_dst, const T* const ptr_boundary_left, const T* const ptr_boundary_above, const int height_target, const int width_target, const int stride_src, const int stride_dst, const int stride_boundary_left, const int factor_upsampling_vertical, const int factor_upsampling_horizontal, const bool is_transposed)
{
    if (height_target % factor_upsampling_vertical != 0)
    {
        std::cerr << "`height_target` is not divisible by `factor_upsampling_vertical`." << std::endl;
        return -1;
    }
    if (width_target % factor_upsampling_horizontal != 0)
    {
        std::cerr << "`width_target` is not divisible by `factor_upsampling_horizontal`." << std::endl;
        return -1;
    }
    const int height_target_src = height_target/factor_upsampling_vertical;
    const int width_target_src = width_target/factor_upsampling_horizontal;
    int step_src_upsampled = is_transposed ? stride_src : 1;
    int step_src_orth = is_transposed ? 1 : stride_src;
    T* const ptr_dst_shifted = ptr_dst + stride_dst*(factor_upsampling_vertical - 1);
    const T* const ptr_boundary_left_shifted = ptr_boundary_left + stride_boundary_left*(factor_upsampling_vertical - 1);
    int error_code = ulSecondary(ptr_src, ptr_dst_shifted, ptr_boundary_left_shifted, width_target_src, height_target_src, step_src_upsampled, step_src_orth, 1, stride_dst*factor_upsampling_vertical, stride_boundary_left*factor_upsampling_vertical, factor_upsampling_horizontal);
    if (error_code < 0)
    {
        return -1;
    }
    const T* ptr_src_shifted = nullptr;
    int size_dim_src_upsampled = 0;
    int size_dim_src_orth = 0;
    if (factor_upsampling_horizontal > 1)
    {
        ptr_src_shifted = ptr_dst_shifted;
        size_dim_src_upsampled = height_target_src;
        size_dim_src_orth = width_target;
        step_src_upsampled = stride_dst*factor_upsampling_vertical;
        step_src_orth = 1;
    }
    else
    {
        ptr_src_shifted = ptr_src;
        size_dim_src_upsampled = height_target_src;
        size_dim_src_orth = width_target_src;
        step_src_upsampled = is_transposed ? 1 : stride_src;
        step_src_orth = is_transposed ? stride_src : 1;
    }
    error_code = ulSecondary(ptr_src_shifted, ptr_dst, ptr_boundary_above, size_dim_src_upsampled, size_dim_src_orth, step_src_upsampled, step_src_orth, stride_dst, 1, 1, factor_upsampling_vertical);
    if (error_code < 0)
    {
        return -1;
    }
    return 0;
}

template<typename T, typename DSMALL>
T change_opt_init(const DSMALL& value, const DSMALL& divisor, const DSMALL& meanContext, const DSMALL& maximum)
{
    if (std::is_integral<DSMALL>::value)
    {
         return static_cast<T>(std::max<DSMALL>(0, std::min<DSMALL>(maximum, meanContext + divide_integers_closest(value, divisor))));
    }
    else
    {
        return static_cast<T>(std::nearbyint(std::max<DSMALL>(0, std::min<DSMALL>(maximum, meanContext + value/divisor))));
    }
}

template<typename T, typename DSMALL>
int change_opt_intermediate(const DSMALL* const ptr_src, T* const ptr_dst, const int& height_image, const int& width_image, const int& stride_src, const int& stride_dst, const DSMALL& divisor, const DSMALL& meanContext, const DSMALL& maximum)
{
    if (ptr_src == nullptr)
    {
        std::cerr << "`ptr_src` is equal to `nullptr`." << std::endl;
        return -1;
    }
    if (ptr_dst == nullptr)
    {
        std::cerr << "`ptr_dst` is equal to `nullptr`." << std::endl;
        return -1;
    }
    if (stride_src < height_image && stride_src < width_image)
    {
        std::cerr << "`stride_src` is strictly smaller than both `height_image` and `width_image`." << std::endl;
        return -1;
    }
    if (stride_dst < height_image && stride_dst < width_image)
    {
        std::cerr << "`stride_dst` is strictly smaller than both `height_image` and `width_image`." << std::endl;
        return -1;
    }
    const DSMALL* ptr_src_temp = ptr_src;
    T* ptr_dst_temp = ptr_dst;
    int i = 0;
    int j = 0;
    for (i = 0; i < height_image; i++)
    {
        for (j = 0; j < width_image; j++)
        {
            ptr_dst_temp[j] = change_opt_init<T, DSMALL>(ptr_src_temp[j], divisor, meanContext, maximum);
        }
        ptr_src_temp += stride_src;
        ptr_dst_temp += stride_dst;
    }
    return 0;
}

template<typename T, typename DSMALL>
int change_opt_last(const DSMALL* const ptr_before_upsampling, T* const ptr_intermediate, T* const ptr_after_upsampling, const T* const ptr_boundary_left, const T* const ptr_boundary_above, const int& height_target, const int& width_target, const int& stride_before_upsampling, const int& stride_intermediate, const int& stride_after_upsampling, const int& stride_boundary_left, const int& factor_upsampling_vertical, const int& factor_upsampling_horizontal, const DSMALL& divisor, const DSMALL& meanContext, const DSMALL& maximum, const bool& is_transposed)
{
    if (height_target % factor_upsampling_vertical != 0)
    {
        std::cerr << "`height_target` is not divisible by `factor_upsampling_vertical`" << std::endl;
        return -1;
    }
    if (width_target % factor_upsampling_horizontal != 0)
    {
        std::cerr << "`width_target` is not divisible by `factor_upsampling_horizontal`" << std::endl;
        return -1;
    }
    const int height_target_src = height_target/factor_upsampling_vertical;
    const int width_target_src = width_target/factor_upsampling_horizontal;
    const int height_target_tr = is_transposed ? width_target_src : height_target_src;
    const int width_target_tr = is_transposed ? height_target_src : width_target_src;
    int error_code = change_opt_intermediate(ptr_before_upsampling, ptr_intermediate, height_target_tr, width_target_tr, stride_before_upsampling, stride_intermediate, divisor, meanContext, maximum);
    if (error_code < 0)
    {
        return -1;
    }
    error_code = ulPrimary(ptr_intermediate, ptr_after_upsampling, ptr_boundary_left, ptr_boundary_above, height_target, width_target, stride_intermediate, stride_after_upsampling, stride_boundary_left, factor_upsampling_vertical, factor_upsampling_horizontal, is_transposed);
    if (error_code < 0)
    {
        return -1;
    }
    return 0;
}
#endif

#endif
