/* The copyright in this software is being made available under the BSD
 * License, included below. This software may be subject to other third party
 * and contributor rights, including patent rights, and no such rights are
 * granted under this license.
 *
 * Copyright (c) 2010-2025, ITU/ISO/IEC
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

 #include "DeepRefFrameInference.h"

 #if JVET_AM0175_NN_INTER_DRF
 
 DRFInference::DRFInference(int height, int width, const std::string &path)
 {
   m_frameHeight   = height;
   m_frameWidth    = width;
   m_modelPath     = path;
   m_patchHeight   = 240;   // 120, 240, 480
   m_patchWidth    = 240;   // 120, 240, 480
   m_patchBoundary = 8;     // 4, 8, 16
   // init SADL model
   std::ifstream file(m_modelPath, std::ios::binary);
   if (!m_model.load(file))
   {
     std::cerr << "[ERROR] Unable to read DeepRefFrame model " << std::endl;
     exit(-1);
   }
   m_inputs = m_model.getInputsTemplate();
   if (!m_model.init(m_inputs))
   {
     std::cerr << "[ERROR] issue during DeepRefFrame initialization" << std::endl;
     exit(-1);
   }
   // allocate memory for initialization 
   
   sadl::Dimensions dim = { 1, m_frameHeight, m_frameWidth, 3 };
   m_outputFrame.resize(dim);
   m_outputFrame.fill(0);

   m_yuv444FrameBuf.resize(3);
   m_yuv444FrameBuf[0].resize(3);
   m_yuv444FrameBuf[1].resize(3);
   m_yuv444FrameBuf[2].resize(3);
   m_tempPatchBuf.resize(2);
   m_tempPatchBuf[0].resize(3);
   m_tempPatchBuf[1].resize(3);
   m_tempPaddedPatchBuf.resize(2);
   m_tempPaddedPatchBuf[0].resize(3);
   m_tempPaddedPatchBuf[1].resize(3);
 
   m_tempScaledPatchBuf.resize(2);
   m_tempScaledPatchBuf[0].resize(3);
   m_tempScaledPatchBuf[1].resize(3);
 }
 
  void DRFInference::resetDimensions(int width, int height)
 {
    m_frameHeight   = height;
    m_frameWidth    = width;
    sadl::Dimensions dim = { 1, m_frameHeight, m_frameWidth, 3 };
    m_outputFrame.resize(dim);
    m_outputFrame.fill(0);
 }
 
 void DRFInference::run(std::vector<sadl::Tensor<TypeSadlInter>> &vInputFrame1, std::vector<sadl::Tensor<TypeSadlInter>> &vInputFrame2, std::vector<sadl::Tensor<TypeSadlInter>> &vOutputFrame)
 {
   yuv420ToYuv444(vInputFrame1, m_yuv444FrameBuf[0]);
   yuv420ToYuv444(vInputFrame2, m_yuv444FrameBuf[1]);
   getPatchsList(m_patchWidth, m_patchHeight, m_patchBoundary, m_whPatchList);
   patchDivideRun(m_yuv444FrameBuf[0], m_yuv444FrameBuf[1], m_whPatchList[0], m_whPatchList[1], m_outputFrame);
   yuv444ToYuv420(m_outputFrame, vOutputFrame);
 }
 
 void DRFInference::patchDivideRun(const std::vector<sadl::Tensor<TypeSadlInter>> &vInputFrame1, const std::vector<sadl::Tensor<TypeSadlInter>> &vInputFrame2, const std::vector<std::vector<int>> &wPatchList, 
  const std::vector<std::vector<int>> &hPatchList, sadl::Tensor<TypeSadlInter> &outputFrame)
 {
   auto num_patch = static_cast<int>(wPatchList.size());
   for (int idx = 0; idx < num_patch; idx++)
   {
     // frame padding
     auto &patch1 = m_tempPatchBuf[0];
     auto &patch2 = m_tempPatchBuf[1];
     sadl::Dimensions   dim = { 1, hPatchList[idx][1] - hPatchList[idx][0], wPatchList[idx][1] - wPatchList[idx][0], 1 };
     for (int c_idx = 0; c_idx < vInputFrame1.size(); c_idx++)
     {
       patch1[c_idx].resize(dim);
       patch2[c_idx].resize(dim);
       for (int h_idx = 0; h_idx < dim[1]; h_idx++)
       {
         for (int w_idx = 0; w_idx < dim[2]; w_idx++)
         {
           patch1[c_idx](0, h_idx, w_idx, 0) = vInputFrame1[c_idx](0, hPatchList[idx][0] + h_idx, wPatchList[idx][0] + w_idx, 0);
           patch2[c_idx](0, h_idx, w_idx, 0) = vInputFrame2[c_idx](0, hPatchList[idx][0] + h_idx, wPatchList[idx][0] + w_idx, 0);
         }
       }
     }
     auto &paddedPatch1 = m_tempPaddedPatchBuf[0];
     auto &paddedPatch2 = m_tempPaddedPatchBuf[1];
     patchPadding(m_tempPatchBuf[0], paddedPatch1);
     patchPadding(m_tempPatchBuf[1], paddedPatch2);
     // yuv tensor
     auto &yuvTensor1 = m_inputs[0];
     auto &yuvTensor2 = m_inputs[1];
     dim        = { 1, paddedPatch1[0].dims()[1], paddedPatch1[0].dims()[2], 3 };
     for (int c_idx = 0; c_idx < dim[3]; c_idx++)
     {
       for (int h_idx = 0; h_idx < dim[1]; h_idx++)
       {
         for (int w_idx = 0; w_idx < dim[2]; w_idx++)
         {
           yuvTensor1(0, h_idx, w_idx, c_idx) = paddedPatch1[c_idx](0, h_idx, w_idx, 0);
           yuvTensor2(0, h_idx, w_idx, c_idx) = paddedPatch2[c_idx](0, h_idx, w_idx, 0);
         }
       }
     }
     auto &embt = m_inputs[2];
 #if NN_INTER_FIXED_POINT_IMPLEMENTATION
     constexpr int org_quantizers_in   = 10;
     constexpr int org_quantizers_out  = 10;
     constexpr int sadl_quantizers_in  = 11;
     constexpr int sadl_quantizers_out = 11;
     constexpr int in_left_shift       = sadl_quantizers_in - org_quantizers_in;
     constexpr int out_left_shift      = sadl_quantizers_out - org_quantizers_out;
     for (auto &pel: yuvTensor1)
     {
       pel = pel << in_left_shift;
     }
     for (auto &pel: yuvTensor2)
     {
       pel = pel << in_left_shift;
     }
     embt.fill(1<<(sadl_quantizers_in-1));
 #else
     embt.fill(0.5);
 #endif
     // apply DRF SADL model
     if (!m_model.apply(m_inputs))
     {
       std::cerr << "[ERROR] issue during DeepRefFrame inference" << std::endl;
       exit(-1);
     }
     // fill frame with patch
     auto &modelResult = m_model.result(0);
     for (int c_idx = 0; c_idx < outputFrame.dims()[3]; c_idx++)
     {
       for (int h_idx = 0; h_idx < (hPatchList[idx][3] - hPatchList[idx][2]); h_idx++)
       {
         for (int w_idx = 0; w_idx < (wPatchList[idx][3] - wPatchList[idx][2]); w_idx++)
         {
 #if NN_INTER_FIXED_POINT_IMPLEMENTATION
           outputFrame(0, hPatchList[idx][2] + h_idx, wPatchList[idx][2] + w_idx, c_idx) =
           modelResult(0, hPatchList[idx][4] + h_idx, wPatchList[idx][4] + w_idx, c_idx) >> out_left_shift;
 #else
           outputFrame(0, hPatchList[idx][2] + h_idx, wPatchList[idx][2] + w_idx, c_idx) =
           modelResult(0, hPatchList[idx][4] + h_idx, wPatchList[idx][4] + w_idx, c_idx);
 #endif
         }
       }
     }
   }
 }
 
 void DRFInference::patchPadding(const std::vector<sadl::Tensor<TypeSadlInter>> &vInputPatch, std::vector<sadl::Tensor<TypeSadlInter>> &vOutputPatch)
 {
   int heightOrg = vInputPatch[0].dims()[1];
   int widthOrg  = vInputPatch[0].dims()[2];
   int heightPad = ((heightOrg + 15) / 16) * 16;
   int widthPad = ((widthOrg + 15) / 16) * 16;
   heightPad     = std::max(heightPad, m_patchHeight + 2 * m_patchBoundary);
   widthPad      = std::max(widthPad, m_patchWidth + 2 * m_patchBoundary);
   sadl::Dimensions dim     = { vInputPatch[0].dims()[0], heightPad, widthPad, vInputPatch[0].dims()[3] };
   for (int c_idx = 0; c_idx < vInputPatch.size(); c_idx++)
   {
     vOutputPatch[c_idx].resize(dim);
     vOutputPatch[c_idx].fill(0);
     for (int h_idx = 0; h_idx < vInputPatch[0].dims()[1]; h_idx++)
     {
       for (int w_idx = 0; w_idx < vInputPatch[0].dims()[2]; w_idx++)
       {
         vOutputPatch[c_idx](0, h_idx, w_idx, 0) = vInputPatch[c_idx](0, h_idx, w_idx, 0);
       }
     }
   }
 }
 
 
 void DRFInference::getPatchsList(int patchWidth, int patchHeight, int boundary, std::vector<std::vector<std::vector<int>>> &whPatchList)
 {
   int numPatchWidth = (m_frameWidth + patchWidth - 1) / patchWidth;
   int numPatchHeight = (m_frameHeight + patchHeight - 1) / patchHeight;
   whPatchList.resize(2);
   whPatchList[0].resize(numPatchWidth * numPatchHeight);
   whPatchList[1].resize(numPatchWidth * numPatchHeight);
   int index = 0;
   for (int w_idx = 0; w_idx < numPatchWidth; w_idx++)
   {
     for (int h_idx = 0; h_idx < numPatchHeight; h_idx++)
     {
       int w_start = w_idx * patchWidth;
       int w_final = (w_idx + 1) * patchWidth;
       if (w_final > m_frameWidth)
       {
         w_final = m_frameWidth;
         w_start = m_frameWidth - patchWidth;
         if (w_start < 0)
         {
           w_start = 0;
         }
       }
       int h_start = h_idx * patchHeight;
       int h_final = (h_idx + 1) * patchHeight;
       if (h_final > m_frameHeight)
       {
         h_final = m_frameHeight;
         h_start = m_frameHeight - patchHeight;
         if (h_start < 0)
         {
           h_start = 0;
         }
       }
       int w_bound_idx1  = boundary;
       int w_start_bound = w_start - boundary;
       int w_final_bound = w_final + boundary;
       if (w_start_bound < 0)
       {
         w_start_bound = 0;
         w_bound_idx1  = w_start;
       }
       if (w_final_bound > m_frameWidth)
       {
         w_final_bound = m_frameWidth;
       }
       int w_bound_idx2  = w_bound_idx1 + w_final - w_start;
       int h_bound_idx1  = boundary;
       int h_start_bound = h_start - boundary;
       int h_final_bound = h_final + boundary;
       if (h_start_bound < 0)
       {
         h_start_bound = 0;
         h_bound_idx1  = h_start;
       }
       if (h_final_bound > m_frameHeight)
       {
         h_final_bound = m_frameHeight;
       }
       int h_bound_idx2      = h_bound_idx1 + h_final - h_start;
       whPatchList[0][index] = { w_start_bound, w_final_bound, w_start, w_final, w_bound_idx1, w_bound_idx2 };
       whPatchList[1][index] = { h_start_bound, h_final_bound, h_start, h_final, h_bound_idx1, h_bound_idx2 };
       index++;
     }
   }
 }
 
 #if NN_INTER_FIXED_POINT_IMPLEMENTATION
 void DRFInference::convertForFlow(std::vector<sadl::Tensor<TypeSadlInter>> &inputPatch)
 {
  assert(inputPatch.size() == 3);            // Y, U, V
for (int pel_idx = 0; pel_idx < inputPatch[0].size(); ++pel_idx)
{
  int32_t y_orig = (int32_t(inputPatch[0][pel_idx]) + 512);
  int32_t u      = (int32_t(inputPatch[1][pel_idx])      );
  int32_t v      = (int32_t(inputPatch[2][pel_idx])      );

  // 10bit precision math, with rounding
  int32_t f1 = (1024 * y_orig + 1815 * u + 512) >> 10;
  int32_t f2 = (1024 * y_orig - 352 * u - 731 * v + 512) >> 10;
  int32_t f3 = (1024 * y_orig + 1436 * v + 512) >> 10;

  inputPatch[0][pel_idx] = f1;  
  inputPatch[1][pel_idx] = f2;     
  inputPatch[2][pel_idx] = f3;
}
 } 
 #else
 void DRFInference::convertForFlow(std::vector<sadl::Tensor<TypeSadlInter>> &inputPatch)
 {
  float c_bias[]   = { 0.5, 0.0, 0.0 };
  for (int c_idx = 0; c_idx < inputPatch.size(); c_idx++)
  {
    for (int h_idx = 0; h_idx < inputPatch[0].dims()[1]; h_idx++)
    {
      for (int w_idx = 0; w_idx < inputPatch[0].dims()[2]; w_idx++)
      {
        inputPatch[c_idx](0, h_idx, w_idx, 0) = (inputPatch[c_idx](0, h_idx, w_idx, 0) + c_bias[c_idx]);
      }
    }
  }
  std::vector<sadl::Tensor<TypeSadlInter>> m_tempBgrPatch = inputPatch;
  // cfFlow color format
  for (int pel_idx = 0; pel_idx < inputPatch[0].size(); pel_idx++)
  {
    inputPatch[0][pel_idx] = m_tempBgrPatch[0][pel_idx] + 1.770 * m_tempBgrPatch[1][pel_idx];
    inputPatch[1][pel_idx] = m_tempBgrPatch[0][pel_idx] - 0.344 * m_tempBgrPatch[1][pel_idx] - 0.714 * m_tempBgrPatch[2][pel_idx];
    inputPatch[2][pel_idx] = m_tempBgrPatch[0][pel_idx] + 1.403 * m_tempBgrPatch[2][pel_idx];
  }
 }
 #endif
 
 void DRFInference::yuv420ToYuv444(const std::vector<sadl::Tensor<TypeSadlInter>> &vInputFrame, std::vector<sadl::Tensor<TypeSadlInter>> &vOutputFrame)
 {
   vOutputFrame[0].resize(vInputFrame[0].dims());
  if constexpr (std::is_same<TypeSadlInter, float>::value)
  {
    for (int i = 0; i < vOutputFrame[0].size(); ++i)
    {
      vOutputFrame[0][i] = (TypeSadlInter)(vInputFrame[0][i] / 1024.f - 0.5f);   // should be 1024
    }
  }
  else
  {
    for (int i = 0; i < vOutputFrame[0].size(); ++i)
    {
      vOutputFrame[0][i] = vInputFrame[0][i] - 512;
    }
  }
  constexpr int scale=2;
  for (int comp = 1; comp < 3; ++comp)
   {
     sadl::Dimensions dim = { vInputFrame[comp].dims()[0], vInputFrame[comp].dims()[1] * scale,
                              vInputFrame[comp].dims()[2] * scale, vInputFrame[comp].dims()[3] };
     vOutputFrame[comp].resize(dim);
     doubleSizeAndNormalize(vInputFrame[comp], vOutputFrame[comp]);
   }
 }
 
 void DRFInference::yuv444ToYuv420(const sadl::Tensor<TypeSadlInter> &inputFrame, std::vector<sadl::Tensor<TypeSadlInter>> &vOutputFrame)
 {
   auto &vTempFrame = m_yuv444FrameBuf[2];
   sadl::Dimensions dim         = { 1, inputFrame.dims()[1], inputFrame.dims()[2], 1 };
   for (int c_idx = 0; c_idx < inputFrame.dims()[3]; c_idx++)
   {
     vTempFrame[c_idx].resize(dim);
     for (int h_idx = 0; h_idx < inputFrame.dims()[1]; h_idx++)
     {
       for (int w_idx = 0; w_idx < inputFrame.dims()[2]; w_idx++)
       {
#if NN_INTER_FIXED_POINT_IMPLEMENTATION
         vTempFrame[c_idx](0, h_idx, w_idx, 0) = (clampPel(inputFrame(0, h_idx, w_idx, c_idx), -512, 511) + 512);
#else
         vTempFrame[c_idx](0, h_idx, w_idx, 0) = (clampPel(inputFrame(0, h_idx, w_idx, c_idx), -0.5, 0.5) + 0.5) * 1024.0;
#endif
       }
     }
   }
   vOutputFrame[0] = vTempFrame[0];
   for (int comp = 1; comp < 3; comp++)
   {
     sadl::Dimensions dim    = { 1, int(inputFrame.dims()[1] >> 1), int(inputFrame.dims()[2] >> 1), 1 };
     vOutputFrame[comp].resize(dim);
     resizeTensorDown(vTempFrame[comp], vOutputFrame[comp]);
   }
   if constexpr (std::is_same<TypeSadlInter, float>::value) {
   for (auto &frame: vOutputFrame)
   {
     for (auto &pel: frame)
     {
       pel = static_cast<short>(std::round(pel));
     }
    }
   }
 }
 
 #if NN_INTER_FIXED_POINT_IMPLEMENTATION
 int16_t DRFInference::clampPel(int16_t pel, int16_t lo, int16_t hi)
 {
   assert(lo < hi);
   return int16_t((pel > lo) ? ((pel < hi) ? pel : hi) : lo);
 }
 #else
 float DRFInference::clampPel(float pel, double lo, double hi)
 {
   assert(lo < hi);
   return float((pel > lo) ? ((pel < hi) ? pel : hi) : lo);
 }
 #endif
 
 void DRFInference::resizeTensorDown(const sadl::Tensor<TypeSadlInter> &inputTensor, sadl::Tensor<TypeSadlInter> &outputTensor)
 {
   assert(inputTensor.dims()[1] % 2 == 0);
   assert(inputTensor.dims()[2] % 2 == 0);

   sadl::Dimensions dim = { inputTensor.dims()[0], inputTensor.dims()[1], inputTensor.dims()[2], inputTensor.dims()[3] };
   for (int n = 0; n < dim[0]; n++)
   {
     for (int h = 0; h < dim[1]; h += 2)
     {
       for (int w = 0; w < dim[2]; w += 2)
       {
         for (int c = 0; c < dim[3]; c++)
         {
           if constexpr (std::is_same<TypeSadlInter, float>::value)
           {
             outputTensor(n, h / 2, w / 2, c) =(TypeSadlInter)( (inputTensor(n, h, w, c) + inputTensor(n, h, w + 1, c)
                                                 + inputTensor(n, h + 1, w, c) + inputTensor(n, h + 1, w + 1, c))
                                                / 4.f);
           }
           else
           {
             outputTensor(n, h / 2, w / 2, c) = (inputTensor(n, h, w, c) + inputTensor(n, h, w + 1, c)
                                                 + inputTensor(n, h + 1, w, c) + inputTensor(n, h + 1, w + 1, c) + 2)
                                                / 4;
           }
         }
       }
     }
   }
 }
 
 void DRFInference::doubleSizeAndNormalize(const sadl::Tensor<TypeSadlInter> &inputTensor, sadl::Tensor<TypeSadlInter> &outputTensor)
 {
  assert(inputTensor.dims()[1]*2==outputTensor.dims()[1]);
  assert(inputTensor.dims()[2]*2==outputTensor.dims()[2]);
  const auto dim=outputTensor.dims();
  assert(dim[0]==1);
  // simple peeling
  for (int h = 1; h < dim[1] - 1; ++h)
  {
    const int h2  = (h - 1) / 2;
    const int h_c = (h % 2 == 0) ? 1 : 3;
    for (int c = 0; c < dim[3]; c++)
    {
      {
        const int w  = 0;
        const int w2 = 0;
        int       A  = inputTensor(0, h2, w2, c);
        int       C  = inputTensor(0, h2 + 1, w2, c);
        if constexpr (std::is_same<TypeSadlInter, float>::value)
        {
          float x                  = (h_c * A + (4 - h_c) * C) / 4.f;
          outputTensor(0, h, w, c) = (TypeSadlInter)(x / 1024.f - 0.5f);
        }
        else
        {
          int x                    = (h_c * A + (4 - h_c) * C + 2) / 4;
          outputTensor(0, h, w, c) = x - 512;
        }
      }
      {
        const int w  = dim[2] - 1;
        const int w2 = dim[2] / 2 - 1;
        int       A  = inputTensor(0, h2, w2, c);
        int       C  = inputTensor(0, h2 + 1, w2, c);
        if constexpr (std::is_same<TypeSadlInter, float>::value)
        {
          float x                  = (h_c * A + (4 - h_c) * C) / 4.f;
          outputTensor(0, h, w, c) = (TypeSadlInter)(x / 1024.f - 0.5f);
        }
        else
        {
          int x                    = (h_c * A + (4 - h_c) * C + 2) / 4;
          outputTensor(0, h, w, c) = x - 512;
        }
      }
    }
  }

 for (int w = 1; w < dim[2] - 1; ++w)
  {
    const int w2  = (w - 1) / 2;
    const int w_c = (w % 2 == 0) ? 1 : 3;
    for (int c = 0; c < dim[3]; c++)
    {
      {
        const int h  = 0;
        const int h2 = 0;
        int       A  = inputTensor(0, h2, w2, c);
        int       B  = inputTensor(0, h2, w2+1, c);
        if constexpr (std::is_same<TypeSadlInter, float>::value)
        {
          float x                  = (w_c * A + (4 - w_c) * B) / 4.f;
          outputTensor(0, h, w, c) = (TypeSadlInter)(x / 1024.f - 0.5f);
        }
        else
        {
          int x                    = (w_c * A + (4 - w_c) * B + 2) / 4;
          outputTensor(0, h, w, c) = x - 512;
        }
      }
      {
        const int h  = dim[1] - 1;
        const int h2 = dim[1] / 2 - 1;
        int       A  = inputTensor(0, h2, w2, c);
        int       B  = inputTensor(0, h2, w2+1, c);
        if constexpr (std::is_same<TypeSadlInter, float>::value)
        {
          float x                  = (w_c * A + (4 - w_c) * B) / 4.f;
          outputTensor(0, h, w, c) = (TypeSadlInter)(x / 1024.f - 0.5f);
        }
        else
        {
          int x                    = (w_c * A + (4 - w_c) * B + 2) / 4;
          outputTensor(0, h, w, c) = x - 512;
        }
      }
    }
  }
  // corners
  {
    auto setPixel = [&](int h, int w, int h2, int w2, int c)
    {
      if constexpr (std::is_same<TypeSadlInter, float>::value)
      {
        float x                  = inputTensor(0, h2, w2, c);
        outputTensor(0, h, w, c) = (TypeSadlInter)(x / 1024.f - 0.5f);
      }
      else
      {
        int x                    = inputTensor(0, h2, w2, c);
        outputTensor(0, h, w, c) = x - 512;
      }
    };
    for (int c = 0; c < dim[3]; c++)
    {
      setPixel(0, 0, 0, 0, c);
      setPixel(dim[1] - 1, 0, dim[1] / 2 - 1, 0, c);
      setPixel(0, dim[2] - 1, 0, dim[2] / 2 - 1, c);
      setPixel(dim[1] - 1, dim[2] - 1, dim[1] / 2 - 1, dim[2] / 2 - 1, c);
    }
  }

  // core
  for (int h = 1; h < dim[1]-1 ; ++h)
  {
    const int h2=(h-1)/2;
    const int h_c=(h%2==0)?1:3;
    for (int w = 1; w < dim[2]-1 ; ++w)
    {
      const int w2=(w-1)/2;
      const int w_c=(w%2==0)?1:3;
      for (int c = 0; c < dim[3]; c++)
      {
        int A = inputTensor(0, h2, w2, c);
        int B = inputTensor(0, h2, w2 + 1, c);
        int C = inputTensor(0, h2 + 1, w2, c);
        int D = inputTensor(0, h2 + 1, w2 + 1, c);
        if constexpr (std::is_same<TypeSadlInter, float>::value)
        {
          float x                  = (h_c * (w_c * A + (4 - w_c) * B) + (4 - h_c) * (w_c * C + (4 - w_c) * D)) / 16.f;
          outputTensor(0, h, w, c) = (TypeSadlInter)(x / 1024.f - 0.5f);
        }
        else
        {
          int x                    = (h_c * (w_c * A + (4 - w_c) * B) + (4 - h_c) * (w_c * C + (4 - w_c) * D) + 8) / 16;
          outputTensor(0, h, w, c) = x  - 512;
        }
      }
    }
  }
  
 }
 #endif
 
