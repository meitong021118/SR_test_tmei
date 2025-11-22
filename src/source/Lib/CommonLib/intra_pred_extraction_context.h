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

#ifndef INTRA_PRED_EXTRACTION_CONTEXT_H
#define INTRA_PRED_EXTRACTION_CONTEXT_H

#include "intra_pred_downsampling_interpolation.h"

#if JVET_AB0149_INTRA_PRED
int get_nb_lines(const SizeNn& pair_height_width, SizeNn& pair_nb_lines);

template<typename T>
int collect_indices_non_zeros(const T* const ptr_array, const unsigned int& size_array, std::vector<uint32_t>& vector_indices)
{
    if (ptr_array == nullptr)
    {
        std::cerr << "`ptr_array` is equal to `nullptr`." << std::endl;
        return -1;
    }
    if (!vector_indices.empty())
    {
        std::cerr << "`vector_indices` is not empty." << std::endl;
        return -1;
    }
    for (uint32_t i = 0; i < size_array; i++)
    {
        if (ptr_array[i] != 0)
        {
            vector_indices.push_back(i);
        }
    }
    return 0;
}

template<typename T>
int collect_argminmax_per_row(const T* const ptr_array_2d, const int& height_array, const int& width_array, std::vector<uint32_t>& vector_argminmaxs, const bool& is_minimum_used)
{
    if (ptr_array_2d == nullptr)
    {
      std::cerr << "`ptr_array_2d` is equal to `nullptr`." << std::endl;
      return -1;
    }
    if (!vector_argminmaxs.empty())
    {
        std::cerr << "`vector_argminmaxs` is not empty." << std::endl;
        return -1;
    }
    int i = 0;
    int j = 0;
    uint32_t position = 0;
    bool is_updated = false;
    const T* ptr_temp = nullptr;
    for (i = 0; i < height_array; i++)
    {
        position = 0;
        ptr_temp = ptr_array_2d + i*width_array;
        T minmax = *ptr_temp;
        for (j = 1; j < width_array; j++)
        {
            ptr_temp++;
            is_updated = is_minimum_used ? *ptr_temp < minmax : *ptr_temp > minmax;
            if (is_updated)
            {
                position = j;
                minmax = *ptr_temp;
            }
        }
        vector_argminmaxs.push_back(position);
    }
    return 0;
}

void compute_steps_0(const bool& isTransposed, const bool& isFlatteningTransposedScanning, const int& nbLinesAboveTr, const int& nbLinesLeftTr, const int& contextWidth, int& stepFast, int& stepOrth);

void compute_steps_2(const bool& isTransposed, const bool& isFlatteningTransposedScanning, const int& nbLinesAboveTr, const int& contextWidth, int& stepFast, int& stepOrth);

void compute_steps_1(const bool& isTransposed, const bool& isFlatteningTransposedScanning, const int& nbLinesAboveTr, const int& nbLinesLeftTr, const int& contextWidth, int& stepFast, int& stepOrth);

int fill_pre_before_last(const bool* const pbNeighborFlags, bool* const pbNeighborFlagsMerged, const int& iAboveUnits, const int& iLeftUnits, const int& stepMerge);

int translate_into_new(const bool* const pbNeighborFlags, bool* const pbNeighborFlagsMerged, const int& factorDownsamplingVertical, const int& factorDownsamplingHorizontal, int& unitWidth, int& unitHeight, int& iAboveUnits, int& iLeftUnits, bool& isMerged);

