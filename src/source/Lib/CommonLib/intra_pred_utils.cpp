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

#include <regex>
#include "intra_pred_utils.h"

#if JVET_AB0149_INTRA_PRED
#include "intra_pred_extraction_context.h"

int fill_map_pair_ints_string_from_string(std::map<SizeNn, std::string>& map_pair_ints_string, const std::string& description_pair_ints_string, const std::string& delimiters_elements, const std::string& delimiters_key_value, const std::string& prefix_common)
{
    if (!map_pair_ints_string.empty())
    {
        std::cerr << "`map_pair_ints_string` is not empty." << std::endl;
        return -1;
    }
    std::vector<std::string> vector_elements;
    split_string(vector_elements, description_pair_ints_string, delimiters_elements);
    std::vector<std::string> vector_key_value;
    SizeNn pair_ints_key(0, 0);
    int storage = 0;
    std::string value_string = "";
    for (std::vector<std::string>::const_iterator it{vector_elements.begin()}; it != vector_elements.end(); it++)
    {
        split_string(vector_key_value, *it, delimiters_key_value);
        if (vector_key_value.size() != 3)
        {
            std::cerr << "The string " << *it << " is not split into 3 strings using the delimiters " << delimiters_key_value << "." << std::endl;
            return -1;
        }
        storage = std::stoi(vector_key_value.at(0));
        if (storage < 0)
        {
            std::cerr << "A key integer is not positive." << std::endl;
            return -1;
        }
        pair_ints_key.first = static_cast<unsigned int>(storage);
        storage = std::stoi(vector_key_value.at(1));
        if (storage < 0)
        {
            std::cerr << "A key integer is not positive." << std::endl;
            return -1;
        }
        pair_ints_key.second = static_cast<unsigned int>(storage);
        value_string = vector_key_value.at(2);
        remove_leading_trailing_whitespaces(value_string);
        map_pair_ints_string[pair_ints_key] = prefix_common + value_string;
        vector_key_value.clear();
    }
    return 0;
}

int decide_target_patch_small(const SizeNn& pair_height_width, bool& is_target_patch_small)
{
    if (pair_height_width.first <= 0 || pair_height_width.first > 128)
    {
        std::cerr << "`pair_height_width.first` does not belong to ]0, 128]." << std::endl;
        return -1;
    }
    if (pair_height_width.second <= 0 || pair_height_width.second > 128)
    {
        std::cerr << "`pair_height_width.second` does not belong to ]0, 128]." << std::endl;
        return -1;
    }
    if (pair_height_width.first % 4 != 0)
    {
        std::cerr << "`pair_height_width.first` is not divisible by 4." << std::endl;
        return -1;
    }
    if (pair_height_width.second % 4 != 0)
    {
        std::cerr << "`pair_height_width.second` is not divisible by 4." << std::endl;
        return -1;
    }
    is_target_patch_small = pair_height_width.first <= 8 || pair_height_width.second <= 8;
    return 0;
}

int get_nb_lines_individual_dimension(const unsigned int& dimension, unsigned int& nb_lines)
{
    if (dimension % 2 != 0)
    {
        std::cerr << "`dimension` is not divisible by 2." << std::endl;
        return -1;
    }
    nb_lines = dimension > 8 ? dimension/2 : dimension;
    return 0;
}

int get_nb_lines(const SizeNn& pair_height_width, SizeNn& pair_nb_lines)
{
    bool is_target_patch_small = false;
    const int error_code = decide_target_patch_small(pair_height_width, is_target_patch_small);
    if (error_code < 0)
    {
        return -1;
    }
    if (is_target_patch_small && pair_height_width.first*pair_height_width.second < 256)
    {
        const unsigned int minimum = pair_height_width.first < pair_height_width.second ? pair_height_width.first : pair_height_width.second;
        pair_nb_lines.first = minimum;
        pair_nb_lines.second = minimum;
    }
    else
    {
        if (get_nb_lines_individual_dimension(pair_height_width.first, pair_nb_lines.first) < 0)
        {
            return -1;
        }
        if (get_nb_lines_individual_dimension(pair_height_width.second, pair_nb_lines.second) < 0)
        {
            return -1;
        }
    }
    return 0;
}

void remove_leading_trailing_whitespaces(std::string& string_to_be_modified)
{
    const std::size_t index_position_first{string_to_be_modified.find_first_not_of(" \t\f\v\n\r")};
    string_to_be_modified.erase(0, index_position_first);
    const std::size_t index_position_last{string_to_be_modified.find_last_not_of(" \t\f\v\n\r")};
    string_to_be_modified.erase(index_position_last + 1);
}

void split_string(std::vector<std::string>& vector_substrings, const std::string& input_string, const std::string& delimiters)
{
    const std::regex reg{"[" + delimiters + "]+"};
    std::sregex_token_iterator it(input_string.begin(), input_string.end(), reg, -1);
    const std::sregex_token_iterator it_end;
    for (; it != it_end; it++)
    {
        vector_substrings.push_back(it->str());
    }
}
#endif

#if JVET_AB0149_INTRA_PRED || JVET_AB0149_ACTIVATE_WRITER_BLOCK_STATS
unsigned int get_size_context_border(const unsigned int& dimension)
{
    if (dimension == 4 || dimension == 8)
    {
        return 2*dimension + 4;
    }
    else
    {
        return 2*dimension;
    }
}

void get_sizes_context_borders(const std::pair<unsigned int, unsigned int>& pair_height_width, std::pair<unsigned int, unsigned int>& pair_sizes_ctx_borders)
{
    pair_sizes_ctx_borders.first = get_size_context_border(pair_height_width.first);
    pair_sizes_ctx_borders.second = get_size_context_border(pair_height_width.second);
}
#endif
