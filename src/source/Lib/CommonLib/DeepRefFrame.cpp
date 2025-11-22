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

#include "DeepRefFrame.h"

#if JVET_AM0175_NN_INTER_DRF

#include <vector>
#include <sadl/model.h>
#include "DeepRefFrameInference.h"

DeepRefFrame::DeepRefFrame()
{
  m_minRaTempLayerEnableDrf = 3;
  m_insertRaRplIdx          = 1;
  m_insertLdRplIdx          = 2;
  m_modelPath               = "";
  m_initFlag                = false;
}

void DeepRefFrame::create(const std::string &path)
{
  m_modelPath = path;
}

void DeepRefFrame::genDeepRefFrame(const PelUnitBuf &frame1, const PelUnitBuf &frame2, Picture *targetPic)
{
  initDeepRefFrame(frame1, targetPic);
  // prepare data
  auto &inputFrame1 = m_tempFrameBuf[0];
  auto &inputFrame2 = m_tempFrameBuf[1];
  auto &outputFrame = m_tempFrameBuf[2];
  for (int comp = 0; comp < MAX_NUM_COMPONENT; comp++)
  {
    const PelBuf &frameBuf1  = frame1.get((ComponentID) comp);
    const PelBuf &frameBuf2  = frame2.get((ComponentID) comp);
    int     compWidth  = frameBuf1.width;
    int     compHeight = frameBuf1.height;
    for (int row = 0; row < compHeight; row++)
    {
      for (int col = 0; col < compWidth; col++)
      {
        inputFrame1[comp](0, row, col, 0) = frameBuf1.at(col, row);
        inputFrame2[comp](0, row, col, 0) = frameBuf2.at(col, row);
      }
    }
  }
  // run
  m_drfInference->run(inputFrame1, inputFrame2, outputFrame);
  // copy data to targetPic
  for (int comp = 0; comp < MAX_NUM_COMPONENT; comp++)
  {
    PelBuf &targetBuf  = targetPic->m_bufs[0].get(ComponentID(comp));
    int     compWidth  = targetBuf.width;
    int     compHeight = targetBuf.height;
    for (int row = 0; row < compHeight; row++)
      for (int col = 0; col < compWidth; col++)
        targetBuf.at(col, row) = outputFrame[comp](0, row, col, 0);
  }
}

