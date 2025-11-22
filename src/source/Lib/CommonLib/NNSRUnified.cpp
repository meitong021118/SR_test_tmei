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

#include "NNSRUnified.h"
#if JVET_AG0130_UNIFIED_SR
#include <sadl/model.h>

#include "CodingStructure.h"
#include "Picture.h"

NNSRUnified::NNSRUnified()
{
    m_SRModel = std::make_unique<sadl::Model<TypeSadlSr>>();
    m_initFlag = false;
}

NNSRUnified::~NNSRUnified() {}

void NNSRUnified::initCNNModel(std::string modelFilePath)
{
  if (m_initFlag)
  {
    return;
  }

  std::ifstream modelFile(modelFilePath, std::ios::binary);
  if ((!m_SRModel->load(modelFile)))
  {
    std::cerr << "[ERROR] Unable to read model: " << modelFilePath << std::endl;
    exit(-1);
  }

  m_initFlag = true;
}
#if JVET_AI0074_MULTIRATIO_RPR_NNSR
struct Input
{
  enum
  {
    RprRec = 0,
    QPbase,
    QPSlice,
    SR,
    nbInputs
  };
};

template<typename T>
static void fillInputFromBuf(UnitArea inferArea, sadl::Tensor<T> &input, CPelUnitBuf buf, bool luma, bool chroma,
                             double scale, int shift)
{
  CPelBuf bufY, bufCb, bufCr;

  if (luma)
  {
    bufY = buf.get(COMPONENT_Y);
  }
  if (chroma)
  {
    bufCb = buf.get(COMPONENT_Cb);
    bufCr = buf.get(COMPONENT_Cr);
  }

  int hor, ver;
  if (luma)
  {
    hor = inferArea.lwidth();
    ver = inferArea.lheight();
  }
  else
  {
    hor = inferArea.lwidth() >> 1;
    ver = inferArea.lheight() >> 1;
  }
  if constexpr (!std::is_same_v<T, float>)
  {
    for (int yy = 0; yy < ver; yy++)
    {
      for (int xx = 0; xx < hor; xx++)
      {
        if (luma && !chroma)
        {
          input(0, yy, xx, 0) = bufY.at(xx, yy) << shift;
        }
        else if (!luma && chroma)
        {
          input(0, yy, xx, 0) = bufCb.at(xx, yy) << shift;
          input(0, yy, xx, 1) = bufCr.at(xx, yy) << shift;
        }
        else if (luma && chroma)
        {
          input(0, yy, xx, 0) = bufY.at(xx, yy) << shift;
          input(0, yy, xx, 1) = bufCb.at(xx >> 1, yy >> 1) << shift;
          input(0, yy, xx, 2) = bufCr.at(xx >> 1, yy >> 1) << shift;
        }
      }
    }
  }
  else
  {
    for (int yy = 0; yy < ver; yy++)
    {
      for (int xx = 0; xx < hor; xx++)
      {
        if (luma && !chroma)
        {
          input(0, yy, xx, 0) = bufY.at(xx, yy) / scale;
        }
        else if (!luma && chroma)
        {
          input(0, yy, xx, 0) = bufCb.at(xx, yy) / scale;
          input(0, yy, xx, 1) = bufCr.at(xx, yy) / scale;
        }
        else if (luma && chroma)
        {
          input(0, yy, xx, 0) = bufY.at(xx, yy) / scale;
          input(0, yy, xx, 1) = bufCb.at(xx >> 1, yy >> 1) / scale;
          input(0, yy, xx, 2) = bufCr.at(xx >> 1, yy >> 1) / scale;
        }
      }
    }
  }
}