template <typename T, typename DSMALL>
int extract_c0_def(const T* const piRoiOrigin, DSMALL* const piPortion, const bool* const pbNeighborFlags, const int& unitWidth, const int& iAboveUnits, const int& nbLinesAbove, const int& factorDownsamplingVertical, const int& factorDownsamplingHorizontal, const int& stepFast, const int& stepOrth, const int& iPicStride, const int& limitUnmasking, int& sumContext, int& counterInSumContext)
{
    if (piRoiOrigin == nullptr)
    {
        std::cerr << "`piRoiOrigin` is equal to `nullptr`." << std::endl;
        return -1;
    }
    if (piPortion == nullptr)
    {
        std::cerr << "`piPortion` is equal to `nullptr`." << std::endl;
        return -1;
    }
    if (pbNeighborFlags == nullptr)
    {
        std::cerr << "`pbNeighborFlags` is equal to `nullptr`." << std::endl;
        return -1;
    }
    if (factorDownsamplingVertical < 1)
    {
        std::cerr << "`factorDownsamplingVertical` is not larger than 1." << std::endl;
        return -1;
    }
    if (factorDownsamplingHorizontal < 1)
    {
        std::cerr << "`factorDownsamplingHorizontal` is not larger than 1." << std::endl;
        return -1;
    }
    if (unitWidth % factorDownsamplingHorizontal != 0)
    {
        std::cerr << "`unitWidth` is not divisible by `factorDownsamplingHorizontal`." << std::endl;
        return -1;
    }
    if (nbLinesAbove % factorDownsamplingVertical != 0)
    {
        std::cerr << "`nbLinesAbove` is not divisible by `factorDownsamplingVertical`." << std::endl;
        return -1;
    }
    if (limitUnmasking != -1)
    {
        if (limitUnmasking % unitWidth != 0)
        {
            std::cerr << "`limitUnmasking` is not equal to -1 and `limitUnmasking` is not divisible by `unitWidth`." << std::endl;
            return -1;
        }
    }
    const int unitWidthDownsampled = unitWidth/factorDownsamplingHorizontal;
    const int nbLinesAboveDownsampled = nbLinesAbove/factorDownsamplingVertical;
    int i = 0;
    int j = 0;
    int k = 0;
    const T* piRoiOriginTemp = nullptr;
    DSMALL* piPortionTemp = nullptr;
    T valueDownsampling = 0;
    const bool* pbNeighborFlagsTemp = pbNeighborFlags;
    if (!(*pbNeighborFlagsTemp))
    {
        std::cerr << "*`pbNeighborFlagsTemp` is false." << std::endl;
        return -1;
    }
    pbNeighborFlagsTemp++;
    bool isFirstUnavailableUnitFound = false;
    int error_code = 0;
    for (i = 0; i < iAboveUnits; i++)
    {
        const bool isNotInLimitUnmasking = limitUnmasking == -1 ? true : i*unitWidth < limitUnmasking;
        if (*pbNeighborFlagsTemp && isNotInLimitUnmasking)
        {
            if (isFirstUnavailableUnitFound)
            {
                std::cerr << "`isFirstUnavailableUnitFound` is true." << std::endl;
                return -1;
            }
            piRoiOriginTemp = piRoiOrigin - nbLinesAbove*iPicStride + i*unitWidth;
            for (j = 0; j < nbLinesAboveDownsampled; j++)
            {
                piPortionTemp = piPortion + i*unitWidthDownsampled*stepFast + j*stepOrth;
                for (k = 0; k < unitWidthDownsampled; k++)
                {
                    error_code = redPrimary(piRoiOriginTemp + k*factorDownsamplingHorizontal, factorDownsamplingVertical, factorDownsamplingHorizontal, iPicStride, valueDownsampling);
                    if (error_code < 0)
                    {
                        return -1;
                    }
                    *piPortionTemp = static_cast<DSMALL>(valueDownsampling);
                    sumContext += valueDownsampling;
                    counterInSumContext += 1;
                    piPortionTemp += stepFast;
                }
                piRoiOriginTemp += iPicStride*factorDownsamplingVertical;
            }
        }
        else
        {
            if (!isFirstUnavailableUnitFound)
            {
                isFirstUnavailableUnitFound = true;
            }
        }
        pbNeighborFlagsTemp++;
    }
    return 0;
}

template <typename T, typename DSMALL>
int extract_c2_def(const T* const piRoiOrigin, DSMALL* const piPortion, const int& nbLinesAbove, const int& nbLinesLeft, const int& factorDownsamplingVertical, const int& factorDownsamplingHorizontal, const int& stepFast, const int& stepOrth, const int& iPicStride, int& sumContext, int& counterInSumContext)
{
    if (piRoiOrigin == nullptr)
    {
        std::cerr << "`piRoiOrigin` is equal to `nullptr`." << std::endl;
        return -1;
    }
    if (piPortion == nullptr)
    {
        std::cerr << "`piPortion` is equal to `nullptr`." << std::endl;
        return -1;
    }
    if (factorDownsamplingVertical < 1)
    {
        std::cerr << "`factorDownsamplingVertical` is not larger than 1." << std::endl;
        return -1;
    }
    if (factorDownsamplingHorizontal < 1)
    {
        std::cerr << "`factorDownsamplingHorizontal` is not larger than 1." << std::endl;
        return -1;
    }
    if (nbLinesAbove % factorDownsamplingVertical != 0)
    {
        std::cerr << "`nbLinesAbove` is not divisible by `factorDownsamplingVertical`." << std::endl;
        return -1;
    }
    if (nbLinesLeft % factorDownsamplingHorizontal != 0)
    {
        std::cerr << "`nbLinesLeft` is not divisible by `factorDownsamplingHorizontal`." << std::endl;
        return -1;
    }
    const int nbLinesAboveDownsampled = nbLinesAbove/factorDownsamplingVertical;
    const int nbLinesLeftDownsampled = nbLinesLeft/factorDownsamplingHorizontal;
    int i = 0;
    int j = 0;
    T valueDownsampling = 0;
    const T* piRoiOriginTemp = piRoiOrigin - nbLinesAbove*iPicStride - nbLinesLeft;
    DSMALL* piPortionTemp = nullptr;
    int error_code = 0;
    for (i = 0; i < nbLinesAboveDownsampled; i++)
    {
        piPortionTemp = piPortion + i*stepOrth;
        for (j = 0; j < nbLinesLeftDownsampled; j++)
        {
            error_code = redPrimary(piRoiOriginTemp + j*factorDownsamplingHorizontal, factorDownsamplingVertical, factorDownsamplingHorizontal, iPicStride, valueDownsampling);
            if (error_code < 0)
            {
                return -1;
            }
            *piPortionTemp = static_cast<DSMALL>(valueDownsampling);
            sumContext += valueDownsampling;
            counterInSumContext += 1;
            piPortionTemp += stepFast;
        }
        piRoiOriginTemp += iPicStride*factorDownsamplingVertical;
    }
    return 0;
}

