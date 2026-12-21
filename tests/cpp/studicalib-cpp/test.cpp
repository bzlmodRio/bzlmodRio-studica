
#include <chrono>
#include <iostream>
#include <thread>

#include "gtest/gtest.h"
#include "studica/Navx.hpp"

TEST(BasicTest, Basic) {
  std::cout << "Hello World" << std::endl;

  studica::Navx imu{0};
  std::cout << "Connected: " << imu.IsConnected() << std::endl;

  std::cout << "Running  some loops" << std::endl;
  for (int i = 0; i < 500; ++i) {
    std::this_thread::sleep_for(std::chrono::microseconds(20));
  }
  std::cout << "Done" << std::endl;
}
