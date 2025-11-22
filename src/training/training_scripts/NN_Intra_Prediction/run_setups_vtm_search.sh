#!/bin/bash

cd build

# Step 1: NNVC without Filter-Set, with the neural network-based intra prediction mode in floating-point is built (for writing training data).
mkdir search
cd search
cmake ../../ -DNNLF_BUILD_WITH_AVX512=0 -DCMAKE_CXX_FLAGS_RELEASE="-O3 -DNDEBUG" -DUSE_SEARCH=1
make -j 8
cd ../..

