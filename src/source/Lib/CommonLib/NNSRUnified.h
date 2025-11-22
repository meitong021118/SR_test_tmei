/* The copyright in this software is being made available under the BSD
 * License, included below. This software may be subject to other third party
 * and contributor rights, including patent rights, and no such rights are
 * granted under this license.
 *
 * Copyright (c) 2010-2024, ITU/ISO/IEC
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

#ifndef __NNSRUified__
#define __NNSRUified__

#include "CommonDef.h"
#if JVET_AG0130_UNIFIED_SR
#include <memory>

#include "Picture.h"
#include <fstream>


// fwd
namespace sadl {
template<typename T> class Model;
template<typename T> class Tensor;
}


class NNSRUnified
{
public:
  NNSRUnified();
  virtual ~NNSRUnified();

  bool m_initFlag;
  std::unique_ptr<sadl::Model<TypeSadlSr>> m_SRModel;

  void initCNNModel(std::string modelFilePath);
#if JVET_AI0074_MULTIRATIO_RPR_NNSR
  static constexpr int org_quantizers_in   = 10;
  static constexpr int org_quantizers_out  = 10;
  static constexpr int sadl_quantizers_in  = 11;
  static constexpr int sadl_quantizers_out = 11;
  static constexpr int in_left_shift       = sadl_quantizers_in - org_quantizers_in;
  static constexpr int out_right_shift     = sadl_quantizers_out - org_quantizers_out;
  static constexpr int out_offset          = (1 << out_right_shift) / 2;

  void CNNSRProcess(const CPelUnitBuf &rprRecBuf, PelUnitBuf &cnnBuf, const int actualHeight, const int actualWidth,
                    const int sliceQP, const int baseQP, const int sr);
#else
  void CNNSRProcess(const CPelUnitBuf &recBuf, const PelUnitBuf &predBuf, const PelUnitBuf &rprBuf, const PelUnitBuf &bsBuf, const PelUnitBuf &bpmBuf, PelUnitBuf &cnnBuf, const int actualHeight, const int actualWidth, const int baseQP, const int sliceQP, const SliceType sliceType);
#endif
};

#endif
#endif
