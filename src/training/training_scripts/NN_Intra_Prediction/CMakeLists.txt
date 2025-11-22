# minimum required cmake version
cmake_minimum_required( VERSION 3.5 FATAL_ERROR )

# project name
if( EXTENSION_360_VIDEO )
  project( NextSoftware360 )
else()
  project( NextSoftware )
endif()

# use ccache
find_program( CCACHE_FOUND ccache )
if( CCACHE_FOUND )
  message( STATUS "ccache found. using it." )
  set_property( GLOBAL PROPERTY RULE_LAUNCH_COMPILE ccache )
  set_property( GLOBAL PROPERTY RULE_LAUNCH_LINK ccache )
endif()

# set default CMAKE_BUILD_TYPE to Release if not set
if( NOT CMAKE_BUILD_TYPE )
  set( CMAKE_BUILD_TYPE "Release" CACHE STRING "Choose the type of build, options are: Debug Release RelWithDebInfo MinSizeRel." FORCE )
endif()

if( NOT DEFINED NNLF_BUILD_WITH_AVX512 )
  set( NNLF_BUILD_WITH_AVX512 "0" CACHE STRING "Enable/Disable AVX512, options are: 0 (disable) 1 (enable). When disabled, AVX2 is activated" )
endif()

if( CMAKE_SYSTEM_NAME STREQUAL "Linux" )
  if( CMAKE_CXX_COMPILER_ID STREQUAL "GNU" )
    set( USE_ADDRESS_SANITIZER OFF CACHE BOOL "Compiles with -sanitize=address and links to libasan" )
  endif()
endif()

set( EXTENSION_360_VIDEO OFF CACHE BOOL "If EXTENSION_360_VIDEO is on, 360Lib will be added" )
set( EXTENSION_HDRTOOLS OFF CACHE BOOL "If EXTENSION_HDRTOOLS is on, HDRLib will be added" )

if (DEFINED ENABLE_TRACING)
  set( ENABLE_TRACING OFF CACHE BOOL "ENABLE_TRACING will be set to this value" )
endif()
if (DEFINED ENABLE_HIGH_BITDEPTH)
  set( ENABLE_HIGH_BITDEPTH OFF CACHE BOOL "ENABLE_HIGH_BITDEPTH will be set to this value" )
endif()

set( ENABLE_SEARCH_OPENSSL ON CACHE BOOL "ENABLE_SEARCH_OPENSSL will be set to this value" )

if( CMAKE_COMPILER_IS_GNUCC )
  set( BUILD_STATIC OFF CACHE BOOL "Build static executables" )
endif()

# set c++17
set( CMAKE_CXX_STANDARD 17 )
set( CMAKE_CXX_STANDARD_REQUIRED ON )

# compile everything position independent (even static libraries)
set( CMAKE_POSITION_INDEPENDENT_CODE TRUE )

# set verbose compile options
#set( CMAKE_VERBOSE_MAKEFILE ON )

# use folders in IDEs for projects (e.g. lib sample app test)
set_property( GLOBAL PROPERTY USE_FOLDERS ON )

set( PATH_TO_DIRECTORY_ROOT_PROJECT "../../.." )

# Include a utility module providing functions, macros, and settings
include( ${CMAKE_SOURCE_DIR}/${PATH_TO_DIRECTORY_ROOT_PROJECT}/cmake/CMakeBuild/cmake/modules/BBuildEnv.cmake )

# Enable warnings for some generators and toolsets.
# bb_enable_warnings( gcc warnings-as-errors -Wno-sign-compare )
# bb_enable_warnings( gcc -Wno-unused-variable )
# bb_enable_warnings( gcc-4.8 warnings-as-errors -Wno-unused-variable )
# for gcc 8.2:
bb_enable_warnings( gcc warnings-as-errors -Wno-sign-compare)

if( XCODE )
  bb_enable_warnings( clang warnings-as-errors
                            -Wno-deprecated-declarations
                            -Wno-unknown-attributes
                            -Wno-pessimizing-move
                            -Wno-absolute-value
                            -Wno-unused-const-variable
                            -Wno-unused-command-line-argument )
