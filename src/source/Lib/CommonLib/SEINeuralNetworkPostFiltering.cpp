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

/** \file    SEINeuralNetworkPostFiltering.cpp
   \brief    SEI NN post filtering (application) class
*/

#include "CommonLib/CommonDef.h"
#include <cmath>
#include "CommonLib/SEI.h"
#include "SEINeuralNetworkPostFiltering.h"

#include "sadl/model.h"

#include <valarray>

SEINeuralNetworkPostFiltering::SEINeuralNetworkPostFiltering()
: m_picList()
{

}

#if NN_POST_FILTERING
SEINeuralNetworkPostFiltering::~SEINeuralNetworkPostFiltering() = default;

void SEINeuralNetworkPostFiltering::destroy()
{
  clearClvsNnpfcSEIs();
}

void SEINeuralNetworkPostFiltering::clearClvsNnpfcSEIs()
{
  for (auto sei: m_clvsNnpfcSEIs)
  {
    delete sei;
  }
  m_clvsNnpfcSEIs.clear();
}

void SEINeuralNetworkPostFiltering::createClvsNnpfcSEIs(const SEIMessages &nnpfcList)
{
  clearClvsNnpfcSEIs();
  for (auto sei: nnpfcList)
  {
    auto nnpfc = new SEINeuralNetworkPostFilterCharacteristics(*(SEINeuralNetworkPostFilterCharacteristics*) sei);
    m_clvsNnpfcSEIs.push_back(nnpfc);
  }
}

void SEINeuralNetworkPostFiltering::loadModel()
{
  for (auto sei : m_clvsNnpfcSEIs)
  {
    auto nnpfc = (SEINeuralNetworkPostFilterCharacteristics*) sei;
    if (nnpfc->m_baseFlag && nnpfc->m_propertyPresentFlag && !m_modelIsLoaded)
    {
      CHECK(
        nnpfc->m_inpFormatIdc == 0 && std::string(typeid(TypeSadlNnpf).name()) != std::string(typeid(float).name()),
        "When nnpfc_inp_format_idc is equal to 0, TypeSadlNnpf shall be float");
      CHECK(
        nnpfc->m_inpFormatIdc == 1 && std::string(typeid(TypeSadlNnpf).name()) != std::string(typeid(int16_t).name()),
        "When nnpfc_inp_format_idc is equal to 1, TypeSadlNnpf shall be int16_t");

      std::ifstream modelFile(nnpfc->m_uri, std::ios::binary);

      if (!modelFile)
      {
        std::cerr << "[ERROR] unable to open NNPF model " << nnpfc->m_uri << std::endl;
        exit(-1);
      }

      m_sadlModel.reset(new sadl::Model<TypeSadlNnpf>());

      if ((!m_sadlModel->load(modelFile)))
      {
        std::cerr << "[ERROR] Unable to read NNPF model: " << nnpfc->m_uri << std::endl;
        exit(-1);
      }

      modelFile.close();

      m_sadlInputs = m_sadlModel->getInputsTemplate();

      if (!m_sadlModel->init(m_sadlInputs))
      {
        std::cerr << "[ERROR] Initialising NNPF model" << std::endl;
        exit(-1);
      }

      m_modelIsLoaded = true;
    }
  }
}
#endif

void SEINeuralNetworkPostFiltering::setPicActivatedNnpfc(Picture* picture)
{
  SEIMessages seiList = getSeisByType(picture->SEIs, SEI::PayloadType::NEURAL_NETWORK_POST_FILTER_ACTIVATION);
  std::map<uint32_t, bool> tmpIsNnpfActivatedForPic;
  for (auto sei : seiList)
  {
    auto nnpfa = (SEINeuralNetworkPostFilterActivation*) sei;
    auto nnpfc = getNnpfcWithGivenId(m_clvsNnpfcSEIs, nnpfa->m_targetId);
    CHECK(nullptr == nnpfc, "There must be a NNPFC with nnpfc_id equal to nnpfa_target_id");
    if (nnpfa->m_cancelFlag)
    {
      tmpIsNnpfActivatedForPic[nnpfa->m_targetId] = false;
      m_isNnpfActiveForCLVS[nnpfa->m_targetId]    = false;
    }
    else
    {
      if (nnpfa->m_persistenceFlag)
      {
        m_isNnpfActiveForCLVS[nnpfa->m_targetId] = true;
      }
      else
      {
        tmpIsNnpfActivatedForPic[nnpfa->m_targetId] = true;
        m_isNnpfActiveForCLVS[nnpfa->m_targetId] = false;  // Cancel the persistence of an NNPFA SEI message with any subsequent NNPFA SEI message with the same nnpfa_target_id
      }
      CHECK((uint32_t)nnpfa->m_outputFlag.size() > nnpfc->m_numInpPicsInOutputTensor, "The value of nnpfa_num_output_entries shall be in the range of 0 to NumInpPicsInOutputTensor");
      CHECK(!nnpfa->m_promptUpdateFlag && nnpfc->m_inbandPromptFlag && nnpfc->m_prompt.empty(), "When nnpfa_prompt_update_flag is equal 0 and nnpfc_inband_prompt_flag is equal 1, nnpfc_prompt shall not be a null string")
    }
  }

  std::map<uint32_t, bool> isNnpfActivactedForPic = m_isNnpfActiveForCLVS;
  for (auto it: tmpIsNnpfActivatedForPic)
  {
    isNnpfActivactedForPic.insert_or_assign(it.first, it.second);
  }
  
  for (auto it : isNnpfActivactedForPic)
  {
    if (it.second)
    {
      auto nnpfc = getNnpfcWithGivenId(m_clvsNnpfcSEIs, it.first);
      picture->m_nnpfcActivated.push_back(new SEINeuralNetworkPostFilterCharacteristics(*nnpfc));
    }
  }
}