template <typename T, typename DSMALL>
int extract_c1_def(const T* const piRoiOrigin, DSMALL* const piPortion, const bool* const pbNeighborFlags, const int& unitHeight, const int& iLeftUnits, const int& nbLinesLeft, const int& factorDownsamplingVertical, const int& factorDownsamplingHorizontal, const int& stepFast, const int& stepOrth, const int& iPicStride, const int& limitUnmasking, int& sumContext, int& counterInSumContext)
{
    if (piRoiOrigin == nullptr)
    {
        std::cerr << "`piRoiOrigin` is equal to `nullptr`." << std::endl;
        return -1;
    }
    if (piPortion == nullptr)
    {
        std::cerr << "`piPortion` is equal to `nullptr`." << std::endl;
        return -1;
    }
    if (pbNeighborFlags == nullptr)
    {
        std::cerr << "`pbNeighborFlags` is equal to `nullptr`." << std::endl;
        return -1;
    }
    if (factorDownsamplingVertical < 1)
    {
        std::cerr << "`factorDownsamplingVertical` is not larger than 1." << std::endl;
        return -1;
    }
    if (factorDownsamplingHorizontal < 1)
    {
        std::cerr << "`factorDownsamplingHorizontal` is not larger than 1." << std::endl;
        return -1;
    }
    if (unitHeight % factorDownsamplingVertical != 0)
    {
        std::cerr << "`unitHeight` is not divisible by `factorDownsamplingVertical`." << std::endl;
        return -1;
    }
    if (nbLinesLeft % factorDownsamplingHorizontal != 0)
    {
        std::cerr << "`nbLinesLeft` is not divisible by `factorDownsamplingHorizontal`." << std::endl;
        return -1;
    }
    if (limitUnmasking != -1)
    {
        if (limitUnmasking % unitHeight != 0)
        {
            std::cerr << "`limitUnmasking` is not equal to -1 and `limitUnmasking` is not divisible by `unitHeight`." << std::endl;
            return -1;
        }
    }
    const int unitHeightDownsampled = unitHeight/factorDownsamplingVertical;
    const int nbLinesLeftDownsampled = nbLinesLeft/factorDownsamplingHorizontal;
    int i = 0;
    int j = 0;
    int k = 0;
    const T* piRoiOriginTemp = piRoiOrigin - nbLinesLeft;
    DSMALL* piPortionTemp = nullptr;
    T valueDownsampling = 0;
    const bool* pbNeighborFlagsTemp = pbNeighborFlags;
    if (!(*pbNeighborFlagsTemp))
    {
        std::cerr << "*`pbNeighborFlagsTemp` is false." << std::endl;
        return -1;
    }
    pbNeighborFlagsTemp--;
    bool isFirstUnavailableUnitFound = false;
    int error_code = 0;
    for (i = 0; i < iLeftUnits; i++)
    {
        const bool isNotInLimitUnmasking = limitUnmasking == -1 ? true : i*unitHeight < limitUnmasking;
        if (*pbNeighborFlagsTemp && isNotInLimitUnmasking)
        {
            if (isFirstUnavailableUnitFound)
            {
                std::cerr << "`isFirstUnavailableUnitFound` is true." << std::endl;
                return -1;
            }
            for (j = 0; j < unitHeightDownsampled; j++)
            {
                piPortionTemp = piPortion + (i*unitHeightDownsampled + j)*stepOrth;
                for (k = 0; k < nbLinesLeftDownsampled; k++)
                {
                    error_code = redPrimary(piRoiOriginTemp + k*factorDownsamplingHorizontal, factorDownsamplingVertical, factorDownsamplingHorizontal, iPicStride, valueDownsampling);
                    if (error_code < 0)
                    {
                        return -1;
                    }
                    *piPortionTemp = static_cast<DSMALL>(valueDownsampling);
                    sumContext += valueDownsampling;
                    counterInSumContext += 1;
                    piPortionTemp += stepFast;
                }
                piRoiOriginTemp += iPicStride*factorDownsamplingVertical;
            }
        }
        else
        {
            if (!isFirstUnavailableUnitFound)
            {
                isFirstUnavailableUnitFound = true;
            }
        }
        pbNeighborFlagsTemp--;
    }
    return 0;
}

template<typename DSMALL>
int initialize_call(DSMALL* const piPortionAbove, DSMALL* const piPortionLeft, const int& sizePortionAbove, const int& sizePortionLeft, const DSMALL& maskValue)
{
    if (piPortionAbove == nullptr)
    {
        std::cerr << "`piPortionAbove` is equal to `nullptr`." << std::endl;
        return -1;
    }
    if (piPortionLeft == nullptr)
    {
        std::cerr << "`piPortionLeft` is equal to `nullptr`." << std::endl;
        return -1;
    }
    int i = 0;
    for (i = 0; i < sizePortionAbove; i++)
    {
        piPortionAbove[i] = maskValue;
    }
    for (i = 0; i < sizePortionLeft; i++)
    {
        piPortionLeft[i] = maskValue;
    }
    return 0;
}

