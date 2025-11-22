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

#include <fstream>
#include "intra_pred_extraction_context.h"
#if JVET_AB0149_INTRA_PRED
#include "intra_pred_sadl.h"
#include <sadl/model.h>

int fill_map_height_width_target_model(std::map<SizeNn, sadl::Model<TypeSadlIntra>>& map_height_width_target_model, const std::vector<SizeNn>& vector_pairs_height_width)
{
    for (std::vector<SizeNn>::const_iterator it{vector_pairs_height_width.begin()}; it != vector_pairs_height_width.end(); it++)
    {
        if (map_height_width_target_model.find(*it) != map_height_width_target_model.end())
        {
            std::cerr << "The key being a pair of height of target patch " << it->first << " and width " << it->second << " already exists in the map of models." << std::endl;
            return -1;
        }
        map_height_width_target_model.insert(std::make_pair(*it, sadl::Model<TypeSadlIntra>()));
    }
    return 0;
}

int insert_vector_tensors_input_convolutional(std::map<SizeNn, std::vector<sadl::Tensor<TypeSadlIntra>>>& map_height_width_target_vector_tensors_input, const SizeNn& pair_height_width)
{
    if (map_height_width_target_vector_tensors_input.find(pair_height_width) != map_height_width_target_vector_tensors_input.end())
    {
        std::cerr << "The key being a pair of height of target patch " << pair_height_width.first << " and width " << pair_height_width.second << " already exists in the map of vectors of input tensors." << std::endl;
        return -1;
    }
    SizeNn pair_nb_lines(0, 0);
    const int error_code = get_nb_lines(pair_height_width, pair_nb_lines);
    if (error_code < 0)
    {
        return -1;
    }
    std::pair<unsigned int, unsigned int> pair_sizes_ctx_borders(0, 0);
    get_sizes_context_borders(pair_height_width, pair_sizes_ctx_borders);
    map_height_width_target_vector_tensors_input.insert(std::make_pair(pair_height_width, std::vector<sadl::Tensor<TypeSadlIntra>>{sadl::Tensor<TypeSadlIntra>(sadl::Dimensions{{1, static_cast<int>(pair_nb_lines.first), static_cast<int>(pair_nb_lines.second + pair_sizes_ctx_borders.second), 1}}), sadl::Tensor<TypeSadlIntra>(sadl::Dimensions{{1, static_cast<int>(pair_sizes_ctx_borders.first), static_cast<int>(pair_nb_lines.second), 1}})}));
    return 0;
}

int insert_vector_tensors_input_fully_connected(std::map<SizeNn, std::vector<sadl::Tensor<TypeSadlIntra>>>& map_height_width_target_vector_tensors_input, const SizeNn& pair_height_width)
{
    if (map_height_width_target_vector_tensors_input.find(pair_height_width) != map_height_width_target_vector_tensors_input.end())
    {
        std::cerr << "The key being a pair of height of target patch " << pair_height_width.first << " and width " << pair_height_width.second << " already exists in the map of vectors of input tensors." << std::endl;
        return -1;
    }
    SizeNn pair_nb_lines(0, 0);
    const int error_code = get_nb_lines(pair_height_width, pair_nb_lines);
    if (error_code < 0)
    {
        return -1;
    }
    std::pair<unsigned int, unsigned int> pair_sizes_ctx_borders(0, 0);
    get_sizes_context_borders(pair_height_width, pair_sizes_ctx_borders);
    map_height_width_target_vector_tensors_input.insert(std::make_pair(pair_height_width, std::vector<sadl::Tensor<TypeSadlIntra>>{sadl::Tensor<TypeSadlIntra>(sadl::Dimensions{{1, static_cast<int>(pair_nb_lines.first*(pair_nb_lines.second + pair_sizes_ctx_borders.second) + pair_nb_lines.second*pair_sizes_ctx_borders.first)}})}));
    return 0;
}

int fill_map_height_width_target_vector_tensors_input(std::map<SizeNn, std::vector<sadl::Tensor<TypeSadlIntra>>>& map_height_width_target_vector_tensors_input, const std::vector<SizeNn>& vector_pairs_height_width)
{
    bool is_fully_connected = false;
    int error_code = 0;
    for (std::vector<std::pair<unsigned int, unsigned int>>::const_iterator it{vector_pairs_height_width.begin()}; it != vector_pairs_height_width.end(); it++)
    {
        error_code = decide_fully_connected(*it, is_fully_connected);
        if (error_code < 0)
        {
            return -1;
        }
        if (is_fully_connected)
        {
            error_code = insert_vector_tensors_input_fully_connected(map_height_width_target_vector_tensors_input, *it);
        }
        else
        {
            error_code = insert_vector_tensors_input_convolutional(map_height_width_target_vector_tensors_input, *it);
        }
        if (error_code < 0)
        {
            return -1;
        }
    }
    return 0;
}

