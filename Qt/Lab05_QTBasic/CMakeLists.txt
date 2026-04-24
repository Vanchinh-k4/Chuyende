cmake_minimum_required(VERSION 3.16)

project(SuzukiDigitalCluster VERSION 1.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_AUTOMOC ON)
set(CMAKE_AUTORCC ON)
set(CMAKE_AUTOUIC ON)

# Tìm Qt6
find_package(Qt6 REQUIRED COMPONENTS
    Core
    Gui
    Quick
    QuickControls2
    Svg
)

qt_standard_project_setup()

qt_add_executable(SuzukiCluster
    main.cpp
    resources.qrc
)

qt_add_qml_module(SuzukiCluster
    URI "com.suzuki.cluster"
    VERSION 1.0
    QML_FILES
        main.qml
)

target_link_libraries(SuzukiCluster PRIVATE
    Qt6::Core
    Qt6::Gui
    Qt6::Quick
    Qt6::QuickControls2
    Qt6::Svg
)

set_target_properties(SuzukiCluster PROPERTIES
    WIN32_EXECUTABLE FALSE
    MACOSX_BUNDLE FALSE
)