template <typename T, typename DSMALL>
int extract_call_def(const T* const piRoiOrigin,
#if JVET_AI0130_COMB_NN_INTRA
                     const T* const piSrcCb,
#endif
                     DSMALL* const piPortionAbove, DSMALL* const piPortionLeft, const bool* const pbNeighborFlags, const int& unitWidth, const int& unitHeight, const int& iAboveUnits, const int& iLeftUnits, const int& nbLinesAbove, const int& nbLinesLeft, const int& factorDownsamplingVertical, const int& factorDownsamplingHorizontal, const int& iPicStride,
#if JVET_AI0130_COMB_NN_INTRA
                     const int& strideSrcCb,
#endif
                     const int& limitUnmaskingWidth, const int& limitUnmaskingHeight, const DSMALL& maskValue, const bool& isTransposed, const bool& isFlatteningTransposedScanning,
#if JVET_AI0130_COMB_NN_INTRA
                     const bool& isPortionAboveSrcCb, const bool& isPortionLeftSrcCb,
#endif
                     T& meanContext)
{
#if JVET_AI0130_COMB_NN_INTRA
    if (!isPortionAboveSrcCb && !isPortionLeftSrcCb)
    {
        if (piSrcCb != nullptr)
        {
            std::cerr << "`isPortionAboveSrcCb` is false and `isPortionLeftSrcCb` is false and `piSrcCb` is not equal to `nullptr`." << std::endl;
            return -1;
        }
        if (strideSrcCb != -1)
        {
            std::cerr << "`isPortionAboveSrcCb` is false and `isPortionLeftSrcCb` is false and `strideSrcCb` is not equal to -1." << std::endl;
            return -1;
        }
    }
#endif
    const int nbLinesAboveDownsampled = nbLinesAbove/factorDownsamplingVertical;
    const int nbLinesLeftDownsampled = nbLinesLeft/factorDownsamplingHorizontal;
    const int sizeCtxHeightDownsampled = (iLeftUnits*unitHeight)/factorDownsamplingVertical;
    const int sizeCtxWidthDownsampled = (iAboveUnits*unitWidth)/factorDownsamplingHorizontal;
    const int nbLinesAboveTr = isTransposed ? nbLinesLeftDownsampled : nbLinesAboveDownsampled;
    const int nbLinesLeftTr = isTransposed ? nbLinesAboveDownsampled : nbLinesLeftDownsampled;
    const int sizeCtxHeightTr = isTransposed ? sizeCtxWidthDownsampled : sizeCtxHeightDownsampled;
    const int sizeCtxWidthTr = isTransposed ? sizeCtxHeightDownsampled : sizeCtxWidthDownsampled;
    const int contextWidth = nbLinesLeftTr + sizeCtxWidthTr;
    int error_code = initialize_call(piPortionAbove, piPortionLeft, nbLinesAboveTr*contextWidth, sizeCtxHeightTr*nbLinesLeftTr, maskValue);
    if (error_code < 0)
    {
        return -1;
    }
    int sumContext = 0;
    int counterInSumContext = 0;
    int stepFast = 0;
    int stepOrth = 0;
    compute_steps_2(isTransposed, isFlatteningTransposedScanning, nbLinesAboveTr, contextWidth, stepFast, stepOrth);
    error_code = extract_c2_def(piRoiOrigin, piPortionAbove, nbLinesAbove, nbLinesLeft, factorDownsamplingVertical, factorDownsamplingHorizontal, stepFast, stepOrth, iPicStride, sumContext, counterInSumContext);
    if (error_code < 0)
    {
        return -1;
    }
    DSMALL* piPortion = isTransposed ? piPortionLeft : (isFlatteningTransposedScanning ? piPortionAbove + nbLinesAboveTr*nbLinesLeftTr : piPortionAbove + nbLinesLeftTr);
    compute_steps_0(isTransposed, isFlatteningTransposedScanning, nbLinesAboveTr, nbLinesLeftTr, contextWidth, stepFast, stepOrth);
    error_code = extract_c0_def(
#if JVET_AI0130_COMB_NN_INTRA
                                isPortionAboveSrcCb ? piSrcCb : piRoiOrigin,
#else
                                piRoiOrigin,
#endif
                                piPortion, pbNeighborFlags, unitWidth, iAboveUnits, nbLinesAbove, factorDownsamplingVertical, factorDownsamplingHorizontal, stepFast, stepOrth,
#if JVET_AI0130_COMB_NN_INTRA
                                isPortionAboveSrcCb ? strideSrcCb : iPicStride,
#else
                                iPicStride,
#endif
                                limitUnmaskingWidth, sumContext, counterInSumContext);
    if (error_code < 0)
    {
        return -1;
    }
    piPortion = isTransposed ? (isFlatteningTransposedScanning ? piPortionAbove + nbLinesAboveTr*nbLinesLeftTr : piPortionAbove + nbLinesLeftTr) : piPortionLeft;
    compute_steps_1(isTransposed, isFlatteningTransposedScanning, nbLinesAboveTr, nbLinesLeftTr, contextWidth, stepFast, stepOrth);
    error_code = extract_c1_def(
#if JVET_AI0130_COMB_NN_INTRA
                                isPortionLeftSrcCb ? piSrcCb : piRoiOrigin,
#else
                                piRoiOrigin,
#endif
                                piPortion, pbNeighborFlags, unitHeight, iLeftUnits, nbLinesLeft, factorDownsamplingVertical, factorDownsamplingHorizontal, stepFast, stepOrth,
#if JVET_AI0130_COMB_NN_INTRA
                                isPortionLeftSrcCb ? strideSrcCb : iPicStride,
#else
                                iPicStride,
#endif
                                limitUnmaskingHeight, sumContext, counterInSumContext);
    if (error_code < 0)
    {
        return -1;
    }
    meanContext = static_cast<T>(divide_integers_closest(sumContext, counterInSumContext));
    return 0;
}