int read_graph_init_model(sadl::Model<TypeSadlIntra>& model, const std::string& path_to_graph_output, std::vector<sadl::Tensor<TypeSadlIntra>>& vector_tensors_input)
{
    std::ifstream file(path_to_graph_output, std::ios::binary);
    if (!file)
    {
        std::cerr << "The file at " << path_to_graph_output << " cannot be opened." << std::endl;
        return -1;
    }
    if (!model.load(file))
    {
        return -1;
    }
    if (!model.init(vector_tensors_input))
    {
        return -1;
    }
    return 0;
}

int read_graphs_init_models(std::map<SizeNn, sadl::Model<TypeSadlIntra>>& map_height_width_target_models, const std::map<SizeNn, std::string>& map_height_width_target_path_to_graph_output, std::map<SizeNn, std::vector<sadl::Tensor<TypeSadlIntra>>>& map_height_width_target_vector_tensors_input)
{
    int error_code = 0;
    for (auto it{map_height_width_target_models.begin()}; it != map_height_width_target_models.end(); it++)
    {
        error_code = read_graph_init_model(it->second, map_height_width_target_path_to_graph_output.at(it->first), map_height_width_target_vector_tensors_input.at(it->first));
        if (error_code < 0)
        {
            return -1;
        }
    }
    return 0;
}

bool inferModel(sadl::Model<TypeSadlIntra>& model, std::vector<sadl::Tensor<TypeSadlIntra>>& input_tensor, const TypeSadlIntra*& ptr_before_u, const TypeSadlIntra*& ptr_ulog
#if JVET_AB0149_TM_INF_PNN
                , const TypeSadlIntra*& ptr_ut
#endif
#if INTERNAL_INT32 || INTERNAL_INT16
                , int& quantizer_pred
#endif
                )
{
    const std::vector<sadl::layers::Layer<TypeSadlIntra>::Id>& ids_output = model.getIdsOutput();
    if (ids_output.size() != 3)
    {
        std::cerr << "`ids_output.size()` is not equal to 3." << std::endl;
        return false;
    }
    if (!model.apply(input_tensor))
    {
        std::cerr << "Error in `sadl::Model::apply`." << std::endl;
        return false;
    }
    const sadl::Model<TypeSadlIntra>& cmodel = static_cast<const sadl::Model<TypeSadlIntra>&>(model);
    const auto& tensor_p = cmodel.getLayer(ids_output[0]).layer->output();
    ptr_before_u = tensor_p.data();
    const auto& tensor_ulog = cmodel.getLayer(ids_output[1]).layer->output();
    if (tensor_ulog.dims().size() != 2)
    {
        std::cerr << "`tensor_ulog.dims().size()` is not equal to 2." << std::endl;
        return false;
    }
    if (tensor_ulog.dims()[0] != 1)
    {
        std::cerr << "`tensor_ulog.dims()[0]` is not equal to 1." << std::endl;
        return false;
    }
    if (tensor_ulog.dims()[1] != NUM_LUMA_MODE)
    {
        std::cerr << "`tensor_ulog.dims()[1]` is not equal to `NUM_LUMA_MODE`." << std::endl;
        return false;
    }
    ptr_ulog = tensor_ulog.data();
#if JVET_AB0149_TM_INF_PNN
    const auto& tensor_ut = cmodel.getLayer(ids_output[2]).layer->output();
    if (tensor_ut.dims().size() != 3)
    {
        std::cerr << "`tensor_ut.dims().size()` is not equal to 3." << std::endl;
        return false;
    }
    if (tensor_ut.dims()[0] != 1)
    {
        std::cerr << "`tensor_ut.dims()[0]` is not equal to 1." << std::endl;
        return false;
    }
    if (tensor_ut.dims()[1] != NUM_LFNST_NUM_PER_SET - 1)
    {
        std::cerr << "`tensor_ut.dims()[1]` is not equal to `NUM_LFNST_NUM_PER_SET` - 1." << std::endl;
        return false;
    }
    if (tensor_ut.dims()[2] != DEPTH_LFNST_GROUP)
    {
        std::cerr << "`tensor_ut.dims()[2]` is not equal to `DEPTH_LFNST_GROUP`." << std::endl;
        return false;
    }
    ptr_ut = tensor_ut.data();
#endif
#if INTERNAL_INT32 || INTERNAL_INT16
    quantizer_pred = tensor_p.quantizer;
#endif
    return true;
}

#endif
