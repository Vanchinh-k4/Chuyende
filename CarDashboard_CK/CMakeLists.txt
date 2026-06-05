cmake_minimum_required(VERSION 3.16)

project(CarDashboard_CK VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_AUTORCC ON)

# ============================================================
# MỚI SỬA:
# Thêm SerialPort để Qt có thể đọc dữ liệu từ ESP32 qua cổng COM/USB Serial.
# Trước đây chỉ có Quick, nên nếu dùng QSerialPort trong C++ sẽ bị lỗi build.
# ============================================================
find_package(Qt6 REQUIRED COMPONENTS Quick SerialPort)

qt_standard_project_setup(REQUIRES 6.5)

qt_add_executable(appCarDashboard_CK
    main.cpp
    img.qrc
    vehiclecontroller.h
    vehiclecontroller.cpp
)

qt_add_qml_module(appCarDashboard_CK
    URI CarDashboard_CK
    VERSION 1.0
    QML_FILES
        Main.qml

        # Common components
        Common/QButton.qml
        Common/QIndicator.qml
        Common/QSlider.qml
        Common/QPanel.qml
        Common/QLedIndicator.qml
        Common/QBadge.qml

        # Cluster window
        Cluster/ClusterWindow.qml

        # HMI window
        HMI/HMIWindow.qml
        HMI/CallPopup.qml
        HMI/ActiveCallOverlay.qml
        HMI/MessagePopupStack.qml
        HMI/HMISideButton.qml

    SOURCES
        vehiclecontroller.h
        vehiclecontroller.cpp
)

set_target_properties(appCarDashboard_CK PROPERTIES
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appCarDashboard_CK
    PRIVATE
        Qt6::Quick

        # ========================================================
        # MỚI SỬA:
        # Link thư viện Qt SerialPort vào chương trình.
        # Bắt buộc phải có dòng này thì các class như QSerialPort,
        # QSerialPortInfo mới dùng được trong vehiclecontroller.cpp.
        # ========================================================
        Qt6::SerialPort
)

include(GNUInstallDirs)

install(TARGETS appCarDashboard_CK
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
