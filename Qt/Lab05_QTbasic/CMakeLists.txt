cmake_minimum_required(VERSION 3.16)

project(Lab05_QTbasic VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick)

qt_standard_project_setup(REQUIRES 6.5)

qt_add_executable(appLab05_QTbasic
    main.cpp
)

qt_add_qml_module(appLab05_QTbasic
    URI Lab05_QTbasic
    VERSION 1.0
    QML_FILES
        Main.qml
    RESOURCES images.qrc
)

qt_add_resources (appLab05_QTbasic "images"
    PREFIX "/"
    FILES img_Lab05/Panel.png   img_Lab05/shade.png img_Lab05/Speedometer.png   img_Lab05/SportCarFloorShadow.png   img_Lab05/Tacometer.png img_Lab05/Top_Bar.png
    FILES img_Lab05/icons/Vector_2.svg  img_Lab05/icons/bottom.png  img_Lab05/icons/cloud.svg   img_Lab05/icons/Road/car.png    img_Lab05/icons/Road/road.png
    img_Lab05/icons/Road/road2.png  img_Lab05/icons/Road/Frame_33.png
    img_Lab05/icons/Road/mingcute_steering-wheel-fill.svg   img_Lab05/icons/Road/mdi_map-marker-outline.svg img_Lab05/icons/Road/mdi_clock-time-four-outline.svg
    img_Lab05/icons/Road/ss.svg img_Lab05/icons/Road/mdi_turn-right-bold.svg    img_Lab05/icons/right.svg   img_Lab05/icons/Vector_2.svg    img_Lab05/icons/left.svg
    img_Lab05/icons/desal.svg   img_Lab05/icons/feaul.svg   img_Lab05/icons/icons-right-checked/icon-park-solid_right-two.svg   img_Lab05/icons/icons-right-checked/mdi_car-brake-parking.svg
    img_Lab05/icons/icons-right-checked/mdi_car-light-dimmed.svg    img_Lab05/icons/icons-right-checked/mdi_car-light-fog.svg   img_Lab05/icons/icons-right-checked/mdi_car-light-high.svg
    img_Lab05/icons/icons-right-checked/mdi_seatbelt.svg    img_Lab05/icons/icons-left-checked/icon-park-solid_right-two.svg    img_Lab05/icons/icons-left-checked/mdi_car-battery.svg
    img_Lab05/icons/icons-left-checked/mdi_car-handbrake.svg    img_Lab05/icons/icons-left-checked/mdi_car-tire-alert.svg   img_Lab05/icons/icons-left-checked/mdi_oil.svg  img_Lab05/icons/icons-left-checked/ph_engine-bold.svg

)

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(appLab05_QTbasic PROPERTIES
#    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.appLab05_QTbasic
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appLab05_QTbasic
    PRIVATE Qt6::Quick
)

include(GNUInstallDirs)
install(TARGETS appLab05_QTbasic
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