else()
  bb_enable_warnings( clang warnings-as-errors
                            -Wno-unknown-attributes
                            -Wno-pessimizing-move
                            -Wno-absolute-value
                            -Wno-unused-const-variable )
endif()
#bb_enable_warnings( clang warnings-as-errors )

# enable warnings
bb_enable_warnings( msvc warnings-as-errors "/wd4996" )

# enable sse4.1 build for all source files for gcc and clang
if( (UNIX OR MINGW) AND NOT (CMAKE_SYSTEM_PROCESSOR STREQUAL "arm64") )
  add_compile_options( "-msse4.1" )
  set( CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -ffast-math -fstrict-aliasing" )
endif()

# enable parallel build for Visual Studio
if( MSVC )
  add_compile_options( "/MP" )
  add_compile_options( "/EHsc" )
endif()

# set address sanitizer compiler arguments
if( CMAKE_CXX_COMPILER_ID STREQUAL "GNU" )
  if( CMAKE_SYSTEM_NAME STREQUAL "Linux" )
    if( USE_ADDRESS_SANITIZER )
      # add compile options
      add_compile_options( "-fsanitize=address" )
      add_link_options( "-fsanitize=address" )
    endif()
  endif()

  if( CMAKE_CXX_COMPILER_VERSION VERSION_LESS 5.0 )
    add_compile_options( "-fabi-version=6" )
  endif()
endif()

set( PATH_TO_DIRECTORY_ROOT_SADL "../../../sadl" )

# modify .lldbinit for lldb custom data formatters
if( XCODE )
  set( LLDB_INSTALL_ROOT "$ENV{HOME}/.lldb.d" )
  set( LLDBINIT_FILE "$ENV{HOME}/.lldbinit" )
  set( ENABLE_LLDBINIT_UPDATE ON )
  # add custom target to install LLDB files.
  add_subdirectory( "${PATH_TO_DIRECTORY_ROOT_PROJECT}/lldb" )
endif()

if(USE_SEARCH)
  if(USE_TM_INF)
    message(FATAL_ERROR "When `USE_SEARCH` is 1, `USE_TM_INF` has to be 0.")
  endif()
  set(TAG_SUFFIX "/search")
elseif(USE_SEARCH_PARTIAL)
  if(USE_TM_INF)
    message(FATAL_ERROR "When `USE_SEARCH_PARTIAL` is 1, `USE_TM_INF` has to be 0.")
  endif()
  set(TAG_SUFFIX "/search_partial")
elseif(USE_TM_INF)
  if(USE_SEARCH)
    message(FATAL_ERROR "When `USE_TM_INF` is 1, `USE_SEARCH` has to be 0.")
  endif()
  if(USE_SEARCH_PARTIAL)
    message(FATAL_ERROR "When `USE_TM_INF` is 1, `USE_SEARCH_PARTIAL` has to be 0.")
  endif()
  set(TAG_SUFFIX "/tm_inf")
else()
  set(TAG_SUFFIX "/regular")
endif()
if(MSVC)
  foreach(CONFIG_TYPE ${CMAKE_CONFIGURATION_TYPES})
    string(TOUPPER ${CONFIG_TYPE} CONFIG_TYPE)
    set(CMAKE_RUNTIME_OUTPUT_DIRECTORY_${CONFIG_TYPE} "${CMAKE_RUNTIME_OUTPUT_DIRECTORY_${CONFIG_TYPE}}${TAG_SUFFIX}")
    set(CMAKE_LIBRARY_OUTPUT_DIRECTORY_${CONFIG_TYPE} "${CMAKE_LIBRARY_OUTPUT_DIRECTORY_${CONFIG_TYPE}}${TAG_SUFFIX}")
    set(CMAKE_ARCHIVE_OUTPUT_DIRECTORY_${CONFIG_TYPE} "${CMAKE_ARCHIVE_OUTPUT_DIRECTORY_${CONFIG_TYPE}}${TAG_SUFFIX}")
  endforeach()
elseif(UNIX)
  set(CMAKE_RUNTIME_OUTPUT_DIRECTORY_RELEASE "${CMAKE_RUNTIME_OUTPUT_DIRECTORY_RELEASE}${TAG_SUFFIX}")
  set(CMAKE_LIBRARY_OUTPUT_DIRECTORY_RELEASE "${CMAKE_LIBRARY_OUTPUT_DIRECTORY_RELEASE}${TAG_SUFFIX}")
  set(CMAKE_ARCHIVE_OUTPUT_DIRECTORY_RELEASE "${CMAKE_ARCHIVE_OUTPUT_DIRECTORY_RELEASE}${TAG_SUFFIX}")
endif()

# add needed subdirectories
add_subdirectory( "${PATH_TO_DIRECTORY_ROOT_PROJECT}/source/Lib/CommonLib" "source/Lib/CommonLib" )
add_subdirectory( "${PATH_TO_DIRECTORY_ROOT_PROJECT}/source/Lib/CommonAnalyserLib" "source/Lib/CommonAnalyserLib" )
if( EXTENSION_360_VIDEO )
  add_subdirectory( "${PATH_TO_DIRECTORY_ROOT_PROJECT}/source/Lib/Lib360" "source/Lib/Lib360" )
  add_subdirectory( "${PATH_TO_DIRECTORY_ROOT_PROJECT}/source/Lib/AppEncHelper360" "source/Lib/AppEncHelper360" )
endif()
if ( EXTENSION_HDRTOOLS )
  add_subdirectory( "${PATH_TO_DIRECTORY_ROOT_PROJECT}/source/Lib/HDRLib" "source/Lib/HDRLib" )
endif()
add_subdirectory( "${PATH_TO_DIRECTORY_ROOT_PROJECT}/source/Lib/DecoderAnalyserLib" "source/Lib/DecoderAnalyserLib" )
add_subdirectory( "${PATH_TO_DIRECTORY_ROOT_PROJECT}/source/Lib/DecoderLib" "source/Lib/DecoderLib" )
add_subdirectory( "${PATH_TO_DIRECTORY_ROOT_PROJECT}/source/Lib/EncoderLib" "source/Lib/EncoderLib" )
add_subdirectory( "${PATH_TO_DIRECTORY_ROOT_PROJECT}/source/Lib/Utilities" "source/Lib/Utilities" )

add_subdirectory( "${PATH_TO_DIRECTORY_ROOT_PROJECT}/source/App/DecoderAnalyserApp" "source/App/DecoderAnalyserApp" )
add_subdirectory( "${PATH_TO_DIRECTORY_ROOT_PROJECT}/source/App/DecoderApp" "source/App/DecoderApp" )
add_subdirectory( "${PATH_TO_DIRECTORY_ROOT_PROJECT}/source/App/EncoderApp" "source/App/EncoderApp" )
add_subdirectory( "${PATH_TO_DIRECTORY_ROOT_PROJECT}/source/App/SEIRemovalApp" "source/App/SEIRemovalApp" )
add_subdirectory( "${PATH_TO_DIRECTORY_ROOT_PROJECT}/source/App/SEIFilmGrainApp" "source/App/SEIFilmGrainApp" )
add_subdirectory( "${PATH_TO_DIRECTORY_ROOT_PROJECT}/source/App/Parcat" "source/App/Parcat" )
add_subdirectory( "${PATH_TO_DIRECTORY_ROOT_PROJECT}/source/App/StreamMergeApp" "source/App/StreamMergeApp" )
add_subdirectory( "${PATH_TO_DIRECTORY_ROOT_PROJECT}/source/App/BitstreamExtractorApp" "source/App/BitstreamExtractorApp" )
add_subdirectory( "${PATH_TO_DIRECTORY_ROOT_PROJECT}/source/App/SubpicMergeApp" "source/App/SubpicMergeApp" )
if( EXTENSION_360_VIDEO )
  add_subdirectory( "${PATH_TO_DIRECTORY_ROOT_PROJECT}/source/App/utils/360ConvertApp" "source/App/utils/360ConvertApp" )
endif()
