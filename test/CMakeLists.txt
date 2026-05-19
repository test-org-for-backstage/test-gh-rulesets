cmake_minimum_required(VERSION 3.13)
project(Dorothy Woodard)
set(CMAKE_CXX_STANDARD 17)

include(GoogleTest)
enable_testing()

set(GIT_DIR_LOOKUP_POLICY)

include(FetchContent)

FetchContent_Declare(
  googletest
  GIT_REPOSITORY https://github.com/google/googletest.git
  GIT_TAG release-1.12.1
)
FetchContent_MakeAvailable(googletest)
add_library(GTest::GTest INTERFACE IMPORTED)
target_link_libraries(GTest::GTest INTERFACE gtest_main)

FetchContent_Declare(
  gtest-framework
  GIT_REPOSITORY https://github.com/etn-ccis/gtest-framework.git
  GIT_TAG v1
)
FetchContent_MakeAvailable(gtest-framework)

set(UNIT_TEST_ROOT ${CMAKE_CURRENT_SOURCE_DIR})

set(CMAKE_C_FLAGS "${CMAKE_C_FLAGS} -Wno-unused-function -Wunused-variable -Wunused-but-set-variable")
set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -Wunused-variable -Wunused-but-set-variable -Wno-unused-function -Wno-error=conversion -Wno-register")

set(PRODUCTION_CODE ${CMAKE_CURRENT_SOURCE_DIR}/../src)

add_subdirectory(./src)

gtest_framework_targets()
