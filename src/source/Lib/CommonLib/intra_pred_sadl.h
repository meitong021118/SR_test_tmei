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
#include "CommonDef.h"

#if JVET_AB0149_INTRA_PRED
// fwd
namespace sadl
{
  template<typename T> class Model;
  template<typename T> class Tensor;
}
#include "intra_pred_utils.h"

int fill_map_height_width_target_model(std::map<SizeNn, sadl::Model<TypeSadlIntra>>& map_height_width_target_model, const std::vector<SizeNn>& vector_pairs_height_width);

int insert_vector_tensors_input_convolutional(std::map<SizeNn, std::vector<sadl::Tensor<TypeSadlIntra>>>& map_height_width_target_vector_tensors_input, const SizeNn& pair_height_width);

int insert_vector_tensors_input_fully_connected(std::map<SizeNn, std::vector<sadl::Tensor<TypeSadlIntra>>>& map_height_width_target_vector_tensors_input, const SizeNn& pair_height_width);

int fill_map_height_width_target_vector_tensors_input(std::map<SizeNn, std::vector<sadl::Tensor<TypeSadlIntra>>>& map_height_width_target_vector_tensors_input, const std::vector<SizeNn>& vector_pairs_height_width);

int read_graph_init_model(sadl::Model<TypeSadlIntra>& model, const std::string& path_to_graph_output, std::vector<sadl::Tensor<TypeSadlIntra>>& vector_tensors_input);

int read_graphs_init_models(std::map<SizeNn, sadl::Model<TypeSadlIntra>>& map_height_width_target_models, const std::map<SizeNn, std::string>& map_height_width_target_path_to_graph_output, std::map<SizeNn, std::vector<sadl::Tensor<TypeSadlIntra>>>& map_height_width_target_vector_tensors_input);

bool inferModel(sadl::Model<TypeSadlIntra>& model, std::vector<sadl::Tensor<TypeSadlIntra>>& input_tensor, const TypeSadlIntra*& ptr_before_u, const TypeSadlIntra*& ptr_ulog
#if JVET_AB0149_TM_INF_PNN
                , const TypeSadlIntra*& ptr_ut
#endif
#if INTERNAL_INT32 || INTERNAL_INT16
                , int& quantized_pred
#endif
                );
#endif
