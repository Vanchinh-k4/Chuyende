QT += quick core gui serialport

CONFIG += c++11

DEFINES += QT_DEPRECATED_WARNINGS

# Danh sách các file C++ (Chỉ khai báo 1 lần)
SOURCES += \
    main.cpp \
    bluetoothmodel.cpp

HEADERS += \
    bluetoothmodel.h

# File quản lý tài nguyên (QML và Hình ảnh)
RESOURCES += qml.qrc

# Cấu hình mặc định cho việc build
qnx: target.path = /tmp/$${TARGET}/bin
else: unix:!android: target.path = /opt/$${TARGET}/bin
!isEmpty(target.path): INSTALLS += target