void SEINeuralNetworkPostFiltering::filterPictures(PicList& picList)
{
  m_picList = PicVector(picList.begin(), picList.end());
  bool prevPicIsLastInClvs = true;
  for (Picture* currCodedPic: m_picList)
  {
    const NalUnitType picType = currCodedPic->getPictureType();

    if (picType == NAL_UNIT_CODED_SLICE_IDR_N_LP || picType == NAL_UNIT_CODED_SLICE_IDR_W_RADL
        || ((picType == NAL_UNIT_CODED_SLICE_CRA || picType == NAL_UNIT_CODED_SLICE_GDR) && prevPicIsLastInClvs))
    {
#if NN_POST_FILTERING
      SEIMessages nnpfcList = getSeisByType(currCodedPic->SEIs, SEI::PayloadType::NEURAL_NETWORK_POST_FILTER_CHARACTERISTICS);
      if (!nnpfcList.empty())
      {
        createClvsNnpfcSEIs(nnpfcList);
      }
#else
      m_clvsNnpfcSEIs = getSeisByType(currCodedPic->SEIs, SEI::PayloadType::NEURAL_NETWORK_POST_FILTER_CHARACTERISTICS);
#endif

      for (std::list<SEI*>::iterator it = m_clvsNnpfcSEIs.begin(); it != m_clvsNnpfcSEIs.end(); it++)
      {
        SEINeuralNetworkPostFilterCharacteristics *nnpfcSEI = (SEINeuralNetworkPostFilterCharacteristics*)(*it);
        for (std::list<SEI*>::iterator it2 = it; it2 != m_clvsNnpfcSEIs.end(); it2++)
        {
          SEINeuralNetworkPostFilterCharacteristics *nnpfcSEI2 = (SEINeuralNetworkPostFilterCharacteristics*)(*it2);
          CHECK(nnpfcSEI->m_id == nnpfcSEI2->m_id && nnpfcSEI->m_baseFlag && nnpfcSEI2->m_baseFlag && !(*nnpfcSEI == *nnpfcSEI2), "All NNPFC SEI messages in a CLVS that have a particular nnpfc_id value and nnpfc_base_flag equal to 1 shall have identical SEI payload content.");
          CHECK(nnpfcSEI->m_id == nnpfcSEI2->m_id && nnpfcSEI->m_purpose != nnpfcSEI2->m_purpose, "All NNPFC SEI messages with a particular value of nnpfc_id within a CLVS shall have the same value of nnpfc_purpose.");
        }
      }

#if NN_POST_FILTERING
      if (currCodedPic->isEosPresentInPic)
      {
#endif
      m_isNnpfActiveForCLVS.clear();
      m_clvsPicList.clear();
#if NN_POST_FILTERING
      }
#endif
      auto p = std::find(m_picList.begin(), m_picList.end(), currCodedPic);
      m_clvsPicList.push_back(*p);
      Picture* prevPic = *p++;
      for (; p != m_picList.end(); p++)
      {
        const NalUnitType picTypeCurr = (*p)->getPictureType();
        if (picTypeCurr == NAL_UNIT_CODED_SLICE_IDR_N_LP || picTypeCurr == NAL_UNIT_CODED_SLICE_IDR_W_RADL
          || ((picTypeCurr == NAL_UNIT_CODED_SLICE_CRA || picTypeCurr == NAL_UNIT_CODED_SLICE_GDR) && prevPic->isEosPresentInPic))
        {
          break;
        }
        m_clvsPicList.push_back(*p);
        prevPic = *p;
      }
    }

#if NN_POST_FILTERING
    loadModel();
#endif

    setPicActivatedNnpfc(currCodedPic);
    if (currCodedPic->m_nnpfcActivated.empty())
    {
#if NN_POST_FILTERING
      CPelUnitBuf recoBuf = currCodedPic->getRecoBuf();
      PelUnitBuf nnpfBuf  = currCodedPic->getNnpfRecoBuf();
      nnpfBuf.copyFrom(recoBuf);
#endif
      prevPicIsLastInClvs = currCodedPic->isEosPresentInPic;
      continue;
    }

    const SPS *sps = currCodedPic->slices[0]->getSPS();
    const PPS* pps = currCodedPic->slices[0]->getPPS();
    const int subWidthC  = SPS::getWinUnitX(sps->getChromaFormatIdc());
    const int subHeightC = SPS::getWinUnitY(sps->getChromaFormatIdc());

    uint32_t sourceWidth = pps->getPicWidthInLumaSamples()
                           - subWidthC
                               * (pps->getConformanceWindow().getWindowLeftOffset()
                                  + pps->getConformanceWindow().getWindowRightOffset());
    uint32_t sourceHeight = pps->getPicHeightInLumaSamples()
                            - subHeightC
                                * (pps->getConformanceWindow().getWindowTopOffset()
                                   + pps->getConformanceWindow().getWindowBottomOffset());

    uint32_t croppedWidth;
    uint32_t croppedHeight;

    auto superResolutionNnpfc = getSuperResolutionNnpfc(currCodedPic->m_nnpfcActivated);

    if (nullptr != superResolutionNnpfc)
    {
      croppedWidth  = superResolutionNnpfc->m_picWidthInLumaSamples;
      croppedHeight = superResolutionNnpfc->m_picHeightInLumaSamples;

      int outputPicWidth  = (int)ceil(((double) croppedWidth * (superResolutionNnpfc->m_picWidthNumeratorMinus1 + 1)) / (superResolutionNnpfc->m_picWidthDenominatorMinus1 + 1));
      int outputPicHeight = (int)ceil(((double) croppedHeight * (superResolutionNnpfc->m_picHeightNumeratorMinus1 + 1)) / (superResolutionNnpfc->m_picHeightDenominatorMinus1 + 1));

      CHECK(outputPicWidth == croppedWidth && outputPicHeight == croppedHeight, "When resolutionResamplingFlag is equal to 1, either nnpfcOutputPicWidth is not equal to CroppedWidth or nnpfcOutputPicHeight is not equal to CroppedHeight.");

      if ((superResolutionNnpfc->m_purpose & NNPC_PurposeType::SPATIAL_EXTRAPOLATION) != 0)
      {
        int outputPicWidth1 = outputPicWidth + superResolutionNnpfc->m_outSubWidthC * (superResolutionNnpfc->m_spatialExtrapolationLeftOffset + superResolutionNnpfc->m_spatialExtrapolationRightOffset);
        int outputPicHeight1 = outputPicHeight + superResolutionNnpfc->m_outSubHeightC * (superResolutionNnpfc->m_spatialExtrapolationTopOffset + superResolutionNnpfc->m_spatialExtrapolationBottomOffset);

        CHECK(outputPicWidth1 == 0 || outputPicWidth1 % superResolutionNnpfc->m_outSubWidthC != 0, "When SpatialExtrapolation is equal to 1, the outputPicWidth1 must be greater than 0 and outputPicWidth1 % outSubWidthC shall equal 0.");
        CHECK(outputPicHeight1 == 0 || outputPicHeight1 % superResolutionNnpfc->m_outSubHeightC != 0, "When SpatialExtrapolation is equal to 1, the outputPicHeight1 must be greater than 0 and outputPicHeight1 % outSubHeightC shall equal 0.");
      }

    }
    else
    {
      croppedWidth = pps->getPicWidthInLumaSamples()
                     - subWidthC
                         * (pps->getConformanceWindow().getWindowLeftOffset()
                            + pps->getConformanceWindow().getWindowRightOffset());
      croppedHeight = pps->getPicHeightInLumaSamples()
                      - subHeightC
                          * (pps->getConformanceWindow().getWindowTopOffset()
                             + pps->getConformanceWindow().getWindowBottomOffset());
    }

#if NN_POST_FILTERING
    const Slice &slice = *currCodedPic->slices[0];
    m_bitDepths = sps->getBitDepths();
    m_clpRngs = slice.clpRngs();

    m_subWidthC  = subWidthC;
    m_subHeightC = subHeightC;
#endif

    for (auto sei : currCodedPic->m_nnpfcActivated)
    {
      auto currNnpfc = (SEINeuralNetworkPostFilterCharacteristics*) sei;
      checkInputPics(currCodedPic, currNnpfc, sourceWidth, sourceHeight, croppedWidth, croppedHeight);

#if NN_POST_FILTERING
      if ((currNnpfc->m_purpose & NNPC_PurposeType::RESOLUTION_UPSAMPLING) == 0)
      {
        currNnpfc->m_picWidthInLumaSamples = croppedWidth;
        currNnpfc->m_picHeightInLumaSamples = croppedHeight;
      }

      if (currNnpfc->m_constantPatchSizeFlag)
      {
        m_inpPatchWidth = currNnpfc->m_patchWidthMinus1 + 1;
        m_inpPatchHeight = currNnpfc->m_patchHeightMinus1 + 1;
      }
      else
      {
        // In SADL, the input template includes the extended patch dimensions (patch width/height + overlap)
        int extendedPatchWidth = m_sadlInputs[0].dims()[1];
        m_inpPatchWidth = extendedPatchWidth - 2 * currNnpfc->m_overlap;
        int inpPatchWidthDivisor = currNnpfc->m_extendedPatchWidthCdDeltaMinus1 + 1 + 2 * currNnpfc->m_overlap;

        CHECK(extendedPatchWidth % inpPatchWidthDivisor != 0,
              "When nnpfc_constant_patch_size_flag is equal to 0, the value of inpPatchWidth + 2 * nnpfc_overlap "
              "shall be a positive integer multiple of nnpfc_extended_patch_width_cd_delta_minus1 + 1 + 2 * nnpfc_overlap");
        CHECK(m_inpPatchWidth > croppedWidth,
              "When nnpfc_constant_patch_size_flag is equal to 0, inpPatchWidth shall be less of equal to CroppedWidth");

        int extendedPatchHeight = m_sadlInputs[0].dims()[2];
        m_inpPatchHeight = extendedPatchHeight - 2 * currNnpfc->m_overlap;
        int inpPatchHeightDivisor = currNnpfc->m_extendedPatchHeightCdDeltaMinus1 + 1 + 2 * currNnpfc->m_overlap;
        CHECK(extendedPatchHeight % inpPatchHeightDivisor != 0,
              "When nnpfc_constant_patch_size_flag is equal to 0, the value of inpPatchHeight + 2 * nnpfc_overlap "
              "shall be a positive integer multiple of nnpfc_extended_patch_height_cd_delta_minus1 + 1+ 2 * nnpfc_overlap");
        CHECK(m_inpPatchHeight > croppedHeight,
              "When nnpfc_constant_patch_size_flag is equal to 0, inpPatchHeight shall be less of equal to CroppedHeight");
      }

      m_nnpfcOutputPicWidth = static_cast<int>(std::ceil(croppedWidth * (currNnpfc->m_picWidthNumeratorMinus1 + 1) / (currNnpfc->m_picWidthDenominatorMinus1 + 1)));
      m_nnpfcOutputPicHeight = static_cast<int>(std::ceil(croppedHeight * (currNnpfc->m_picHeightNumeratorMinus1 + 1) / (currNnpfc->m_picHeightDenominatorMinus1 + 1)));

      m_outPatchWidth = (m_nnpfcOutputPicWidth * m_inpPatchWidth) / croppedWidth;
      CHECK(
        m_outPatchWidth * croppedWidth != m_nnpfcOutputPicWidth * m_inpPatchWidth,
        "outputPatchWidth * CroppedWidth shall be equal to nnpfcOutputPicWidth * inpPatchWidth");

      m_outPatchHeight = (m_nnpfcOutputPicHeight * m_inpPatchHeight) / croppedHeight;
      CHECK(
        m_outPatchHeight * croppedHeight != currNnpfc->m_picHeightInLumaSamples * m_inpPatchHeight,
        "outputPatchHeight * CroppedHeight shall be equal to nnpfcOutputPicHeight * inpPatchHeight");

      if ((currNnpfc->m_purpose & NNPC_PurposeType::CHROMA_UPSAMPLING) != 0)
      {
        m_outSubWidthC  = currNnpfc->m_outSubCFlag ? 1 : 2;
        m_outSubHeightC = currNnpfc->m_outSubCFlag ? 1 : 1;
      }
      else if ((currNnpfc->m_purpose & NNPC_PurposeType::COLOURIZATION) != 0)
      {
        if (currNnpfc->m_outColourFormatIdc == ChromaFormat::_420)
        {
          m_outSubWidthC  = 2;
          m_outSubHeightC = 2;
        }
        else if (currNnpfc->m_outColourFormatIdc == ChromaFormat::_422)
        {
          m_outSubWidthC  = 2;
          m_outSubHeightC = 1;
        }
        else if (currNnpfc->m_outFormatIdc == 3)
        {
          m_outSubWidthC  = 1;
          m_outSubHeightC = 1;
        }
      }
      else
      {
        m_outSubWidthC  = subWidthC;
        m_outSubHeightC = subHeightC;
      }

      m_horCScaling = subWidthC / m_outSubWidthC;
      m_verCScaling = subHeightC / m_outSubHeightC;

      m_outputPatchCWidth  = m_outPatchWidth * m_horCScaling;
      m_outputPatchCHeight = m_outPatchHeight * m_verCScaling;

      float strengthControlVal = slice.getSliceQpBase() / float(MAX_QP);

      PelUnitBuf filteredPic = currCodedPic->getNnpfRecoBuf();

      if (currNnpfc->m_inpOrderIdc == 0 || currNnpfc->m_inpOrderIdc == 2)
      {
        for (int cTop = 0; cTop < croppedHeight; cTop += m_inpPatchHeight)
        {
          for (int cLeft = 0; cLeft < croppedWidth; cLeft += m_inpPatchWidth)
          {
            deriveInputTensors(currNnpfc, cTop, cLeft, strengthControlVal);
            sadl::Tensor<TypeSadlNnpf> outputTensor = postProcessingFilter(currNnpfc);
            storeOutputTensors(outputTensor, filteredPic, currNnpfc, cTop, cLeft);
          }
        }
      }
      else if (currNnpfc->m_inpOrderIdc == 1)
      {
        for (int cTop = 0; cTop < croppedHeight / m_subHeightC; cTop += m_inpPatchHeight)
        {
          for (int cLeft = 0; cLeft < croppedWidth / m_subWidthC; cLeft += m_inpPatchWidth)
          {
            deriveInputTensors(currNnpfc, cTop, cLeft, strengthControlVal);
            sadl::Tensor<TypeSadlNnpf> outputTensor = postProcessingFilter(currNnpfc);
            storeOutputTensors(outputTensor, filteredPic, currNnpfc, cTop, cLeft);
          }
        }
      }
      else if (currNnpfc->m_inpOrderIdc == 3)
      {
        for (int cTop = 0; cTop < croppedHeight; cTop += m_inpPatchHeight * 2)
        {
          for (int cLeft = 0; cLeft < croppedWidth; cLeft += m_inpPatchWidth * 2)
          {
            deriveInputTensors(currNnpfc, cTop, cLeft, strengthControlVal);
            sadl::Tensor<TypeSadlNnpf> outputTensor = postProcessingFilter(currNnpfc);
            storeOutputTensors(outputTensor, filteredPic, currNnpfc, cTop, cLeft);
          }
        }
      }

#endif
    }

    prevPicIsLastInClvs = currCodedPic->isEosPresentInPic;
  }
}

