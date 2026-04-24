cmake_minimum_required(VERSION 3.16)

project(Lab05_QTBasic VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_AUTORCC ON)

find_package(Qt6 6.5 REQUIRED COMPONENTS Quick Svg)

qt_standard_project_setup(REQUIRES 6.5)

qt_add_executable(appLab05_QTBasic
    main.cpp
    resources.qrc
)

qt_add_qml_module(appLab05_QTBasic
    URI Lab05_QTBasic
    VERSION 1.0
    QML_FILES
        Main.qml
)

target_link_libraries(appLab05_QTBasic
    PRIVATE
        Qt6::Quick
        Qt6::Svg
)

set_target_properties(appLab05_QTBasic PROPERTIES
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

install(TARGETS appLab05_QTBasic
    BUNDLE DESTINATION .
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
