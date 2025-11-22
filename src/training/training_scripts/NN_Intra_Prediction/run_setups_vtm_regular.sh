#!/bin/bash

mkdir build
cd build

# Step 0: NNVC without Filter-Set, without the neural network-based intra prediction mode is built (for writing training data).
mkdir regular
cd regular
cmake ../../ -DNNLF_BUILD_WITH_AVX512=0 -DCMAKE_CXX_FLAGS_RELEASE="-O3 -DNDEBUG"
make -j 8
cd ../..