void SEINeuralNetworkPostFiltering::checkInputPics(
  Picture* currCodedPic, const SEINeuralNetworkPostFilterCharacteristics* currNnpfc,
  uint32_t sourceWidth, uint32_t sourceHeight, uint32_t croppedWidth, uint32_t croppedHeight)
{
  uint32_t numInputPics = currNnpfc->m_numberInputDecodedPicturesMinus1 + 1;

  std::vector<uint32_t> inputPicPoc(numInputPics, 0);
  uint32_t currPicPOC = currCodedPic->getPOC();
  inputPicPoc[0] = currPicPOC;

#if NN_POST_FILTERING
  m_inputPics.resize(numInputPics);
  m_inputPics[0] = currCodedPic;
#endif

  if (numInputPics > 1)
  {
    bool fpCurrPicArrangementTypeIsFive = false;
    bool fpCurrPicFrameIsFrame0Flag     = false;
    if ((currNnpfc->m_purpose & NNPC_PurposeType::FRAME_RATE_UPSAMPLING) != 0)
    {
      const SEIMessages currPicFramePacking = getSeisByType(currCodedPic->SEIs, SEI::PayloadType::FRAME_PACKING);
      if (!currPicFramePacking.empty())
      {
        const SEIFramePacking* seiFramePacking = (SEIFramePacking*) *(currPicFramePacking.begin());
        fpCurrPicArrangementTypeIsFive = seiFramePacking->m_arrangementType == 5;
        fpCurrPicFrameIsFrame0Flag = seiFramePacking->m_currentFrameIsFrame0Flag;
      }
    }

    for (int i = 1; i < numInputPics; i++)
    {
      inputPicPoc[i]    = inputPicPoc[i - 1];
      Picture* inputPic = m_picList[i - 1];
#if NN_POST_FILTERING
      m_inputPics[i] = inputPic;
#endif
      if ((currNnpfc->m_purpose & NNPC_PurposeType::FRAME_RATE_UPSAMPLING) != 0 && fpCurrPicArrangementTypeIsFive)
      {
        SEIMessages inputPicFramePacking = getSeisByType(inputPic->SEIs, SEI::PayloadType::FRAME_PACKING);
        if (!inputPicFramePacking.empty())
        {
          const SEIFramePacking* seiFramePacking = (SEIFramePacking*) *(inputPicFramePacking.begin());
          CHECK((seiFramePacking->m_arrangementType != 5
                 || seiFramePacking->m_currentFrameIsFrame0Flag != fpCurrPicFrameIsFrame0Flag),
                "If currCodedPic is associated with a frame packing arrangement SEI message with fp_arrangement_type equal to 5, "
                "inputPicPoc[i] must have the same value for fp_arrangement_type and fp_current_frame_is_frame0_flag");
        }
      }

      if (sourceWidth != croppedWidth || sourceHeight != croppedHeight)
      {
        bool inputPicUsesNnpfResolutionAdaptation = false;
        for (auto sei : inputPic->m_nnpfcActivated)
        {
          const auto *inputNnpfc = (SEINeuralNetworkPostFilterCharacteristics*)sei;
          if ((inputNnpfc->m_purpose & NNPC_PurposeType::RESOLUTION_UPSAMPLING) != 0)
          {
            CHECK(inputNnpfc->m_picWidthInLumaSamples != croppedWidth || inputNnpfc->m_picHeightInLumaSamples != croppedHeight, "Input picture shall have a super resolution NNPF activated");
            inputPicUsesNnpfResolutionAdaptation = true;
            break;
          }
        }
        CHECK(!inputPicUsesNnpfResolutionAdaptation, "Input picture does not uses a super resolution NNPF");
      }
    }
  }

  bool fpCurrPicArrangementTypeIsTemporalInterleave = false;
  bool fpCurrPicFrameIsFrame0Flag                   = false;
  const SEIMessages currPicFramePacking = getSeisByType(currCodedPic->SEIs, SEI::PayloadType::FRAME_PACKING);
  if (!currPicFramePacking.empty())
  {
    const SEIFramePacking* seiFramePacking = (SEIFramePacking*) *(currPicFramePacking.begin());
    fpCurrPicArrangementTypeIsTemporalInterleave = seiFramePacking->m_arrangementType == 5;
    fpCurrPicFrameIsFrame0Flag = seiFramePacking->m_currentFrameIsFrame0Flag;
  }

  SEIMessages nnpfaList = getSeisByType(currCodedPic->SEIs, SEI::PayloadType::NEURAL_NETWORK_POST_FILTER_ACTIVATION);
  SEINeuralNetworkPostFilterActivation* nnpfa = nullptr;

  // Find nnpfa that activated current nnpfc
  for (auto sei : nnpfaList)
  {
    auto nnpfaCand = (SEINeuralNetworkPostFilterActivation*) sei;
    if (nnpfaCand->m_targetId == currNnpfc->m_id)
    {
      nnpfa = nnpfaCand;
      break;
    }
  }

  if (nnpfa != nullptr)
  {
    int numPicsCurrLayer = 0;
    Picture *lastPic = nullptr;
    for (auto pic : m_picList)
    {
      if (pic->layerId == currCodedPic->layerId)
      {
        ++numPicsCurrLayer;
        if (lastPic == nullptr || (pic->getPOC() > lastPic->getPOC()))
        {
          lastPic = pic;
        }
      }
    }

    bool isCurrPicLastInOutputOrder = lastPic != nullptr && currCodedPic == lastPic;

    bool pictureRateUpsamplingFlag = (currNnpfc->m_purpose & FRAME_RATE_UPSAMPLING) != 0;
    int greaterThan0count = 0;
    int numPostRoll = 0;
    if (pictureRateUpsamplingFlag)
    {
      for (int i = 1; i < currNnpfc->m_numberInputDecodedPicturesMinus1; i++)
      {
        if (currNnpfc->m_numberInterpolatedPictures[i] > 0)
        {
          greaterThan0count++;
          numPostRoll = i;
        }
      }
      CHECK( numPicsCurrLayer > numInputPics && greaterThan0count > 1, "Disallow generating NNPF output pictures between any particular pair of consecutive input pictures more than once." );
    }

    Picture* lastPicInClvsInOutputOrder = *m_clvsPicList.begin();
    for (auto p = m_clvsPicList.begin(); p != m_clvsPicList.end(); p++)
    {
      if ((*p)->getPOC() > lastPicInClvsInOutputOrder->getPOC())
      {
        lastPicInClvsInOutputOrder = *p;
      }
    }

    int numInferences;
    if ( currNnpfc->m_purpose == FRAME_RATE_UPSAMPLING && nnpfa->m_persistenceFlag && greaterThan0count == 1
      && (isCurrPicLastInOutputOrder || (currCodedPic == lastPicInClvsInOutputOrder && nnpfa->m_noFollCLVSFlag)) )
    {
      numInferences = 1 + numPostRoll;
    }
    else if (!pictureRateUpsamplingFlag && numInputPics > 1 && nnpfa->m_persistenceFlag)
    {
      std::vector<int> inpIdx;
      greaterThan0count = 0;
      numPostRoll = 0;
      for (int idx = 0; idx < numInputPics; idx++)
      {
        if (currNnpfc->m_inputPicOutputFlag[idx])
        {
          inpIdx.push_back(idx);
        }
      }
      for (int idx = 0; idx < inpIdx.size(); idx++)
      {
        if (nnpfa->m_outputFlag[idx])
        {
          greaterThan0count++;
          if (inpIdx[idx] > 0)
          {
            numPostRoll = inpIdx[idx];
          }
        }
      }
      numInferences = 1;
      if ( greaterThan0count == 1 && (isCurrPicLastInOutputOrder || (currCodedPic == lastPicInClvsInOutputOrder && nnpfa->m_noFollCLVSFlag)) )
      {
        numInferences += numPostRoll;
      }
    }
    else
    {
      numInferences = 1;
    }

    for (int j = 0; j < numInferences; j++)
    {
      std::vector<Picture*> inputPic(numInputPics);
      std::vector<bool> inputPresentFlag(numInputPics);

      if (j > 0)
      {
        for (int k = 0; k <= (j - 1); k++)
        {
          inputPic[k] = currCodedPic;
          inputPresentFlag[k] = false;
        }
      }
      inputPic[j] = currCodedPic;
      inputPresentFlag[j] = true;

      if (numInputPics > 1)
      {
        for (int i = j + 1; i <= (numInputPics - 1); i++)
        {
          Picture *prevPic                                   = nullptr;
          Picture *prevPicWithTemporalInterleaveFramePacking = nullptr;

          for (auto pic : m_picList)
          {
            if (pic->layerId == currCodedPic->layerId && pic->getPOC() < inputPic[i - 1]->getPOC())
            {
              if (prevPic == nullptr || pic->getPOC() > prevPic->getPOC())
              {
                prevPic = pic;
              }
              if (prevPicWithTemporalInterleaveFramePacking == nullptr || pic->getPOC() > prevPicWithTemporalInterleaveFramePacking->getPOC())
              {
                SEIMessages picFramePacking = getSeisByType(pic->SEIs, SEI::PayloadType::FRAME_PACKING);
                if (!picFramePacking.empty())
                {
                  const SEIFramePacking* seiFramePacking = (SEIFramePacking*) *(picFramePacking.begin());
                  if (seiFramePacking->m_arrangementType == 5 && seiFramePacking->m_currentFrameIsFrame0Flag == fpCurrPicFrameIsFrame0Flag)
                  {
                    prevPicWithTemporalInterleaveFramePacking = pic;
                  }
                }
              }
            }
          }

          if (pictureRateUpsamplingFlag && fpCurrPicArrangementTypeIsTemporalInterleave && prevPicWithTemporalInterleaveFramePacking != nullptr && (!nnpfa->m_noPrevCLVSFlag || isPicInCurrentClvs(prevPicWithTemporalInterleaveFramePacking)))
          {
            inputPic[i]         = prevPicWithTemporalInterleaveFramePacking;
            inputPresentFlag[i] = true;
          }
          else if (!pictureRateUpsamplingFlag && prevPic != nullptr && (!nnpfa->m_noPrevCLVSFlag || isPicInCurrentClvs(prevPic)))
          {
            inputPic[i]         = prevPic;
            inputPresentFlag[i] = true;
          }
          else if (!fpCurrPicArrangementTypeIsTemporalInterleave && prevPic != nullptr && (!nnpfa->m_noPrevCLVSFlag || isPicInCurrentClvs(prevPic)))
          {
            inputPic[i]         = prevPic;
            inputPresentFlag[i] = true;
          }
          else
          {
            inputPic[i]         = inputPic[i - 1];
            inputPresentFlag[i] = false;
            CHECK( pictureRateUpsamplingFlag && currNnpfc->m_numberInterpolatedPictures[i - 1] > 0, "It is a requirement of bitstream conformance that when PictureRateUpsamplingFlag is equal to 1, nnpfc_interpolated_pics[i - 1] shall not be greater than 0");
          }
        }
      }
    }
  }

}

