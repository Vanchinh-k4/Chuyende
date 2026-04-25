cmake_minimum_required(VERSION 3.16)
project(Lab05_QTBasic VERSION 0.1 LANGUAGES CXX)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# 1. THÊM DÒNG NÀY: Ép CMake tự động biên dịch file .qrc
set(CMAKE_AUTORCC ON)

find_package(Qt6 REQUIRED COMPONENTS Quick Svg)

qt_standard_project_setup(REQUIRES 6.10)

# 2. SỬA Ở ĐÂY: Đưa resources.qrc vào chung với main.cpp
qt_add_executable(appLab05_QTBasic
    main.cpp
    resources.qrc
)

# 3. SỬA Ở ĐÂY: Trả lại sự trong sạch cho mục QML_FILES
qt_add_qml_module(appLab05_QTBasic
    URI Lab05_QTBasic
    QML_FILES
        Main.qml
        TopBar.qml
        LeftClock.qml
        RightClock.qml
        Road.qml
        LeftIcons.qml
        RightIcons.qml
        BottomBar.qml
        SideGauge.qml
        # QML_FILES LeftClock.qml
        # QML_FILES RightClock.qml
        # QML_FILES Road.qml
        # QML_FILES LeftIcons.qml
        # QML_FILES RightIcons.qml
        # QML_FILES SideGauge.qml

)

set_target_properties(appLab05_QTBasic PROPERTIES
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appLab05_QTBasic
    PRIVATE
    Qt6::Quick
    Qt6::Svg
)

install(TARGETS appLab05_QTBasic
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)