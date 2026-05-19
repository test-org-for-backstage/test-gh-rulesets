/**
 ******************** *********************************************************************
 *	@file Sample_Test.cpp
 *	@copyright Eaton Corporation. All Rights Reserved.
 *
 * NOTE: This is sample test code for demonstration purposes only.
 * This file can be safely removed once you add your own test files.
 *****************************************************************************************
 */
#include <gtest/gtest.h>
#include "Sample_File.h"

class Sample_Test : public ::testing::Test {
};

TEST_F(Sample_Test, ShouldBeAbleToDebugThisTest) {
  int a = 1;
  int b = 1;   // place a breakpoint here!
  EXPECT_EQ(a, b);
  EXPECT_FALSE(a != b);
}

TEST_F(Sample_Test, ShouldTestAddFunction) {
  EXPECT_EQ(add(1, 2), 3);
  EXPECT_EQ(add(5, 7), 12);
}
