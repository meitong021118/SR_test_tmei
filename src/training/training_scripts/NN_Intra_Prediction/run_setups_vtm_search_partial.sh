#!/bin/bash

cd build

# Step 3: NNVC without Filter-Set, with the neural network-based intra prediction mode in 16-bit signed integer is built (for writing training data).
mkdir search_partial
cd search_partial
cmake ../../ -DNNLF_BUILD_WITH_AVX512=0 -DCMAKE_CXX_FLAGS_RELEASE="-O3 -DNDEBUG" -DUSE_SEARCH_PARTIAL=1
make -j 8
cd ../..