bool SEINeuralNetworkPostFiltering::isPicInCurrentClvs(Picture* pic)
{
  bool picInClvs = false;

  for (auto p = m_clvsPicList.begin(); p != m_clvsPicList.end(); p++)
  {
    if (*p == pic)
    {
      picInClvs = true;
      break;
    }
  }

  return picInClvs;
}

#if NN_POST_FILTERING
int SEINeuralNetworkPostFiltering::reflect(int x, int y)
{
  if (y < 0)
  {
    return std::min(-y, x);
  }

  if (y > x)
  {
    return std::max(x - (y - x), 0);
  }

  return y;
}

int SEINeuralNetworkPostFiltering::wrap(int x, int y)
{
  if (y < 0)
  {
    return std::max(0, x + y + 1);
  }

  if (y > x)
  {
    return std::min(x, y - x - 1);
  }

  return y;
}

int SEINeuralNetworkPostFiltering::inpSampleVal(const CPelBuf& croppedPic, int y, int x, int paddingType, int paddingVal)
{
  int sampleVal = 0;
  int picWidth  = croppedPic.width;
  int picHeight = croppedPic.height;
  if (paddingType == NNPC_PaddingType::ZERO_PADDING)
  {
    if (y < 0 || x < 0 || y > picHeight || x >= picWidth)
    {
      sampleVal = 0;
    }
    else
    {
      sampleVal = croppedPic.at(x, y);
    }
  }
  else if (paddingType == NNPC_PaddingType::REPLICATION_PADDING)
  {
    sampleVal = croppedPic.at(Clip3(0, picWidth - 1, x), Clip3(0, picHeight - 1, y));
  }
  else if (paddingType == NNPC_PaddingType::REFLECTION_PADDING)
  {
    sampleVal = croppedPic.at(reflect(picWidth - 1, x), reflect(picHeight - 1, y));
  }
  else if (paddingType == NNPC_PaddingType::WRAP_AROUND_PADDING)
  {
    if (y >= 0 && y < picHeight)
    {
      sampleVal = croppedPic.at(wrap(picWidth - 1, x), y);
    }
  }
  else if (paddingType == NNPC_PaddingType::FIXED_PADDING)
  {
    if (y < 0 || x < 0 || y > picHeight || x >= picWidth)
    {
      sampleVal = paddingVal;
    }
    else
    {
      sampleVal = croppedPic.at(x, y);
    }
  }
  return sampleVal;
}

