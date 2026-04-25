cmake_minimum_required(VERSION 3.16)
project(Lab06_QTInteraction VERSION 0.1 LANGUAGES CXX)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# 1. THÊM DÒNG NÀY: Ép CMake tự động biên dịch file .qrc
set(CMAKE_AUTORCC ON)

find_package(Qt6 REQUIRED COMPONENTS Quick Svg)

qt_standard_project_setup(REQUIRES 6.10)

# 2. SỬA Ở ĐÂY: Đưa resources.qrc vào chung với main.cpp
qt_add_executable(appLab06_QTInteraction
    main.cpp
    resources.qrc
)

# 3. SỬA Ở ĐÂY: Trả lại sự trong sạch cho mục QML_FILES
qt_add_qml_module(appLab06_QTInteraction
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
        QSlider.qml
        QButton.qml
        QIndicator.qml
        SOURCES dashboardcontroller.h
        SOURCES dashboardcontroller.cpp
        QML_FILES QButton.qml
        QML_FILES QIndicator.qml
        # QML_FILES LeftClock.qml
        # QML_FILES RightClock.qml
        # QML_FILES Road.qml
        # QML_FILES LeftIcons.qml
        # QML_FILES RightIcons.qml
        # QML_FILES SideGauge.qml

)

set_target_properties(appLab06_QTInteraction PROPERTIES
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appLab06_QTInteraction
    PRIVATE
    Qt6::Quick
    Qt6::Svg
)

install(TARGETS appLab06_QTInteraction
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
