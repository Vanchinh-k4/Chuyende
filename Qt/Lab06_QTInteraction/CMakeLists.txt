cmake_minimum_required(VERSION 3.16)

project(Lab06_QTInteraction VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_AUTORCC ON)

find_package(Qt6 6.5 REQUIRED COMPONENTS Quick Svg Qml)

qt_standard_project_setup(REQUIRES 6.5)

qt_add_executable(appLab06_QTInteraction
    main.cpp
    Controller/DashboardController.cpp
    Controller/DashboardController.h
    resources.qrc
)

qt_add_qml_module(appLab06_QTInteraction
    URI Lab06_QTInteraction
    VERSION 1.0
    QML_FILES
        Main.qml
        Common/QSlider.qml
        Common/QIndicator.qml
        Common/QButton.qml
)

target_link_libraries(appLab06_QTInteraction
    PRIVATE
        Qt6::Quick
        Qt6::Svg
        Qt6::Qml
)

set_target_properties(appLab06_QTInteraction PROPERTIES
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

install(TARGETS appLab06_QTInteraction
    BUNDLE DESTINATION .
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