void DeepRefFrame::insertDeepRefFrame(Slice *currSlice, PicList &rcListPic, bool isDecoder, DrfModelType modelType, PicHeader *picHeader, APS** aps)
{
  int pocFrame1 = 0, pocFrame2 = 0;
  if (modelType == DrfModelType::EXTRAPOLATION)
  {
    pocFrame1 = currSlice->getPOC() - 2;
    pocFrame2 = currSlice->getPOC() - 1;
  }
  else
  {
    const int tLayerShift = 5 - currSlice->getTLayer();
    pocFrame1 = currSlice->getPOC() - (1 << tLayerShift);
    pocFrame2 = currSlice->getPOC() + (1 << tLayerShift);
  }

  bool existFrame1 = false, existFrame2 = false;
  for (auto &currPic: rcListPic)
    if (currPic->reconstructed && currPic->getPOC() == pocFrame1)
      existFrame1 = true;
    else if (currPic->reconstructed && currPic->getPOC() == pocFrame2)
      existFrame2 = true;
  
      // bug-fix
  Window curScalingWindow;
  Picture* scalePic1 = nullptr;
  Picture* scalePic2 = nullptr;
  int l_id=0;

  if (existFrame1 && existFrame2)
  {
    PelUnitBuf inputImg[2];

    for (auto &currPic: rcListPic)
    {
      if (currPic->reconstructed && currPic->getPOC() == pocFrame1)
      {
        inputImg[0] = currPic->m_bufs[0];
        curScalingWindow = currPic->getScalingWindow();
      }
      else if (currPic->reconstructed && currPic->getPOC() == pocFrame2)
      {
        inputImg[1] = currPic->m_bufs[0];
        l_id = currPic->layerId;
      }
    }

    tempImg1 = inputImg[0];
    tempImg2 = inputImg[1];
    
    const SPS *sps = currSlice->getSPS();
    const PPS *pps = currSlice->getPPS();

    PelBuf &frameBuf1  = inputImg[0].get((ComponentID) 0);
    PelBuf &frameBuf2  = inputImg[1].get((ComponentID) 0);

    int target_width = pps->getPicWidthInLumaSamples();
    int target_height = pps->getPicHeightInLumaSamples();

    if ((frameBuf1.width != target_width) || (frameBuf1.height != target_height))
    {
      const int refPicWidth = frameBuf1. width;
      const int refPicHeight = frameBuf1.height;
      scalePic1 = new Picture;
      scalePic1->poc = pocFrame1;
        
      const int xScale = ((refPicWidth << ScalingRatio::BITS) + (target_width >> 1)) / target_width;
      const int yScale = ((refPicHeight << ScalingRatio::BITS) + (target_height >> 1)) / target_height;
      ScalingRatio scalingRatio = {xScale, yScale};
      scalePic1->create(true, sps->getChromaFormatIdc(), Size(target_width, target_height), sps->getMaxCUWidth(),
                      sps->getMaxCUWidth() + 16, false, l_id, false);   // todo

      Picture::rescalePicture(scalingRatio, inputImg[0], curScalingWindow, scalePic1->M_BUFS(0, PIC_ORIGINAL), pps->getScalingWindow(), sps->getChromaFormatIdc(), sps->getBitDepths(), true, true,
        sps->getHorCollocatedChromaFlag(), sps->getVerCollocatedChromaFlag());
      tempImg1 = scalePic1->M_BUFS(0, PIC_ORIGINAL);
    }

    if ((frameBuf2.width != target_width) || (frameBuf2.height != target_height))
    {
      const int refPicWidth = frameBuf2. width;
      const int refPicHeight = frameBuf2.height;

      scalePic2 = new Picture;
      scalePic2->poc = pocFrame2;
        
      const int xScale = ((refPicWidth << ScalingRatio::BITS) + (target_width >> 1)) / target_width;
      const int yScale = ((refPicHeight << ScalingRatio::BITS) + (target_height >> 1)) / target_height;
      ScalingRatio scalingRatio = {xScale, yScale};
      scalePic2->create(true, sps->getChromaFormatIdc(), Size(target_width, target_height), sps->getMaxCUWidth(),
                      sps->getMaxCUWidth() + 16, false, l_id, false);   // todo

      Picture::rescalePicture(scalingRatio, inputImg[1], curScalingWindow, scalePic2->M_BUFS(0, PIC_ORIGINAL), pps->getScalingWindow(), sps->getChromaFormatIdc(), sps->getBitDepths(), true, true,
        sps->getHorCollocatedChromaFlag(), sps->getVerCollocatedChromaFlag());
      tempImg2 = scalePic2->M_BUFS(0, PIC_ORIGINAL);
    }

    Picture* targetPic      = new Picture;
    targetPic->poc = currSlice->getPOC();
      
    targetPic->create(true, sps->getChromaFormatIdc(),
                      Size(pps->getPicWidthInLumaSamples(), pps->getPicHeightInLumaSamples()), sps->getMaxCUWidth(),
                      sps->getMaxCUWidth() + 16, false, currSlice->getPic()->layerId - 1, false);   // todo
    targetPic->reconstructed = true;
    targetPic->referenced    = true;
    CodingStructure* targetCs =
      new CodingStructure(g_xuPool);
    targetCs->create(sps->getChromaFormatIdc(),
                     Area(0, 0, pps->getPicWidthInLumaSamples(), pps->getPicHeightInLumaSamples()), false, false);
    targetCs->picture                               = targetPic;
    targetCs->slice                                 = nullptr;
    targetPic->finalInit(currSlice->getVPS(), *sps, *pps, picHeader, aps, nullptr, nullptr);
    targetPic->slices[0]                            = new Slice();
    targetPic->slices[0]->setSPS(sps);
    targetPic->slices[0]->setPPS(pps);
    targetPic->cs                                   = targetCs;
    targetPic->cs->sps                              = sps;

    targetPic->m_extendedBorder                     = false;
    targetPic->unscaledPic                          = targetPic;
    targetPic->longTerm                             = false;
    targetPic->layerId                              = currSlice->getPic()->layerId;
    targetPic->subLayerNonReferencePictureDueToSTSA = false;

    if (modelType == DrfModelType::EXTRAPOLATION)  
      genDeepRefFrame(inputImg[0], inputImg[1], targetPic);
    else
      genDeepRefFrame(tempImg1, tempImg2, targetPic);

    targetPic->extendPicBorder(sps, pps);

    // bug-fix
    if (scalePic1)
    {
      scalePic1->destroy();
      delete scalePic1;
      scalePic1 = nullptr;
    }

    if (scalePic2)
    {
      scalePic2->destroy();
      delete scalePic2;
      scalePic2 = nullptr;
    }

    m_insertRplIdx = m_insertRaRplIdx;
    if (modelType == DrfModelType::EXTRAPOLATION)
      m_insertRplIdx = m_insertLdRplIdx;
    currSlice->insertDeepRefFrame(REF_PIC_LIST_0, targetPic, m_insertRplIdx, isDecoder);
    if (currSlice->isInterB())
      currSlice->insertDeepRefFrame(REF_PIC_LIST_1, targetPic, m_insertRplIdx, isDecoder);

    currSlice->setUseDeepFrame(true);
  }
}

