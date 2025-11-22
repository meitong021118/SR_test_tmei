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

#include "intra_pred_extraction_context.h"

#if JVET_AB0149_INTRA_PRED
void compute_steps_0(const bool& isTransposed, const bool& isFlatteningTransposedScanning, const int& nbLinesAboveTr, const int& nbLinesLeftTr, const int& contextWidth, int& stepFast, int& stepOrth)
{
    if (isTransposed)
    {
        stepFast = nbLinesLeftTr;
        stepOrth = 1;
    }
    else
    {
        if (isFlatteningTransposedScanning)
        {
            stepFast = nbLinesAboveTr;
            stepOrth = 1;
        }
        else
        {
            stepFast = 1;
            stepOrth = contextWidth;
        }
    }
}

void compute_steps_2(const bool& isTransposed, const bool& isFlatteningTransposedScanning, const int& nbLinesAboveTr, const int& contextWidth, int& stepFast, int& stepOrth)
{
    if (isTransposed)
    {
        if (isFlatteningTransposedScanning)
        {
            stepFast = 1;
            stepOrth = nbLinesAboveTr;
        }
        else
        {
            stepFast = contextWidth;
            stepOrth = 1;
        }
    }
    else
    {
        if (isFlatteningTransposedScanning)
        {
            stepFast = nbLinesAboveTr;
            stepOrth = 1;
        }
        else
        {
            stepFast = 1;
            stepOrth = contextWidth;
        }
    }
}

void compute_steps_1(const bool& isTransposed, const bool& isFlatteningTransposedScanning, const int& nbLinesAboveTr, const int& nbLinesLeftTr, const int& contextWidth, int& stepFast, int& stepOrth)
{
    if (isTransposed)
    {
        if (isFlatteningTransposedScanning)
        {
            stepFast = 1;
            stepOrth = nbLinesAboveTr;
        }
        else
        {
            stepFast = contextWidth;
            stepOrth = 1;
        }
    }
    else
    {
        stepFast = 1;
        stepOrth = nbLinesLeftTr;
    }
}

int fill_pre_before_last(const bool* const pbNeighborFlags, bool* const pbNeighborFlagsMerged, const int& iAboveUnits, const int& iLeftUnits, const int& stepMerge)
{
    if (pbNeighborFlags == nullptr)
    {
        std::cerr << "`pbNeighborFlags` is equal to `nullptr`." << std::endl;
        return -1;
    }
    if (pbNeighborFlagsMerged == nullptr)
    {
        std::cerr << "`pbNeighborFlagsMerged` is equal to `nullptr`." << std::endl;
        return -1;
    }
    if (iAboveUnits % stepMerge != 0)
    {
        std::cerr << "`iAboveUnits` is not divisible by `stepMerge`." << std::endl;
        return -1;
    }
    if (iLeftUnits % stepMerge != 0)
    {
        std::cerr << "`iLeftUnits` is not divisible by `stepMerge`." << std::endl;
        return -1;
    }
    if (stepMerge < 2)
    {
        std::cerr << "`stepMerge` is not larger than 2." << std::endl;
        return -1;
    }
    const bool* pbNeighborFlagsTemp = pbNeighborFlags;
    bool* pbNeighborFlagsMergedTemp = pbNeighborFlagsMerged;
    int i = 0;
    int j = 0;
    for (i = 0; i < iLeftUnits/stepMerge; i++)
    {
        for (j = 0; j < stepMerge; j++)
        {
            if (pbNeighborFlagsTemp[j] != *pbNeighborFlagsTemp)
            {
                std::cerr << "`pbNeighborFlagsTemp[j]` is not equal to *`pbNeighborFlagsTemp`." << std::endl;
                return -1;
            }
        }
        *pbNeighborFlagsMergedTemp = *pbNeighborFlagsTemp;
        pbNeighborFlagsTemp += stepMerge;
        pbNeighborFlagsMergedTemp++;
    }
    *pbNeighborFlagsMergedTemp = *pbNeighborFlagsTemp;
    pbNeighborFlagsTemp++;
    pbNeighborFlagsMergedTemp++;
    for (i = 0; i < iAboveUnits/stepMerge; i++)
    {
        for (j = 0; j < stepMerge; j++)
        {
            if (pbNeighborFlagsTemp[j] != *pbNeighborFlagsTemp)
            {
                std::cerr << "`pbNeighborFlagsTemp[j]` is not equal to *`pbNeighborFlagsTemp`." << std::endl;
                return -1;
            }
        }
        *pbNeighborFlagsMergedTemp = *pbNeighborFlagsTemp;
        pbNeighborFlagsTemp += stepMerge;
        pbNeighborFlagsMergedTemp++;
    }
    return 0;
}

int translate_into_new(const bool* const pbNeighborFlags, bool* const pbNeighborFlagsMerged, const int& factorDownsamplingVertical, const int& factorDownsamplingHorizontal, int& unitWidth, int& unitHeight, int& iAboveUnits, int& iLeftUnits, bool& isMerged)
{
    const bool isUnitWidthSmaller = unitWidth < factorDownsamplingHorizontal;
    const bool isUnitHeightSmaller = unitHeight < factorDownsamplingVertical;
    isMerged = false;
    if (isUnitWidthSmaller || isUnitHeightSmaller)
    {
        int stepMergeWidth = 1;
        if (isUnitWidthSmaller)
        {
            if (factorDownsamplingHorizontal % unitWidth == 0)
            {
                stepMergeWidth = factorDownsamplingHorizontal/unitWidth;
            }
            else
            {
                std::cerr << "`unitWidth` is strictly smaller than `factorDownsamplingHorizontal` and `factorDownsamplingHorizontal` is not divisible by `unitWidth`." << std::endl;
                return -1;
            }
        }
        int stepMergeHeight = 1;
        if (isUnitHeightSmaller)
        {
            if (factorDownsamplingVertical % unitHeight == 0)
            {
                stepMergeHeight = factorDownsamplingVertical/unitHeight;
            }
            else
            {
                std::cerr << "`unitHeight` is strictly smaller than `factorDownsamplingVertical` and `factorDownsamplingVertical` is not divisible by `unitHeight`." << std::endl;
                return -1;
            }
        }
        const int stepMerge = std::max(stepMergeWidth, stepMergeHeight);
        const int error_code = fill_pre_before_last(pbNeighborFlags, pbNeighborFlagsMerged, iAboveUnits, iLeftUnits, stepMerge);
        if (error_code < 0)
        {
            return -1;
        }
        unitWidth *= stepMerge;
        unitHeight *= stepMerge;
        iAboveUnits /= stepMerge;
        iLeftUnits /= stepMerge;
        isMerged = true;
    }
    return 0;
}
#endif