template<typename DSMALL>
int pre_cin_0(DSMALL* const piPortion, const bool* const pbNeighborFlags, const int& unitWidthDownsampled, const int& iAboveUnits, const int& nbLinesAboveDownsampled, const int& stepFast, const int& stepOrth, const int& limitUnmaskingDownsampled, const DSMALL& scaleQuantizer, const DSMALL& meanContext)
{
    if (piPortion == nullptr)
    {
        std::cerr << "`piPortion` is equal to `nullptr`." << std::endl;
        return -1;
    }
    if (pbNeighborFlags == nullptr)
    {
        std::cerr << "`pbNeighborFlags` is equal to `nullptr`." << std::endl;
        return -1;
    }
    int i = 0;
    int j = 0;
    int k = 0;
    DSMALL* piPortionTemp = nullptr;
    const bool* pbNeighborFlagsTemp = pbNeighborFlags;
    if (!(*pbNeighborFlagsTemp))
    {
        std::cerr << "*`pbNeighborFlagsTemp` is false." << std::endl;
        return -1;
    }
    pbNeighborFlagsTemp++;
    bool isFirstUnavailableUnitFound = false;
    for (i = 0; i < iAboveUnits; i++)
    {
        const bool isNotInLimitUnmasking = limitUnmaskingDownsampled == -1 ? true : i*unitWidthDownsampled < limitUnmaskingDownsampled;
        if (*pbNeighborFlagsTemp && isNotInLimitUnmasking)
        {
            if (isFirstUnavailableUnitFound)
            {
                std::cerr << "`isFirstUnavailableUnitFound` is true." << std::endl;
                return -1;
            }
            for (j = 0; j < nbLinesAboveDownsampled; j++)
            {
                piPortionTemp = piPortion + i*unitWidthDownsampled*stepFast + j*stepOrth;
                for (k = 0; k < unitWidthDownsampled; k++)
                {
                    *piPortionTemp = (*piPortionTemp - meanContext)*scaleQuantizer;
                    piPortionTemp += stepFast;
                }
            }
        }
        else
        {
            if (!isFirstUnavailableUnitFound)
            {
                isFirstUnavailableUnitFound = true;
            }
        }
        pbNeighborFlagsTemp++;
    }
    return 0;
}

template<typename DSMALL>
int pre_cin_2(DSMALL* const piPortion, const int& nbLinesAboveDownsampled, const int& nbLinesLeftDownsampled, const int& stepFast, const int& stepOrth, const DSMALL& scaleQuantizer, const DSMALL& meanContext)
{
    if (piPortion == nullptr)
    {
        std::cerr << "`piPortion` is equal to `nullptr`." << std::endl;
        return -1;
    }
    int i = 0;
    int j = 0;
    DSMALL* piPortionTemp = nullptr;
    for (i = 0; i < nbLinesAboveDownsampled; i++)
    {
        piPortionTemp = piPortion + i*stepOrth;
        for (j = 0; j < nbLinesLeftDownsampled; j++)
        {
            *piPortionTemp = (*piPortionTemp - meanContext)*scaleQuantizer;
            piPortionTemp += stepFast;
        }
    }
    return 0;
}

