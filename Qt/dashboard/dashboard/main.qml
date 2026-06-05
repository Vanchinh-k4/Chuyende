import QtQuick 2.12
import QtQuick.Window 2.12
import "common"

Window {
    visible: true
    width: 1500
    height: 800
    title: qsTr("DASHBOARD")
    color: "gray"
    x: 0
    y:0
    flags: Qt.Window | Qt.WindowMinimizeButtonHint | Qt.WindowCloseButtonHint | Qt.WindowTitleHint | Qt.WindowSystemMenuHint

    
    property bool flashState: false
    property bool flashStateRight: false

    Timer {
        id: xiNhanTimer
        interval: 500 // Chớp tắt sau mỗi 500ms (0.5 giây)
        running: esp32Backend.isLeftSignalOn // Tự động CHẠY khi ESP32 báo bật, TỰ TẮT khi ESP32 báo tắt
        repeat: true
        
        onRunningChanged: {
            if (!running) {
                flashState = false; // Khi tắt xi nhan thì ép bóng đèn tắt hẳn
            }
        }
        onTriggered: {
            flashState = !flashState; // Đảo trạng thái bóng đèn sáng/tối liên tục
        }
    }

    Timer {
            id: xiNhanPhaiTimer
            interval: 500
            running: esp32Backend.isRightSignalOn // Tự chạy khi C++ báo bật xi nhan phải
            repeat: true
            onRunningChanged: { if (!running) flashStateRight = false; }
            onTriggered: { flashStateRight = !flashStateRight; }
        }


    Image {
        id: dashboardImage
        anchors.centerIn: parent
        source: "qrc:/images/images/dashboard.png"
        fillMode: Image.PreserveAspectFit
        width: parent.width
        height: parent.height
    }
    //right FocusPanel
    Image {
        id: tachoImg

        anchors.top: dashboardImage.top
        anchors.right: dashboardImage.right
        anchors.topMargin:  240
        anchors.rightMargin: 50

        source: "qrc:/images/images/tacho.png"
        fillMode: Image.PreserveAspectFit

        width: 480
        height: 480
    }

    QIndicator {
        id: rightTachoNeedle

        width: 6
        height: 120

        x: 1208
        y: 413

        angle: esp32Backend.tachoAngle
    }

    // xi nhan phai
    Image {
        id: xiNhanPhai

        x: 1180
        y: 195
        source: (esp32Backend.isRightSignalOn && flashStateRight) ? "qrc:/images/images/xi_nhan_phai_on.svg"
                                                                          : "qrc:/images/images/xi_nhan_phai_off.svg"
        fillMode: Image.PreserveAspectFit

        width: 70
        height: 70
        z: 10
    }

    // left FocusPanel
    Image {
        id: speedImg

        anchors.top: dashboardImage.top
        anchors.left: dashboardImage.left
        anchors.topMargin:  240
        anchors.leftMargin: 50

        source: "qrc:/images/images/speed.png"
        fillMode: Image.PreserveAspectFit

        width: 480
        height: 480
    }

    // kim quay speed
    QIndicator {
        id: leftSpeedNeedle

        width: 6
        height: 120

        x: 287
        y: 413

        angle: esp32Backend.speedAngle
    }

    // xi nhan trai
    Image {
        id: xiNhanTrai

        x: 250
        y: 195
        source: (esp32Backend.isLeftSignalOn && flashState) ? "qrc:/images/images/xi_nhan_trai_on.svg"
                                                                    : "qrc:/images/images/xi_nhan_trai_off.svg"
        fillMode: Image.PreserveAspectFit

        width: 70
        height: 70
        z: 10
    }

    //center car
    Image {
        id: car

        x: 505
        y: 220
        source: "qrc:/images/images/car.png"
        fillMode: Image.PreserveAspectFit

        width: 480
        height: 300
        z: 10
    }
    Image {
        id: denPha

        x: 720
        y: 180
        source: esp32Backend.isDenPhaOn ? "qrc:/images/images/den_pha_bat.svg"
                                                : "qrc:/images/images/den_pha_tat.svg"
        fillMode: Image.PreserveAspectFit

        width: 60
        height: 60
        z: 10
    }
    Image {
        id: denCos

        x: 650
        y: 180
        source: esp32Backend.isDenCosOn ? "qrc:/images/images/den_cos_bat.svg"
                                                : "qrc:/images/images/den_cos_tat.svg"
        fillMode: Image.PreserveAspectFit

        width: 60
        height: 60
        z: 10
    }
    Image {
        id: denSm

        x: 790
        y: 180
        source: esp32Backend.isDenSmOn ? "qrc:/images/images/den_sm_bat.svg"
                                               : "qrc:/images/images/den_sm_tat.svg"
        fillMode: Image.PreserveAspectFit

        width: 60
        height: 60
        z: 10
    }


    // bottom center
    Image {
        id: bottom

        x: 505
        y: 420
        source: "qrc:/images/images/bottom.png"
        fillMode: Image.PreserveAspectFit

        width: 480
        height: 300
    }

}
