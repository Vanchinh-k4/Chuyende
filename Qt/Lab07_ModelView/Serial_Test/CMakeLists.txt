cmake_minimum_required(VERSION 3.16)
project(Serial_Test VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Core SerialPort)

qt_add_executable(Serial_Test main.cpp)

target_link_libraries(Serial_Test PRIVATE Qt6::Core Qt6::SerialPort)