template<typename DSMALL>
int pre_cin_1(DSMALL* const piPortion, const bool* const pbNeighborFlags, const int& unitHeightDownsampled, const int& iLeftUnits, const int& nbLinesLeftDownsampled, const int& stepFast, const int& stepOrth, const int& limitUnmaskingDownsampled, const DSMALL& scaleQuantizer, const DSMALL& meanContext)
{
    if (piPortion == nullptr)
    {
        std::cerr << "`piPortion` is equal to `nullptr`." << std::endl;
        return -1;
    }
    if (pbNeighborFlags == nullptr)
    {
        std::cerr << "`pbNeighborFlags` is equal to `nullptr`." << std::endl;
        return -1;
    }
    int i = 0;
    int j = 0;
    int k = 0;
    DSMALL* piPortionTemp = nullptr;
    const bool* pbNeighborFlagsTemp = pbNeighborFlags;
    if (!(*pbNeighborFlagsTemp))
    {
        std::cerr << "*`pbNeighborFlagsTemp` is false." << std::endl;
        return -1;
    }
    pbNeighborFlagsTemp--;
    bool isFirstUnavailableUnitFound = false;
    for (i = 0; i < iLeftUnits; i++)
    {
        const bool isNotInLimitUnmasking = limitUnmaskingDownsampled == -1 ? true : i*unitHeightDownsampled < limitUnmaskingDownsampled;
        if (*pbNeighborFlagsTemp && isNotInLimitUnmasking)
        {
            if (isFirstUnavailableUnitFound)
            {
                std::cerr << "`isFirstUnavailableUnitFound` is true." << std::endl;
                return -1;
            }
            for (j = 0; j < unitHeightDownsampled; j++)
            {
                piPortionTemp = piPortion + (i*unitHeightDownsampled + j)*stepOrth;
                for (k = 0; k < nbLinesLeftDownsampled; k++)
                {
                    *piPortionTemp = (*piPortionTemp - meanContext)*scaleQuantizer;
                    piPortionTemp += stepFast;
                }
            }
        }
        else
        {
            if (!isFirstUnavailableUnitFound)
            {
                isFirstUnavailableUnitFound = true;
            }
        }
        pbNeighborFlagsTemp--;
    }
    return 0;
}

template<typename DSMALL>
int pre_cin_all_def(DSMALL* const piPortionAbove, DSMALL* const piPortionLeft, const bool* const pbNeighborFlags, const int& unitWidthDownsampled, const int& unitHeightDownsampled, const int& iAboveUnits, const int& iLeftUnits, const int& nbLinesAboveDownsampled, const int& nbLinesLeftDownsampled, const int& limitUnmaskingWidthDownsampled, const int& limitUnmaskingHeightDownsampled, const DSMALL& scaleQuantizer, const bool& isTransposed, const bool& isFlatteningTransposedScanning, const DSMALL& meanContext)
{
    const int nbLinesAboveTr = isTransposed ? nbLinesLeftDownsampled : nbLinesAboveDownsampled;
    const int nbLinesLeftTr = isTransposed ? nbLinesAboveDownsampled : nbLinesLeftDownsampled;
    const int sizeCtxWidthTr = isTransposed ? iLeftUnits*unitHeightDownsampled : iAboveUnits*unitWidthDownsampled;
    const int contextWidth = nbLinesLeftTr + sizeCtxWidthTr;
    int stepFast = 0;
    int stepOrth = 0;
    compute_steps_2(isTransposed, isFlatteningTransposedScanning, nbLinesAboveTr, contextWidth, stepFast, stepOrth);
    int error_code = pre_cin_2(piPortionAbove, nbLinesAboveDownsampled, nbLinesLeftDownsampled, stepFast, stepOrth, scaleQuantizer, meanContext);
    if (error_code < 0)
    {
        return -1;
    }
    DSMALL* piPortion = isTransposed ? piPortionLeft : (isFlatteningTransposedScanning ? piPortionAbove + nbLinesAboveTr*nbLinesLeftTr : piPortionAbove + nbLinesLeftTr);
    compute_steps_0(isTransposed, isFlatteningTransposedScanning, nbLinesAboveTr, nbLinesLeftTr, contextWidth, stepFast, stepOrth);
    error_code = pre_cin_0(piPortion, pbNeighborFlags, unitWidthDownsampled, iAboveUnits, nbLinesAboveDownsampled, stepFast, stepOrth, limitUnmaskingWidthDownsampled, scaleQuantizer, meanContext);
    if (error_code < 0)
    {
        return -1;
    }
    piPortion = isTransposed ? (isFlatteningTransposedScanning ? piPortionAbove + nbLinesAboveTr*nbLinesLeftTr : piPortionAbove + nbLinesLeftTr) : piPortionLeft;
    compute_steps_1(isTransposed, isFlatteningTransposedScanning, nbLinesAboveTr, nbLinesLeftTr, contextWidth, stepFast, stepOrth);
    error_code = pre_cin_1(piPortion, pbNeighborFlags, unitHeightDownsampled, iLeftUnits, nbLinesLeftDownsampled, stepFast, stepOrth, limitUnmaskingHeightDownsampled, scaleQuantizer, meanContext);
    if (error_code < 0)
    {
        return -1;
    }
    return 0;
}