template<typename T>
static void fillInputFromConstant(UnitArea inferArea, sadl::Tensor<T> &input, int c, bool luma, double scale, int shift)
{
  int hor, ver;
  if (luma)
  {
    hor = inferArea.lwidth();
    ver = inferArea.lheight();
  }
  else
  {
    hor = inferArea.lwidth() >> 1;
    ver = inferArea.lheight() >> 1;
  }
  if constexpr (!std::is_same_v<T, float>)
  {
    for (int yy = 0; yy < ver; yy++)
    {
      for (int xx = 0; xx < hor; xx++)
      {
        input(0, yy, xx, 0) = (int) round(c / scale * std::pow(2, shift));
      }
    }
  }
  else
  {
    for (int yy = 0; yy < ver; yy++)
    {
      for (int xx = 0; xx < hor; xx++)
      {
        input(0, yy, xx, 0) = c / scale;
      }
    }
  }
}

template<typename T>
static void extractOutputs(sadl::Model<T> &m, PelUnitBuf bufDst, const CPelUnitBuf rprRecBuf, UnitArea inferArea,
                           int extLeft, int extRight, int extTop, int extBottom)
{
  auto      output  = m.result(0);
  const int width   = bufDst.Y().width;
  const int height  = bufDst.Y().height;
  PelBuf   &bufDstY = bufDst.get(COMPONENT_Y);
  CPelBuf   bufRecY = rprRecBuf.get(COMPONENT_Y);

  for (int c = 0; c < 4; ++c)   // unshuffle on C++ side
  {
    for (int y = 0; y < height / 2; ++y)
    {
      for (int x = 0; x < width / 2; ++x)
      {
        int yy = (y * 2) + c / 2;
        int xx = (x * 2) + c % 2;
        if (xx < extLeft || yy < extTop || xx >= width - extRight || yy >= height - extBottom)
        {
          continue;
        }
        int out;
        if constexpr (std::is_same<TypeSadlSr, float>::value)
        {
          out = round((output(0, y, x, c) + (float) bufRecY.at(xx, yy) / 1024) * 1024);
        }
        else
        {
          out = (output(0, y, x, c) + (bufRecY.at(xx, yy) << NNSRUnified::in_left_shift) + NNSRUnified::out_offset)
                >> NNSRUnified::out_right_shift;
        }

        bufDstY.at(xx, yy) = Pel(Clip3<int>(0, 1023, out));
      }
    }
  }

  PelBuf &bufDstCb = bufDst.get(COMPONENT_Cb);
  PelBuf &bufDstCr = bufDst.get(COMPONENT_Cr);
  CPelBuf bufRecCb = rprRecBuf.get(COMPONENT_Cb);
  CPelBuf bufRecCr = rprRecBuf.get(COMPONENT_Cr);

  for (int y = 0; y < height / 2; ++y)
  {
    for (int x = 0; x < width / 2; ++x)
    {
      if (x < extLeft / 2 || y < extTop / 2 || x >= width / 2 - extRight / 2 || y >= height / 2 - extBottom / 2)
      {
        continue;
      }

      int outCb;
      int outCr;
      if constexpr (std::is_same<TypeSadlSr, float>::value)
      {
        outCb = round((output(0, y, x, 4) + (float) bufRecCb.at(x, y) / 1024) * 1024);
        outCr = round((output(0, y, x, 5) + (float) bufRecCr.at(x, y) / 1024) * 1024);
      }
      else
      {
        outCb = (output(0, y, x, 4) + (bufRecCb.at(x, y) << NNSRUnified::in_left_shift) + NNSRUnified::out_offset)
                >> NNSRUnified::out_right_shift;
        outCr = (output(0, y, x, 5) + (bufRecCr.at(x, y) << NNSRUnified::in_left_shift) + NNSRUnified::out_offset)
                >> NNSRUnified::out_right_shift;
      }

      bufDstCb.at(x, y) = Pel(Clip3<int>(0, 1023, outCb));
      bufDstCr.at(x, y) = Pel(Clip3<int>(0, 1023, outCr));
    }
  }
}

