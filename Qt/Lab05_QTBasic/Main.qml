import QtQuick 2.15
import QtQuick.Window 2.15

Window {
    width: 1280; height: 480
    visible: true; title: "Lab05 Dashboard"; color: "white"

    Item {
        id: mainContainer
        width: 1280; height: 480
        anchors.centerIn: parent
        scale: Math.min(parent.width / width, parent.height / height)

        // 1. NỀN
        Image {
            anchors.fill: parent
            source: "qrc:/Panel.png"
            fillMode: Image.PreserveAspectFit
        }

        // 2. VỆT SÁNG ĐÁY (BottomBar)
        BottomBar {
            anchors.bottom: parent.bottom
            anchors.horizontalCenter: parent.horizontalCenter
            width: parent.width * 0.4
            height: 50
        }

        // 3. THANH TRÊN CÙNG
        TopBar {
            anchors.top: parent.top
            anchors.horizontalCenter: parent.horizontalCenter
            width: parent.width * 0.40
            height: parent.height * 0.18
        }

        // 4. ĐỒNG HỒ TRÁI
        LeftClock {
            width: parent.width * 0.4
            height: parent.height * 0.8
            anchors.left: parent.left
            anchors.leftMargin: parent.width * 0.06
            anchors.verticalCenter: parent.verticalCenter
            anchors.verticalCenterOffset: 25
        }

        // 5. ĐỒNG HỒ PHẢI
        RightClock {
            width: parent.width * 0.35
            height: parent.height * 0.75
            anchors.right: parent.right
            anchors.rightMargin: parent.width * 0.09
            anchors.verticalCenter: parent.verticalCenter
            anchors.verticalCenterOffset: 25
        }

        // 6. ĐƯỜNG ĐI Ở GIỮA
        Road {
            width: parent.width * 0.30
            height: parent.height * 0.7
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottom: parent.bottom
            anchors.bottomMargin: parent.height * 0.07
        }

        // 7. ICON TRÁI & PHẢI
        LeftIcons {
            anchors.left: parent.left
            anchors.leftMargin: 25
            anchors.verticalCenter: parent.verticalCenter

        }
        RightIcons {
            anchors.right: parent.right
            anchors.rightMargin: 25
            anchors.verticalCenter: parent.verticalCenter

        }

        // 8. THANH TIẾN ĐỘ 2 BÊN RÌA NGOÀI CÙNG
        // ----------------------------------------------
                // KHU VỰC GAUGE & STATUS ICON HAI BÊN
                // ----------------------------------------------

                // 1. Cụm Gauge TRÁI (Nhiệt độ)
                SideGauge {
                    id: leftGauge
                    gaugeSource: "qrc:/icons/left.svg"

                    anchors.left: parent.left
                    anchors.bottom: parent.bottom
                    anchors.leftMargin: 150
                    anchors.bottomMargin: 35
                }

                // Icon Status cho gauge TRÁI (Fuel)
                Image {
                    id: leftStatusIcon
                    source: "qrc:/icons/feaul.svg" // Hình nhiệt kế
                    width: 30
                    height: 30
                    fillMode: Image.PreserveAspectFit
                    anchors.bottom: leftGauge.top
                    anchors.horizontalCenter: leftGauge.horizontalCenter
                    // SỬA Ở ĐÂY: Đẩy icon sang TRÁI (số âm) để khớp với đỉnh cong
                    anchors.horizontalCenterOffset: -20
                    anchors.bottomMargin: 10
                    }

                // ----------------------------------------------

                // 2. Cụm Gauge PHẢI (Nhiên liệu)
                SideGauge {
                    id: rightGauge
                    gaugeSource: "qrc:/icons/right.svg"
                    anchors.right: parent.right
                    anchors.bottom: parent.bottom
                    anchors.rightMargin: 150
                    anchors.bottomMargin: 15
                }
                // Icon Status cho gauge PHẢI (Nhiệt độ)
                // Icon Status cho gauge PHẢI (Nhiên liệu)
                Image {
                    id: rightStatusIcon
                    source: "qrc:/icons/desal.svg" // Hình cây xăng
                    width: 30
                    height: 30
                    fillMode: Image.PreserveAspectFit
                    anchors.bottom: rightGauge.top
                    anchors.horizontalCenter: rightGauge.horizontalCenter
                    // SỬA Ở ĐÂY: Đẩy icon sang PHẢI (số dương) để khớp với đỉnh cong
                    anchors.horizontalCenterOffset: 60
                    anchors.bottomMargin: 10
                }
    }
}