template <typename T, typename DSMALL>
int extract_pre_cin(const T* const piRoiOrigin,
#if JVET_AI0130_COMB_NN_INTRA
                    const T* const piSrcCb,
#endif
                    DSMALL* const piPortionAbove, DSMALL* const piPortionLeft, const bool* const pbNeighborFlags, const int& unitWidth, const int& unitHeight, const int& iAboveUnits, const int& iLeftUnits, const int& nbLinesAbove, const int& nbLinesLeft, const int& factorDownsamplingVertical, const int& factorDownsamplingHorizontal, const int& iPicStride,
#if JVET_AI0130_COMB_NN_INTRA
                    const int& strideSrcCb,
#endif
                    const int& limitUnmaskingWidth, const int& limitUnmaskingHeight, const DSMALL& scaleQuantizer, const DSMALL& maskValue, const bool& isTransposed, const bool& isFlatteningTransposedScanning,
#if JVET_AI0130_COMB_NN_INTRA
                    const bool& isPortionAboveSrcCb, const bool& isPortionLeftSrcCb,
#endif
                    T& meanContext)
{
    int error_code = extract_call_def(piRoiOrigin,
#if JVET_AI0130_COMB_NN_INTRA
                                      piSrcCb,
#endif
                                      piPortionAbove, piPortionLeft, pbNeighborFlags, unitWidth, unitHeight, iAboveUnits, iLeftUnits, nbLinesAbove, nbLinesLeft, factorDownsamplingVertical, factorDownsamplingHorizontal, iPicStride,
#if JVET_AI0130_COMB_NN_INTRA
                                      strideSrcCb,
#endif
                                      limitUnmaskingWidth, limitUnmaskingHeight, maskValue, isTransposed, isFlatteningTransposedScanning,
#if JVET_AI0130_COMB_NN_INTRA
                                      isPortionAboveSrcCb, isPortionLeftSrcCb,
#endif
                                      meanContext);
    if (error_code < 0)
    {
        return -1;
    }
    error_code = pre_cin_all_def(piPortionAbove, piPortionLeft, pbNeighborFlags, unitWidth/factorDownsamplingHorizontal, unitHeight/factorDownsamplingVertical, iAboveUnits, iLeftUnits, nbLinesAbove/factorDownsamplingVertical, nbLinesLeft/factorDownsamplingHorizontal, limitUnmaskingWidth == -1 ? -1 : limitUnmaskingWidth/factorDownsamplingHorizontal, limitUnmaskingHeight == -1 ? -1 : limitUnmaskingHeight/factorDownsamplingVertical, scaleQuantizer, isTransposed, isFlatteningTransposedScanning, static_cast<DSMALL>(meanContext));
    if (error_code < 0)
    {
        return -1;
    }
    return 0;
}

template <typename T, typename DSMALL>
int extract_pre_cin_optionally(const T* const piRoiOrigin,
#if JVET_AI0130_COMB_NN_INTRA
                               const T* const piSrcCb,
#endif
                               DSMALL* const piPortionAbove, DSMALL* const piPortionLeft, const bool* const pbNeighborFlags, bool* const pbNeighborFlagsMerged, int unitWidth, int unitHeight, int iAboveUnits, int iLeftUnits, const int& nbLinesAbove, const int& nbLinesLeft, const int& factorDownsamplingVertical, const int& factorDownsamplingHorizontal, const int& iPicStride,
#if JVET_AI0130_COMB_NN_INTRA
                               const int& strideSrcCb,
#endif
                               const int& limitUnmaskingWidth, const int& limitUnmaskingHeight, const DSMALL& scaleQuantizer, const DSMALL& maskValue, const bool& isTransposed, const bool& isFlatteningTransposedScanning,
#if JVET_AI0130_COMB_NN_INTRA
                               const bool& isPortionAboveSrcCb, const bool& isPortionLeftSrcCb,
#endif
                               T& meanContext)
{
    bool isMerged = false;
    int error_code = translate_into_new(pbNeighborFlags, pbNeighborFlagsMerged, factorDownsamplingVertical, factorDownsamplingHorizontal, unitWidth, unitHeight, iAboveUnits, iLeftUnits, isMerged);
    if (error_code < 0)
    {
        return -1;
    }
    error_code = extract_pre_cin(piRoiOrigin,
#if JVET_AI0130_COMB_NN_INTRA
                                 piSrcCb,
#endif
                                 piPortionAbove, piPortionLeft, (isMerged ? pbNeighborFlagsMerged : pbNeighborFlags) + iLeftUnits, unitWidth, unitHeight, iAboveUnits, iLeftUnits, nbLinesAbove, nbLinesLeft, factorDownsamplingVertical, factorDownsamplingHorizontal, iPicStride,
#if JVET_AI0130_COMB_NN_INTRA
                                 strideSrcCb,
#endif
                                 limitUnmaskingWidth, limitUnmaskingHeight, scaleQuantizer, maskValue, isTransposed, isFlatteningTransposedScanning,
#if JVET_AI0130_COMB_NN_INTRA
                                 isPortionAboveSrcCb, isPortionLeftSrcCb,
#endif
                                 meanContext);
    if (error_code < 0)
    {
      return -1;
    }
    return 0;
}

