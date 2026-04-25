cmake_minimum_required(VERSION 3.16)

project(Lab07_SerialPortDemo LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 6.5 REQUIRED COMPONENTS Core SerialPort)

add_executable(serial_demo
    main.cpp
)

target_link_libraries(serial_demo
    PRIVATE
        Qt6::Core
        Qt6::SerialPort
)