TypeSadlNnpf SEINeuralNetworkPostFiltering::formatInpSampleVal(int x, int bitDepth, int inpFormatIdc, int inpTensorBitDepth)
{
  TypeSadlNnpf y = 0;
  if (inpFormatIdc == 0)
  {
    y = x / (TypeSadlNnpf)((1 << bitDepth) - 1);
  }
  else if (inpFormatIdc == 1)
  {
    int shift = bitDepth - inpTensorBitDepth;
    if (inpTensorBitDepth >= bitDepth)
    {
      y = x << (inpTensorBitDepth - bitDepth);
    }
    else
    {
      y = (x + (1 << (shift - 1))) >> shift;
    }
  }
  return y;
}

void SEINeuralNetworkPostFiltering::deriveInputTensors(const SEINeuralNetworkPostFilterCharacteristics* nnpfc, int cTop, int cLeft, float strengthControlVal)
{
  int overlap            = nnpfc->m_overlap;
  int numInputPics       = nnpfc->m_numberInputDecodedPicturesMinus1 + 1;
  int inpTensorBitDepthY = nnpfc->m_inpTensorBitDepthLumaMinus8 + 8;
  int inpTensorBitDepthC = nnpfc->m_inpTensorBitDepthChromaMinus8 + 8;

  std::vector<sadl::Tensor<TypeSadlNnpf>>&inputTensor = m_sadlInputs;

  for (int i = 0; i < numInputPics; i++)
  {
    const Picture* inputPic = m_inputPics[i];

    const CPelUnitBuf &croppedPic = inputPic->getRecoBuf();
    const CPelBuf &croppedYPic    = croppedPic.get(COMPONENT_Y);
    const CPelBuf &croppedCbPic   = croppedPic.get(COMPONENT_Cb);
    const CPelBuf &croppedCrPic   = croppedPic.get(COMPONENT_Cr);

    CHECK(
      nnpfc->m_auxInpIdc == 1 && (strengthControlVal <= -1 || strengthControlVal > 1),
      "When nnpfc_auxiliary_inp_idc is equal to 1, StrengthControlVal shall be a real number in the range 0 to 1");

    auto strengthControlScaledVal = static_cast<TypeSadlNnpf>(nnpfc->m_inpFormatIdc == 1
                                    ? std::floor(strengthControlVal * ((1 << inpTensorBitDepthY) - 1))
                                    : strengthControlVal);

    if (nnpfc->m_inpOrderIdc == 0)
    {
      int inpChannels = nnpfc->m_auxInpIdc == 0 ? 1 : 2;

      for (int yP = -overlap; yP < m_inpPatchHeight + overlap; yP++)
      {
        for (int xP = -overlap; xP < m_inpPatchWidth + overlap; xP++)
        {
          int yPolvlp = yP + overlap;
          int xPolvlp = xP + overlap;

          int start = (m_inpPatchWidth + overlap * 2) * inpChannels * numInputPics * xPolvlp + inpChannels * numInputPics * yPolvlp;

          int inpVal = inpSampleVal(croppedYPic, cTop + yP, cLeft + xP, nnpfc->m_paddingType, nnpfc->m_lumaPadding);
          inputTensor[0][start] = formatInpSampleVal(
            inpVal, m_bitDepths[ChannelType::LUMA], nnpfc->m_inpFormatIdc, inpTensorBitDepthY);

          if (nnpfc->m_auxInpIdc == 1)
          {
            inputTensor[0][start + 1] = strengthControlScaledVal;
          }
        }
      }
    }
    else if (nnpfc->m_inpOrderIdc == 1)
    {
      int inpChannels = nnpfc->m_auxInpIdc == 0 ? 2 : 3;

      for (int yP = -overlap; yP < m_inpPatchHeight + overlap; yP++)
      {
        for (int xP = -overlap; xP < m_inpPatchWidth + overlap; xP++)
        {
          int yPolvlp = yP + overlap;
          int xPolvlp = xP + overlap;

          int start = (m_inpPatchWidth + overlap * 2) * inpChannels * numInputPics * xPolvlp + inpChannels * numInputPics * yPolvlp;

          int inpCbVal = inpSampleVal(croppedCbPic, cTop + yP, cLeft + xP, nnpfc->m_paddingType, nnpfc->m_cbPadding);
          inputTensor[0][start] = formatInpSampleVal(
            inpCbVal, m_bitDepths[ChannelType::CHROMA], nnpfc->m_inpFormatIdc, inpTensorBitDepthC);

          int inpCrVal = inpSampleVal(croppedCrPic, cTop + yP, cLeft + xP, nnpfc->m_paddingType, nnpfc->m_crPadding);
          inputTensor[0][start + 1] = formatInpSampleVal(
            inpCrVal, m_bitDepths[ChannelType::CHROMA], nnpfc->m_inpFormatIdc, inpTensorBitDepthC);

          if (nnpfc->m_auxInpIdc == 1)
          {
            inputTensor[0][start + 2] = strengthControlScaledVal;
          }
        }
      }
    }
    else if (nnpfc->m_inpOrderIdc == 2)
    {
      int inpChannels = nnpfc->m_auxInpIdc == 0 ? 3 : 4;

      for (int yP = -overlap; yP < m_inpPatchHeight + overlap; yP++)
      {
        for (int xP = -overlap; xP < m_inpPatchWidth + overlap; xP++)
        {
          int yY = cTop + yP;
          int xY = cLeft + xP;
          int yC = yY / m_subHeightC;
          int xC = xY / m_subWidthC;

          int yPolvlp = yP + overlap;
          int xPolvlp = xP + overlap;

          int start = (m_inpPatchWidth + overlap * 2) * inpChannels * numInputPics * xPolvlp + inpChannels * numInputPics * yPolvlp;

          int inpYVal = inpSampleVal(croppedYPic, yY, xY, nnpfc->m_paddingType, nnpfc->m_lumaPadding);
          inputTensor[0][start] = formatInpSampleVal(
            inpYVal, m_bitDepths[ChannelType::LUMA], nnpfc->m_inpFormatIdc, inpTensorBitDepthY);

          int inpCbVal = inpSampleVal(croppedCbPic, yC, xC, nnpfc->m_paddingType, nnpfc->m_cbPadding);
          inputTensor[0][start + 1] = formatInpSampleVal(
            inpCbVal, m_bitDepths[ChannelType::CHROMA], nnpfc->m_inpFormatIdc, inpTensorBitDepthC);

          int inpCrVal = inpSampleVal(croppedCrPic, yC, xC, nnpfc->m_paddingType, nnpfc->m_crPadding);
          inputTensor[0][start + 2] = formatInpSampleVal(
            inpCrVal, m_bitDepths[ChannelType::CHROMA], nnpfc->m_inpFormatIdc, inpTensorBitDepthC);

          if (nnpfc->m_auxInpIdc == 1)
          {
            inputTensor[0][start + 3] = strengthControlScaledVal;
          }
        }
      }
    }
    else if (nnpfc->m_inpOrderIdc == 3)
    {
      int inpChannels = nnpfc->m_auxInpIdc == 0 ? 6 : 10; // 10 instead of 7 due to how the NN was trained

      for (int yP = -overlap; yP < m_inpPatchHeight + overlap; yP++)
      {
        for (int xP = -overlap; xP < m_inpPatchWidth + overlap; xP++)
        {
          int yTL = cTop + yP * 2;
          int xTL = cLeft + xP * 2;
          int yBR = yTL + 1;
          int xBR = xTL + 1;
          int yC  = cTop / 2 + yP;
          int xC  = cLeft / 2 + xP;

          int yPolvlp = yP + overlap;
          int xPolvlp = xP + overlap;

          int start = (m_inpPatchWidth + overlap * 2) * inpChannels * numInputPics * yPolvlp + inpChannels * numInputPics * xPolvlp;

          int inpTLVal = inpSampleVal(croppedYPic, yTL, xTL, nnpfc->m_paddingType, nnpfc->m_lumaPadding);
          inputTensor[0][start + 0] = formatInpSampleVal(
            inpTLVal, m_bitDepths[ChannelType::LUMA], nnpfc->m_inpFormatIdc, inpTensorBitDepthY);

          int inpTRVal = inpSampleVal(croppedYPic, yTL, xBR, nnpfc->m_paddingType, nnpfc->m_lumaPadding);
          inputTensor[0][start + 1] = formatInpSampleVal(
            inpTRVal, m_bitDepths[ChannelType::LUMA], nnpfc->m_inpFormatIdc, inpTensorBitDepthY);

          int inpBLVal = inpSampleVal(croppedYPic, yBR, xTL, nnpfc->m_paddingType, nnpfc->m_lumaPadding);
          inputTensor[0][start + 2] = formatInpSampleVal(
            inpBLVal, m_bitDepths[ChannelType::LUMA], nnpfc->m_inpFormatIdc, inpTensorBitDepthY);

          int inpBRVal = inpSampleVal(croppedYPic, yBR, xBR, nnpfc->m_paddingType, nnpfc->m_lumaPadding);
          inputTensor[0][start + 3] = formatInpSampleVal(
            inpBRVal, m_bitDepths[ChannelType::LUMA], nnpfc->m_inpFormatIdc, inpTensorBitDepthY);

          int inpCbVal = inpSampleVal(croppedCbPic, yC, xC, nnpfc->m_paddingType, nnpfc->m_cbPadding);
          inputTensor[0][start + 4] = formatInpSampleVal(
            inpCbVal, m_bitDepths[ChannelType::CHROMA], nnpfc->m_inpFormatIdc, inpTensorBitDepthC);

          int inpCrVal = inpSampleVal(croppedCrPic, yC, xC, nnpfc->m_paddingType, nnpfc->m_crPadding);
          inputTensor[0][start + 5] = formatInpSampleVal(
            inpCrVal, m_bitDepths[ChannelType::CHROMA], nnpfc->m_inpFormatIdc, inpTensorBitDepthC);

          if (nnpfc->m_auxInpIdc == 1)
          {
            inputTensor[0][start + 6] = strengthControlScaledVal;
            // Additional channels zero-out
            inputTensor[0][start + 7] = TypeSadlNnpf(0);
            inputTensor[0][start + 8] = TypeSadlNnpf(0);
            inputTensor[0][start + 9] = TypeSadlNnpf(0);
          }
        }
      }
    }
  }
}

