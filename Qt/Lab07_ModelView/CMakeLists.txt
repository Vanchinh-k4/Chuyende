cmake_minimum_required(VERSION 3.16)

project(Lab07_ModelView VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick)

qt_standard_project_setup(REQUIRES 6.10)

qt_add_executable(appLab07_ModelView
    main.cpp
)

qt_add_qml_module(appLab07_ModelView
    URI Lab07_ModelView
    QML_FILES
        Main.qml
        Common/QButton.qml
        Common/QDelegateBox.qml
        Common/QTextBox.qml
        Common/QToggleButton.qml
        SOURCES bluetoothmodel.h bluetoothmodel.cpp
)

qt6_add_resources(appLab07_ModelView "resources"
    PREFIX "/img"
    BASE "."
    FILES
        Img/darkBg.png
        Img/iconBltWhite.png
        Img/top_dark.png
        Img/iconBltBlack.png
        Img/lightBg.png
        Img/top_light.png
)

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(appLab07_ModelView PROPERTIES
#    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.appLab07_ModelView
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appLab07_ModelView
    PRIVATE Qt6::Quick
)

install(TARGETS appLab07_ModelView
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
