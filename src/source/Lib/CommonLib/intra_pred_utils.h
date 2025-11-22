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

#pragma once

#include <map>
#include <string>
#include <fstream>
#include "CommonDef.h"

#if JVET_AB0149_INTRA_PRED
int decide_target_patch_small(const SizeNn& pair_height_width, bool& is_target_patch_small);

inline int decide_fully_connected(const SizeNn& pair_height_width, bool& is_fully_connected)
{
    bool is_target_patch_small = false;
    const int error_code = decide_target_patch_small(pair_height_width, is_target_patch_small);
    if (error_code < 0)
    {
        return -1;
    }
    is_fully_connected = true || is_target_patch_small;
    return 0;
}

template<typename T>
int fill_systematically(const T* const ptr_array_2d_original, T* const ptr_array_2d_out, const int& height_array, const int& width_array, const int& idx_column_start)
{
    if (ptr_array_2d_original == nullptr)
    {
        std::cerr << "`ptr_array_2d_original` is equal to `nullptr`." << std::endl;
        return -1;
    }
    if (ptr_array_2d_out == nullptr)
    {
        std::cerr << "`ptr_array_2d_out` is equal to `nullptr`." << std::endl;
        return -1;
    }
    if ((width_array - idx_column_start) % 2 != 0)
    {
        std::cerr << "`width_array` - `idx_column_start` is not divisible by 2." << std::endl;
        return -1;
    }
    int i = 0;
    int j = 0;
    const T* ptr_temp_original = ptr_array_2d_original;
    T* ptr_temp_out = ptr_array_2d_out;
    for (i = 0; i < height_array; i++)
    {
        for (j = 0; j < width_array; j++)
        {
            if (j < idx_column_start)
            {
                ptr_temp_out[j] = ptr_temp_original[j];
            }
            else
            {
                ptr_temp_out[j] = ptr_temp_original[width_array - 1 - j + idx_column_start];
            }
        }
        ptr_temp_original += width_array;
        ptr_temp_out += width_array;
    }
    return 0;
}

int fill_map_pair_ints_string_from_string(std::map<SizeNn, std::string>& map_pair_ints_string, const std::string& description_pair_ints_string, const std::string& delimiters_elements, const std::string& delimiters_key_value, const std::string& prefix_common);

void remove_leading_trailing_whitespaces(std::string& string_to_be_modified);

void split_string(std::vector<std::string>& vector_substrings, const std::string& input_string, const std::string& delimiters);
#endif
#if JVET_AB0149_INTRA_PRED || JVET_AB0149_ACTIVATE_WRITER_BLOCK_STATS
unsigned int get_size_context_border(const unsigned int& dimension);

void get_sizes_context_borders(const std::pair<unsigned int, unsigned int>& pair_height_width, std::pair<unsigned int, unsigned int>& pair_sizes_ctx_borders);
#endif