TypeSadlNnpf SEINeuralNetworkPostFiltering::formatOutSampleVal(TypeSadlNnpf x, int bitDepth, int outFormatIdc, int outTensorBitDepth)
{
  TypeSadlNnpf y = 0;
  if (outFormatIdc == 0)
  {
    y = x * ((1 << bitDepth) - 1);
  }
#if NNPF_FIXED_POINT // Added to avoid build shift error on float values
  else if (outFormatIdc == 1)
  {
    int shift = outTensorBitDepth - bitDepth;
    if (outTensorBitDepth <= bitDepth)
    {
      y = x << (bitDepth - outTensorBitDepth);
    }
    else
    {
      y = (x + (1 << (shift - 1))) >> shift;
    }
  }
#endif

  return y;
}

sadl::Tensor<TypeSadlNnpf> SEINeuralNetworkPostFiltering::postProcessingFilter(const SEINeuralNetworkPostFilterCharacteristics* nnpfc)
{
  if (!m_sadlModel->apply(m_sadlInputs))
  {
    std::cerr << "[ERROR] Inference failed" << std::endl;
    exit(-1);
  }
  m_sadlInputs[0].quantizer = nnpfc->m_inpFormatIdc == 0 ? 1 : nnpfc->m_inpTensorBitDepthLumaMinus8 + 8; // Must be done since SADL initialises everything to zero after running the inference
  sadl::Tensor<TypeSadlNnpf> outputTensor = m_sadlModel->result();
  if (nnpfc->m_outFormatIdc == 1)
  {
    CHECK(outputTensor.quantizer != (nnpfc->m_outTensorBitDepthLumaMinus8 + 8), "Wrong quantiser");
  }
  return outputTensor;
}

