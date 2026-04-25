cmake_minimum_required(VERSION 3.16)

project(Lab07_ModelView VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_AUTORCC ON)

find_package(Qt6 6.5 REQUIRED COMPONENTS Quick Qml)

qt_standard_project_setup(REQUIRES 6.5)

qt_add_executable(appLab07_ModelView
    main.cpp
    Model/DeviceListModel.cpp
    Model/DeviceListModel.h
    resources.qrc
)

qt_add_qml_module(appLab07_ModelView
    URI Lab07_ModelView
    VERSION 1.0
    QML_FILES
        Main.qml
        Common/QToggleButton.qml
        Common/QTextBox.qml
        Common/QDelegateBox.qml
        Common/QButton.qml
)

target_link_libraries(appLab07_ModelView
    PRIVATE
        Qt6::Quick
        Qt6::Qml
)

set_target_properties(appLab07_ModelView PROPERTIES
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

install(TARGETS appLab07_ModelView
    BUNDLE DESTINATION .
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
