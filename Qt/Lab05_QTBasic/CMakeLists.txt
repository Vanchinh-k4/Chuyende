cmake_minimum_required(VERSION 3.16)

project(Lab05_QTBasic VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

set(CMAKE_AUTORCC ON)

find_package(Qt6 REQUIRED COMPONENTS Quick)

qt_standard_project_setup(REQUIRES 6.5)

qt_add_executable(appLab05_QTBasic
    main.cpp
    img.qrc
)

qt_add_qml_module(appLab05_QTBasic
    URI Lab05_QTBasic
    VERSION 1.0
    QML_FILES
        Main.qml
)

set_target_properties(appLab05_QTBasic PROPERTIES
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appLab05_QTBasic
    PRIVATE Qt6::Quick
)

include(GNUInstallDirs)
install(TARGETS appLab05_QTBasic
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