void DeepRefFrame::setDeepRefFrame(Slice *currSlice, PicList &rcListPic, bool isDecoder, PicHeader *picHeader, APS** aps)
{
  if (!currSlice->isInterB())
  {
    insertDeepRefFrame(currSlice, rcListPic, isDecoder, DrfModelType::EXTRAPOLATION, picHeader, aps);
    return;
  }

  bool bLowDelay = true;
  for (int iRefIdx = 0; iRefIdx < currSlice->getNumRefIdx(REF_PIC_LIST_0) && bLowDelay; iRefIdx++)
    if (currSlice->getRefPic(REF_PIC_LIST_0, iRefIdx)
        && currSlice->getRefPic(REF_PIC_LIST_0, iRefIdx)->getPOC() > currSlice->getPOC())
      bLowDelay = false;
  for (int iRefIdx = 0; iRefIdx < currSlice->getNumRefIdx(REF_PIC_LIST_1) && bLowDelay; iRefIdx++)
    if (currSlice->getRefPic(REF_PIC_LIST_1, iRefIdx)
        && currSlice->getRefPic(REF_PIC_LIST_1, iRefIdx)->getPOC() > currSlice->getPOC())
      bLowDelay = false;

  if (bLowDelay && currSlice->getTLayer() == 0)
    insertDeepRefFrame(currSlice, rcListPic, isDecoder, DrfModelType::EXTRAPOLATION, picHeader, aps);
  else if (!bLowDelay && currSlice->getTLayer() >= m_minRaTempLayerEnableDrf)
    insertDeepRefFrame(currSlice, rcListPic, isDecoder, DrfModelType::INTERPOLATION, picHeader, aps);
}

void DeepRefFrame::initDeepRefFrame(const PelUnitBuf &frame, Picture *targetPic)
{
  int width = targetPic->getPicWidthInLumaSamples();
  int height = targetPic->getPicHeightInLumaSamples();
  
  sadl::Dimensions inDim;
  if (m_initFlag)
  {
    if (m_drfInference->getWidth() != width || m_drfInference->getHeight() != height)
    {
      auto &inputFrame1 = m_tempFrameBuf[0];
      auto &inputFrame2 = m_tempFrameBuf[1];
      auto &outputFrame = m_tempFrameBuf[2];
      for (int comp = 0; comp < MAX_NUM_COMPONENT; comp++)
      {
        // Input dimensions = frame-1 dimension
        int compWidth  = frame.get((ComponentID) comp).width;
        int compHeight = frame.get((ComponentID) comp).height;

        inDim = { 1, compHeight, compWidth, 1 };
        inputFrame1[comp].resize(inDim);
        inputFrame2[comp].resize(inDim);
        outputFrame[comp].resize(inDim);
      }
      m_drfInference->resetDimensions(width, height);
    }
    return;
  }

  // allocate memory
  m_tempFrameBuf.resize(3);
  auto &inputFrame1 = m_tempFrameBuf[0];
  auto &inputFrame2 = m_tempFrameBuf[1];
  auto &outputFrame = m_tempFrameBuf[2];
  inputFrame1.resize(3);
  inputFrame2.resize(3);
  outputFrame.resize(3);
  for (int comp = 0; comp < MAX_NUM_COMPONENT; comp++)
  {
    // Input dimensions = frame-1 dimension
    int compWidth  = frame.get((ComponentID) comp).width;
    int compHeight = frame.get((ComponentID) comp).height;

    inDim        = { 1, compHeight, compWidth, 1 };
    inputFrame1[comp].resize(inDim);
    inputFrame2[comp].resize(inDim);
    outputFrame[comp].resize(inDim);
  }
  // init DRFInference
  m_drfInference = std::make_unique<DRFInference>(height, width, m_modelPath);
  m_initFlag     = true;
}

#endif