#if JVET_AB0149_ACTIVATE_WRITER_BLOCK_STATS
template<typename T>
int compute_mean(const T* const ptr_array, const int& height_array, const int& width_array, const int& stride_array, double& mean)
{
    if (ptr_array == nullptr)
    {
        std::cerr << "`ptr_array` is equal to `nullptr`." << std::endl;
        return -1;
    }
    if (stride_array < width_array)
    {
        std::cerr << "`stride_array` is strictly smaller than `width_array`." << std::endl;
        return -1;
    }
    const T* ptr_temp = ptr_array;
    mean = 0.;
    for (int i = 0; i < height_array; i++)
    {
        for (int j = 0; j < width_array; j++)
        {
            mean += static_cast<double>(ptr_temp[j]);
        }
        ptr_temp += stride_array;
    }
    mean /= height_array*width_array;
    return 0;
}

template<typename T>
int compute_mean_of_elementwise_product(const T* const ptr_array_0, const T* const ptr_array_1, const int& height_array, const int& width_array, const int& stride_array_0, const int& stride_array_1, double& mean_of_prod)
{
    if (ptr_array_0 == nullptr)
    {
        std::cerr << "`ptr_array_0` is equal to `nullptr`." << std::endl;
        return -1;
    }
    if (ptr_array_1 == nullptr)
    {
        std::cerr << "`ptr_array_1` is equal to `nullptr`." << std::endl;
        return -1;
    }
    if (stride_array_0 < width_array)
    {
        std::cerr << "`stride_array_0` is strictly smaller than `width_array`." << std::endl;
        return -1;
    }
    if (stride_array_1 < width_array)
    {
        std::cerr << "`stride_array_1` is strictly smaller than `width_array`." << std::endl;
        return -1;
    }
    const T* ptr_temp_0 = ptr_array_0;
    const T* ptr_temp_1 = ptr_array_1;
    mean_of_prod = 0.;
    for (int i = 0; i < height_array; i++)
    {
        for (int j = 0; j < width_array; j++)
        {
            mean_of_prod += static_cast<double>(ptr_temp_0[j]*ptr_temp_1[j]);
        }
        ptr_temp_0 += stride_array_0;
        ptr_temp_1 += stride_array_1;
    }
    mean_of_prod /= height_array*width_array;
    return 0;
}

template<typename T>
int compute_mean_of_squared(const T* const ptr_array, const int& height_array, const int& width_array, const int& stride_array, double& mean_of_squared)
{
    if (ptr_array == nullptr)
    {
        std::cerr << "`ptr_array` is equal to `nullptr`." << std::endl;
        return -1;
    }
    if (stride_array < width_array)
    {
        std::cerr << "`stride_array` is strictly smaller than `width_array`." << std::endl;
        return -1;
    }
    const T* ptr_temp = ptr_array;
    mean_of_squared = 0.;
    for (int i = 0; i < height_array; i++)
    {
        for (int j = 0; j < width_array; j++)
        {
            mean_of_squared += static_cast<double>(pow(ptr_temp[j], 2.));
        }
        ptr_temp += stride_array;
    }
    mean_of_squared /= height_array*width_array;
    return 0;
}

template<typename T>
int compare_contrast_structure_globally(const T* const ptr_array_0, const T* const ptr_array_1, const int& height_array, const int& width_array, const int& stride_array_0, const int& stride_array_1, const int& range, double* const ptr_measures)
{
    const double cst = pow(0.03*range, 2.);
    const double cov_norm = static_cast<double>(height_array*width_array)/(height_array*width_array - 1);
    double mean_0 = 0.;
    int error_code = compute_mean(ptr_array_0, height_array, width_array, stride_array_0, mean_0);
    if (error_code < 0)
    {
        return -1;
    }
    double mean_1 = 0.;
    error_code = compute_mean(ptr_array_1, height_array, width_array, stride_array_1, mean_1);
    if (error_code < 0)
    {
        return -1;
    }
    double mean_of_squared_0 = 0.;
    error_code = compute_mean_of_squared(ptr_array_0, height_array, width_array, stride_array_0, mean_of_squared_0);
    if (error_code < 0)
    {
        return -1;
    }
    double mean_of_squared_1 = 0.;
    error_code = compute_mean_of_squared(ptr_array_1, height_array, width_array, stride_array_1, mean_of_squared_1);
    if (error_code < 0)
    {
        return -1;
    }
    double mean_of_prod = 0.;
    error_code = compute_mean_of_elementwise_product(ptr_array_0, ptr_array_1, height_array, width_array, stride_array_0, stride_array_1, mean_of_prod);
    if (error_code < 0)
    {
        return -1;
    }
    const double var_0 = cov_norm*(mean_of_squared_0 - pow(mean_0, 2.));
    const double var_1 = cov_norm*(mean_of_squared_1 - pow(mean_1, 2.));
    const double covariance = cov_norm*(mean_of_prod - mean_0*mean_1);
    ptr_measures[0] = (2.*sqrt(var_0*var_1) + cst)/(var_0 + var_1 + cst);
    ptr_measures[1] = (2.*covariance + cst)/(2.*sqrt(var_0*var_1) + cst);
    return 0;
}
#endif
#endif

#endif