void SEINeuralNetworkPostFiltering::storeOutputTensors(const sadl::Tensor<TypeSadlNnpf> &outputTensor, PelUnitBuf &filteredPic, const SEINeuralNetworkPostFilterCharacteristics* nnpfc, int cTop, int cLeft)
{
  PelBuf filteredYPic  = filteredPic.get(COMPONENT_Y);
  PelBuf filteredCbPic = filteredPic.get(COMPONENT_Cb);
  PelBuf filteredCrPic = filteredPic.get(COMPONENT_Cr);

  int outTensorLumaBitdepth   = nnpfc->m_outTensorBitDepthLumaMinus8 + 8;
  int outTensorChromaBitdepth = nnpfc->m_outTensorBitDepthChromaMinus8 + 8;

  for (int i = 0; i < nnpfc->m_numInpPicsInOutputTensor; i++)
  {
    if (nnpfc->m_outOrderIdc == 0)
    {
      for (int yP = 0; yP < m_outPatchHeight; yP++)
      {
        for (int xP = 0; xP < m_outPatchWidth; xP++)
        {
          int yY = cTop * m_outPatchHeight / m_inpPatchHeight + yP;
          int xY = cLeft * m_outPatchWidth / m_inpPatchWidth + xP;

          if (yY < m_nnpfcOutputPicHeight && xY < m_nnpfcOutputPicWidth)
          {
            TypeSadlNnpf outVal = outputTensor[m_inpPatchWidth * yP + xP];
            filteredYPic.at(xY, yY) = ClipPel(
              formatOutSampleVal(outVal, m_bitDepths[ChannelType::LUMA], nnpfc->m_outFormatIdc, outTensorLumaBitdepth), m_clpRngs.comp[COMPONENT_Y]);
          }
        }
      }
    }
    else if (nnpfc->m_outOrderIdc == 1)
    {
      int outChannels = 2;
      for (int yP = 0; yP < m_outputPatchCHeight; yP++)
      {
        for (int xP = 0; xP < m_outputPatchCWidth; xP++)
        {
          int xSrc = cLeft * m_horCScaling + xP;
          int ySrc = cTop * m_verCScaling + yP;

          if (ySrc < m_nnpfcOutputPicHeight / m_outSubHeightC && xSrc < m_nnpfcOutputPicWidth / m_outSubWidthC)
          {
            int start = (m_inpPatchWidth + nnpfc->m_overlap * 2) * outChannels * ySrc + outChannels * xSrc;

            TypeSadlNnpf outCbVal            = outputTensor[start];
            filteredCbPic.at(ySrc, xSrc) = ClipPel(
              formatOutSampleVal(outCbVal, m_bitDepths[ChannelType::CHROMA], nnpfc->m_outFormatIdc, outTensorLumaBitdepth), m_clpRngs.comp[COMPONENT_Cb]);

            TypeSadlNnpf outCrVal            = outputTensor[start + 1];
            filteredCrPic.at(ySrc, xSrc) = ClipPel(
              formatOutSampleVal(outCrVal, m_bitDepths[ChannelType::CHROMA], nnpfc->m_outFormatIdc, outTensorLumaBitdepth), m_clpRngs.comp[COMPONENT_Cr]);
          }
        }
      }
    }
    else if (nnpfc->m_outOrderIdc == 2)
    {
      int outChannels = 3;
      for (int yP = 0; yP < m_outPatchHeight; yP++)
      {
        for (int xP = 0; xP < m_outPatchWidth; xP++)
        {
          int yY = cTop * m_outPatchHeight / m_inpPatchHeight + yP;
          int xY = cLeft * m_outPatchWidth / m_inpPatchWidth + xP;
          int yC = yY / m_outSubHeightC;
          int xC = xY / m_outSubWidthC;

          int yPc = (yP / m_outSubHeightC) * m_outSubHeightC;
          int xPc = (xP / m_outSubWidthC) * m_outSubWidthC;

          if (yY < m_nnpfcOutputPicHeight  && xY < m_nnpfcOutputPicWidth)
          {
            int start = (m_inpPatchWidth + nnpfc->m_overlap * 2) * outChannels * yPc + outChannels * xPc;

            TypeSadlNnpf outYVal = outputTensor[start];
            filteredCbPic.at(yY, xY) = ClipPel(
              formatOutSampleVal(outYVal, m_bitDepths[ChannelType::LUMA], nnpfc->m_outFormatIdc, outTensorLumaBitdepth), m_clpRngs.comp[COMPONENT_Y]);

            TypeSadlNnpf outCbVal        = outputTensor[start + 1];
            filteredCbPic.at(xC, yC) = ClipPel(
              formatOutSampleVal(outCbVal, m_bitDepths[ChannelType::CHROMA], nnpfc->m_outFormatIdc, outTensorLumaBitdepth), m_clpRngs.comp[COMPONENT_Cb]);

            TypeSadlNnpf outCrVal        = outputTensor[start + 2];
            filteredCrPic.at(xC, yC) = ClipPel(
              formatOutSampleVal(outCrVal, m_bitDepths[ChannelType::CHROMA], nnpfc->m_outFormatIdc, outTensorLumaBitdepth), m_clpRngs.comp[COMPONENT_Cr]);
          }
        }
      }
    }
    else if (nnpfc->m_outOrderIdc == 3)
    {
      int outChannels = 6;

      for (int yP = 0; yP < m_outPatchHeight; yP++)
      {
        for (int xP = 0; xP < m_outPatchWidth; xP++)
        {
          int ySrc = cTop / 2 * m_outPatchHeight / m_inpPatchHeight + yP;
          int xSrc = cLeft / 2 * m_outPatchWidth / m_inpPatchWidth + xP;

          if (ySrc < m_nnpfcOutputPicHeight / 2 && xSrc < m_nnpfcOutputPicWidth / 2)
          {
            int start = m_inpPatchWidth * outChannels * yP + outChannels * xP;

            TypeSadlNnpf outTLVal = outputTensor[start];
            filteredYPic.at(xSrc * 2, ySrc * 2) = ClipPel(
              formatOutSampleVal(outTLVal, m_bitDepths[ChannelType::LUMA], nnpfc->m_outFormatIdc, outTensorLumaBitdepth), m_clpRngs.comp[COMPONENT_Y]);

            TypeSadlNnpf outTRVal = outputTensor[start + 1];
            filteredYPic.at(xSrc * 2 + 1, ySrc * 2) = ClipPel(
              formatOutSampleVal(outTRVal, m_bitDepths[ChannelType::LUMA], nnpfc->m_outFormatIdc, outTensorLumaBitdepth), m_clpRngs.comp[COMPONENT_Y]);

            TypeSadlNnpf outBLVal = outputTensor[start + 2];
            filteredYPic.at(xSrc * 2, ySrc * 2 + 1) = ClipPel(
              formatOutSampleVal(outBLVal, m_bitDepths[ChannelType::LUMA], nnpfc->m_outFormatIdc, outTensorLumaBitdepth), m_clpRngs.comp[COMPONENT_Y]);

            TypeSadlNnpf outBRVal = outputTensor[start + 3];
            filteredYPic.at(xSrc * 2 + 1, ySrc * 2 + 1) = ClipPel(
              formatOutSampleVal(outBRVal, m_bitDepths[ChannelType::LUMA], nnpfc->m_outFormatIdc, outTensorLumaBitdepth), m_clpRngs.comp[COMPONENT_Y]);

            TypeSadlNnpf outCbVal = outputTensor[start + 4];
            filteredCbPic.at(xSrc, ySrc) = ClipPel(
              formatOutSampleVal(outCbVal, m_bitDepths[ChannelType::CHROMA], nnpfc->m_outFormatIdc, outTensorChromaBitdepth), m_clpRngs.comp[COMPONENT_Cb]);

            TypeSadlNnpf outCrVal = outputTensor[start + 5];
            filteredCrPic.at(xSrc, ySrc) = ClipPel(
              formatOutSampleVal(outCrVal, m_bitDepths[ChannelType::CHROMA], nnpfc->m_outFormatIdc, outTensorChromaBitdepth), m_clpRngs.comp[COMPONENT_Cr]);
          }
        }
      }
    }
  }
}
#endif