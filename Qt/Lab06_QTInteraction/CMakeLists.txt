cmake_minimum_required(VERSION 3.16)

project(Lab06_QTInteraction VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick)

qt_standard_project_setup(REQUIRES 6.10)

qt_add_executable(appLab06_QTInteraction
    main.cpp
)

qt_add_qml_module(appLab06_QTInteraction
    URI Lab06_QTInteraction
    QML_FILES
        Main.qml
        Common/QSlider.qml
        Common/QButton.qml
        Common/QIndicator.qml
        SOURCES Controller.h Controller.cpp
)

qt6_add_resources(appLab06_QTInteraction "resources"
    PREFIX "/img"
    BASE "."
    FILES
        img_Lab05/icons/bottom.png
        img_Lab05/icons/cloud.svg
        img_Lab05/icons/desal.svg
        img_Lab05/icons/feaul.svg
        img_Lab05/icons/icons-left-checked/icon-park-solid_right-two.svg
        img_Lab05/icons/icons-left-checked/mdi_car-battery.svg
        img_Lab05/icons/icons-left-checked/mdi_car-handbrake.svg
        img_Lab05/icons/icons-left-checked/mdi_car-tire-alert.svg
        img_Lab05/icons/icons-left-checked/mdi_oil.svg
        img_Lab05/icons/icons-left-checked/ph_engine-bold.svg
        img_Lab05/icons/icons-left/icon-park-solid_right-two.svg
        img_Lab05/icons/icons-left/mdi_car-battery.svg
        img_Lab05/icons/icons-left/mdi_car-handbrake.svg
        img_Lab05/icons/icons-left/mdi_car-tire-alert.svg
        img_Lab05/icons/icons-left/mdi_oil.svg
        img_Lab05/icons/icons-left/ph_engine-bold.svg
        img_Lab05/icons/icons-right-checked/icon-park-solid_right-two.svg
        img_Lab05/icons/icons-right-checked/mdi_car-brake-parking.svg
        img_Lab05/icons/icons-right-checked/mdi_car-light-dimmed.svg
        img_Lab05/icons/icons-right-checked/mdi_car-light-fog.svg
        img_Lab05/icons/icons-right-checked/mdi_car-light-high.svg
        img_Lab05/icons/icons-right-checked/mdi_seatbelt.svg
        img_Lab05/icons/icons-right/icon-park-solid_right-two.svg
        img_Lab05/icons/icons-right/mdi_car-brake-parking.svg
        img_Lab05/icons/icons-right/mdi_car-light-dimmed.svg
        img_Lab05/icons/icons-right/mdi_car-light-fog.svg
        img_Lab05/icons/icons-right/mdi_car-light-high.svg
        img_Lab05/icons/icons-right/mdi_seatbelt.svg
        img_Lab05/icons/left.svg
        img_Lab05/icons/right.svg
        img_Lab05/icons/Road/car.png
        img_Lab05/icons/Road/carRoad.svg
        img_Lab05/icons/Road/Frame33.png
        img_Lab05/icons/Road/mdi_clock-time-four-outline.svg
        img_Lab05/icons/Road/mdi_map-marker-outline.svg
        img_Lab05/icons/Road/mdi_turn-right-bold.svg
        img_Lab05/icons/Road/mingcute_steering-wheel-fill.svg
        img_Lab05/icons/Road/road2.png
        img_Lab05/icons/Road/road3.svg
        img_Lab05/icons/Road/road.png
        img_Lab05/icons/Road/SpeedLimit.svg
        img_Lab05/icons/Road/ss.svg
        img_Lab05/icons/Vector1.png
        img_Lab05/icons/Vector1.svg
        img_Lab05/icons/Vector2.png
        img_Lab05/icons/Vector2.svg
        img_Lab05/Panel.png
        img_Lab05/shade.png
        img_Lab05/Speedometer.png
        img_Lab05/SportCarFloorShadow.png
        img_Lab05/Tacometer.png
        img_Lab05/Top_Bar.png

)

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(appLab06_QTInteraction PROPERTIES
#    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.appLab06_QTInteraction
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appLab06_QTInteraction
    PRIVATE Qt6::Quick
)

install(TARGETS appLab06_QTInteraction
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