void NNSRUnified::CNNSRProcess(const CPelUnitBuf &rprRecBuf, PelUnitBuf &cnnBuf, const int actualHeight,
                               const int actualWidth, const int sliceQP, const int baseQP, const int sr)
{
  int patchSize = 256;
  int padSize   = 8;

  int iputLumaWidth  = rprRecBuf.get(COMPONENT_Y).width;
  int iputLumaHeight = rprRecBuf.get(COMPONENT_Y).height;

  int nbPatchsWidth  = (int)(ceil((double) iputLumaWidth / patchSize));
  int nbPatchsheight = (int)(ceil((double) iputLumaHeight / patchSize));

  std::vector<sadl::Tensor<TypeSadlSr>> m_Inputs;
  m_Inputs = m_SRModel->getInputsTemplate();

  const double inputScaleRec = 1024;
  const double inputScaleQp  = 64;
  const double inputScaleSr  = 2;

  int sizeW = 0;
  int sizeH = 0;
  for (int y = 0; y < nbPatchsheight; y++)
  {
    for (int x = 0; x < nbPatchsWidth; x++)
    {
      // obtain input
      int patchTL_y = y * patchSize;
      int patchTL_x = x * patchSize;
      int patchBR_y = (patchTL_y + patchSize) > iputLumaHeight ? iputLumaHeight - 1 : patchTL_y + patchSize - 1;
      int patchBR_x = (patchTL_x + patchSize) > iputLumaWidth ? iputLumaWidth - 1 : patchTL_x + patchSize - 1;

      int padPatchTL_y = (patchTL_y - padSize) < 0 ? 0 : patchTL_y - padSize;
      int padPatchTL_x = (patchTL_x - padSize) < 0 ? 0 : patchTL_x - padSize;
      int padPatchBR_y = (patchBR_y + padSize + 1) > iputLumaHeight ? patchBR_y : patchBR_y + padSize;
      int padPatchBR_x = (patchBR_x + padSize + 1) > iputLumaWidth ? patchBR_x : patchBR_x + padSize;

      int extLeft   = patchTL_x - padPatchTL_x;
      int extRight  = padPatchBR_x - patchBR_x;
      int extTop    = patchTL_y - padPatchTL_y;
      int extBottom = padPatchBR_y - patchBR_y;

      int actualInputPatchSizeH = padPatchBR_y - padPatchTL_y + 1;
      int actualInputPatchSizeW = padPatchBR_x - padPatchTL_x + 1;

      if (sizeW != actualInputPatchSizeW || sizeH != actualInputPatchSizeH)
      {
        sizeW = actualInputPatchSizeW;
        sizeH = actualInputPatchSizeH;
        m_Inputs[Input::RprRec].resize(sadl::Dimensions({ 1, sizeH, sizeW, 3 }));
        m_Inputs[Input::QPbase].resize(sadl::Dimensions({ 1, sizeH, sizeW, 1 }));
        m_Inputs[Input::QPSlice].resize(sadl::Dimensions({ 1, sizeH, sizeW, 1 }));
        m_Inputs[Input::SR].resize(sadl::Dimensions({ 1, sizeH, sizeW, 1 }));
      }

      const UnitArea inferArea(ChromaFormat::_420, Area(padPatchTL_x, padPatchTL_y, sizeW, sizeH));

      if (!m_SRModel->init(m_Inputs))
      {
        std::cerr << "[ERROR] issue during initialization for init" << std::endl;
        exit(-1);
      }

      fillInputFromBuf<TypeSadlSr>(inferArea, m_Inputs[Input::RprRec], rprRecBuf.subBuf(inferArea), true, true,
                                   inputScaleRec, NNSRUnified::in_left_shift);
      fillInputFromConstant<TypeSadlSr>(inferArea, m_Inputs[Input::QPbase], baseQP, true, inputScaleQp,
                                        NNSRUnified::sadl_quantizers_in);
      fillInputFromConstant<TypeSadlSr>(inferArea, m_Inputs[Input::QPSlice], sliceQP, true, inputScaleQp,
                                        NNSRUnified::sadl_quantizers_in);
      fillInputFromConstant<TypeSadlSr>(inferArea, m_Inputs[Input::SR], sr, true, inputScaleSr,
                                        NNSRUnified::sadl_quantizers_in);

      if (!m_SRModel->apply(m_Inputs))
      {
        std::cerr << "[ERROR] issue during inference" << std::endl;
        exit(-1);
      }

      extractOutputs<TypeSadlSr>(*m_SRModel, cnnBuf.subBuf(inferArea), rprRecBuf.subBuf(inferArea), inferArea, extLeft,
                                 extRight, extTop, extBottom);
    }
  }
}
#else
void NNSRUnified::CNNSRProcess(const CPelUnitBuf &recBuf, const PelUnitBuf &predBuf, const PelUnitBuf &rprBuf,
                                      const PelUnitBuf &bsBuf, const PelUnitBuf &bpmBuf, PelUnitBuf &cnnBuf,  const int actualHeight, const int actualWidth,
                                      const int sliceQP, const int baseQP, const SliceType sliceType)
{
  int    patchSize    = 256;
  int    padSize      = 8;
  double maxQPValue   = 64;
#if SR_FIXED_POINT_IMPLEMENTATION
  const int org_quantizers_in   = 10;
  const int org_quantizers_out  = 10;
  const int sadl_quantizers_in  = 11;
  const int sadl_quantizers_out = 11;

  const int in_left_shift       = sadl_quantizers_in - org_quantizers_in;
  const int out_right_shift     = sadl_quantizers_out - org_quantizers_out;
  const int offset = (1 << out_right_shift) / 2;
#else
  double maxValue     = 1024;
#endif

  int    iputLumaHeight = rprBuf.get(COMPONENT_Y).height / 2;
  int    iputLumaWidth  = rprBuf.get(COMPONENT_Y).width / 2;
  
  int nbPatchsWidth  = ceil((double) iputLumaWidth / patchSize);
  int nbPatchsheight = ceil((double) iputLumaHeight / patchSize);


  std::vector<sadl::Tensor<TypeSadlSr>> m_Inputs;
  m_Inputs = m_SRModel->getInputsTemplate();
  
  for (int y = 0; y < nbPatchsheight; y++)
  {
    for (int x = 0; x < nbPatchsWidth; x++)
    {
      // obtain input
      int patchTL_y = y * patchSize;
      int patchTL_x = x * patchSize;
      int patchBR_y = (patchTL_y + patchSize) > iputLumaHeight? iputLumaHeight - 1 :patchTL_y + patchSize - 1;
      int patchBR_x = (patchTL_x + patchSize) > iputLumaWidth? iputLumaWidth - 1 :patchTL_x + patchSize - 1;
      
      int padPatchTL_y = (patchTL_y - padSize) < 0? 0 : patchTL_y - padSize;
      int padPatchTL_x = (patchTL_x - padSize) < 0? 0 : patchTL_x - padSize;
      int padPatchBR_y = (patchBR_y + padSize + 1) > iputLumaHeight ? patchBR_y : patchBR_y + padSize;
      int padPatchBR_x = (patchBR_x + padSize + 1) > iputLumaWidth  ? patchBR_x : patchBR_x + padSize;

      int actualInputPatchSizeH = padPatchBR_y - padPatchTL_y + 1;
      int actualInputPatchSizeW = padPatchBR_x - padPatchTL_x + 1;

      for (auto &m: m_Inputs)
      {
        sadl::Dimensions dims(std::initializer_list<int>({ 1, actualInputPatchSizeH, actualInputPatchSizeW, 1}));
        m.resize(dims);
      }

      if (!m_SRModel->init(m_Inputs))
      {
        std::cerr << "[ERROR] issue during initialization for init" << std::endl;
        exit(-1);
      }
      
      for(int y = 0; y < actualInputPatchSizeH; y++)
      {
        for(int x = 0; x < actualInputPatchSizeW; x++)
        {
          
          int luma_x = padPatchTL_x + x;
          int luma_y = padPatchTL_y + y;
          int chroma_x = padPatchTL_x / 2 + x / 2;
          int chroma_y = padPatchTL_y / 2 + y / 2;
#if SR_FIXED_POINT_IMPLEMENTATION
          m_Inputs[0][y * actualInputPatchSizeW + x] = recBuf.get(COMPONENT_Y).at(luma_x, luma_y) << in_left_shift;
          m_Inputs[1][y * actualInputPatchSizeW + x] = recBuf.get(COMPONENT_Cb).at(chroma_x, chroma_y) << in_left_shift;
          m_Inputs[2][y * actualInputPatchSizeW + x] = recBuf.get(COMPONENT_Cr).at(chroma_x, chroma_y) << in_left_shift;
          
          m_Inputs[3][y * actualInputPatchSizeW + x] = predBuf.get(COMPONENT_Y).at(luma_x, luma_y) << in_left_shift;
          m_Inputs[4][y * actualInputPatchSizeW + x] = predBuf.get(COMPONENT_Cb).at(chroma_x, chroma_y) << in_left_shift;
          m_Inputs[5][y * actualInputPatchSizeW + x] = predBuf.get(COMPONENT_Cr).at(chroma_x, chroma_y) << in_left_shift;

          m_Inputs[6][y * actualInputPatchSizeW + x] = bsBuf.get(COMPONENT_Y).at(luma_x, luma_y) << in_left_shift;
          m_Inputs[7][y * actualInputPatchSizeW + x] = bsBuf.get(COMPONENT_Cb).at(chroma_x, chroma_y) << in_left_shift;
          m_Inputs[8][y * actualInputPatchSizeW + x] = bsBuf.get(COMPONENT_Cr).at(chroma_x, chroma_y) << in_left_shift;
          
          m_Inputs[9][y * actualInputPatchSizeW + x] = round( bpmBuf.get(COMPONENT_Y).at(luma_x, luma_y) / 8.0 * std::pow(2, sadl_quantizers_in));
          m_Inputs[10][y * actualInputPatchSizeW + x] = round( baseQP / maxQPValue * std::pow(2, sadl_quantizers_in));
          m_Inputs[11][y * actualInputPatchSizeW + x] = round( sliceQP / maxQPValue * std::pow(2, sadl_quantizers_in));
#else
          m_Inputs[0][y * actualInputPatchSizeW + x] = recBuf.get(COMPONENT_Y).at(luma_x, luma_y) / maxValue;
          m_Inputs[1][y * actualInputPatchSizeW + x] = recBuf.get(COMPONENT_Cb).at(chroma_x, chroma_y) / maxValue;
          m_Inputs[2][y * actualInputPatchSizeW + x] = recBuf.get(COMPONENT_Cr).at(chroma_x, chroma_y) / maxValue;
          
          m_Inputs[3][y * actualInputPatchSizeW + x] = predBuf.get(COMPONENT_Y).at(luma_x, luma_y) / maxValue;
          m_Inputs[4][y * actualInputPatchSizeW + x] = predBuf.get(COMPONENT_Cb).at(chroma_x, chroma_y) / maxValue;
          m_Inputs[5][y * actualInputPatchSizeW + x] = predBuf.get(COMPONENT_Cr).at(chroma_x, chroma_y) / maxValue;

          m_Inputs[6][y * actualInputPatchSizeW + x] = bsBuf.get(COMPONENT_Y).at(luma_x, luma_y) / maxValue;
          m_Inputs[7][y * actualInputPatchSizeW + x] = bsBuf.get(COMPONENT_Cb).at(chroma_x, chroma_y) / maxValue;
          m_Inputs[8][y * actualInputPatchSizeW + x] = bsBuf.get(COMPONENT_Cr).at(chroma_x, chroma_y) / maxValue;
          
          m_Inputs[9][y * actualInputPatchSizeW + x] = bpmBuf.get(COMPONENT_Y).at(luma_x, luma_y) / 8.0;
          m_Inputs[10][y * actualInputPatchSizeW + x] = baseQP / maxQPValue;
          m_Inputs[11][y * actualInputPatchSizeW + x] = sliceQP / maxQPValue;
#endif
        }
      }

      if (!m_SRModel->apply(m_Inputs))
      {
        std::cerr << "[ERROR] issue during inference" << std::endl;
        exit(-1);
      }

      int centerH = patchBR_y - patchTL_y + 1;
      int centerW = patchBR_x - patchTL_x + 1;

      for (int y = 0; y < centerH; y++)
      {
        for (int x = 0; x < centerW; x++)
        {
          int id_x = patchTL_x + x;
          int id_y = patchTL_y + y;
          int pos_chroma_x = id_x - padPatchTL_x;
          int pos_chroma_y = id_y - padPatchTL_y;

#if SR_FIXED_POINT_IMPLEMENTATION
          cnnBuf.get(COMPONENT_Cb).at(id_x, id_y) = Pel(Clip3<int>(0, 1023, int((m_SRModel->result(0)(0, pos_chroma_y, pos_chroma_x, 4) + (rprBuf.get(COMPONENT_Cb).at(id_x, id_y) << in_left_shift) + offset) >> out_right_shift)));
          cnnBuf.get(COMPONENT_Cr).at(id_x, id_y) = Pel(Clip3<int>(0, 1023, int((m_SRModel->result(0)(0, pos_chroma_y, pos_chroma_x, 5) + (rprBuf.get(COMPONENT_Cr).at(id_x, id_y) << in_left_shift) + offset) >> out_right_shift)));
#else
          cnnBuf.get(COMPONENT_Cb).at(id_x, id_y) = Pel(Clip3<int>(0, 1023, int((m_SRModel->result(0)(0, pos_chroma_y, pos_chroma_x, 4) + (rprBuf.get(COMPONENT_Cb).at(id_x, id_y) / maxValue)) * maxValue + 0.5)));
          cnnBuf.get(COMPONENT_Cr).at(id_x, id_y) = Pel(Clip3<int>(0, 1023, int((m_SRModel->result(0)(0, pos_chroma_y, pos_chroma_x, 5) + (rprBuf.get(COMPONENT_Cr).at(id_x, id_y) / maxValue)) * maxValue + 0.5)));
#endif
          for (int k = 0; k < 4; k++)
          {
            int upScaled_x = patchTL_x * 2 + x * 2 + k % 2;
            int upScaled_y = patchTL_y * 2 + y * 2 + k / 2;
            int pos_x = patchTL_x - padPatchTL_x + x;
            int pos_y = patchTL_y - padPatchTL_y + y;
#if SR_FIXED_POINT_IMPLEMENTATION
            cnnBuf.get(COMPONENT_Y).at(upScaled_x, upScaled_y) = Pel(Clip3<int>(0, 1023, int((m_SRModel->result(0)(0, pos_y, pos_x, k) + (rprBuf.get(COMPONENT_Y).at(upScaled_x, upScaled_y) << in_left_shift)) + offset) >> out_right_shift));
#else
            cnnBuf.get(COMPONENT_Y).at(upScaled_x, upScaled_y) = Pel(Clip3<int>(0, 1023, int((m_SRModel->result(0)(0, pos_y, pos_x, k) + (rprBuf.get(COMPONENT_Y).at(upScaled_x, upScaled_y) / maxValue)) * maxValue + 0.5)));
#endif
          }
        }
      }
    }
  }
}

#endif

#endif

