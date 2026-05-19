create_test_suite(Sample_Test)

# Update this to point to any c / c++ file in your project so that code coverage can run
# You will need to create mocks and/or fakes to substitute for any dependencies

target_sources(Sample_Test PRIVATE
  Sample_Test.cpp
)

target_include_directories(Sample_Test PRIVATE
  ${PRODUCTION_CODE}/Core/Inc
)

add_files_under_test(Sample_Test
  Core/Src/Sample_File.c
)
