import QtQuick 2.15
import QtQuick.Window 2.15
import "Common"

Window {
    width: 1500
    height: 750
    visible: true
    title: qsTr("Dashboard")

    Item {
        id: container
        anchors.fill: parent

        Item {
            id: rootUI

            // kích thước gốc theo ảnh panel
            width: 4610
            height: 2026

            // scale để fit vào window (giữ tỉ lệ)
            scale: Math.min(container.width / width,
                            container.height / height)

            // căn giữa
            anchors.centerIn: parent

            Image {
                anchors.fill: parent
                source: "../img_Lab05/Panel.png"
                fillMode: Image.PreserveAspectFit
            }
            Image {
                id: speedometer
                source: "../img_Lab05/Speedometer.png"

                anchors.left: parent.left
                anchors.leftMargin: 300    // chỉnh khoảng cách từ mép trái

                anchors.verticalCenter: parent.verticalCenter
                anchors.verticalCenterOffset: 100   // âm = đẩy lên trên

                fillMode: Image.PreserveAspectFit
            }
            Image {
                id: tacometer
                source: "../img_Lab05/Tacometer.png"

                anchors.right: parent.right
                anchors.rightMargin: 300   // chỉnh khoảng cách từ mép phải

                anchors.verticalCenter: parent.verticalCenter
                anchors.verticalCenterOffset: 100   // giống bên trái để cân

                fillMode: Image.PreserveAspectFit
            }
            Image {
                id: topBar
                source: "../img_Lab05/Top Bar.png"

                anchors.top: parent.top
                anchors.horizontalCenter: parent.horizontalCenter

                fillMode: Image.PreserveAspectFit
            }
            Image {
                id: bottomBar
                source: "../img_Lab05/icons/bottom.png"

                anchors.bottom: parent.bottom
                anchors.horizontalCenter: parent.horizontalCenter

                fillMode: Image.PreserveAspectFit
            }
            Image {
                id: road
                source: "../img_Lab05/icons/Road/road2.png"

                anchors.centerIn: parent

                fillMode: Image.PreserveAspectFit
            }
            Image {
                source: "../img_Lab05/icons/icons-left/mdi_car-battery.svg"
                x: 950
                y: 200
            }
            Image {
                source: "../img_Lab05/icons/icons-left/mdi_car-tire-alert.svg"
                x: 790
                y: 308
            }

            Image {
                source: "../img_Lab05/icons/icons-left/mdi_oil.svg"
                x: 630
                y: 416
            }

            Image {
                source: "../img_Lab05/icons/icons-left/icon-park-solid_right-two.svg"
                x: 470
                y: 524
            }

            Image {
                source: "../img_Lab05/icons/icons-left/ph_engine-bold.svg"
                x: 310
                y: 632
            }
            Image {
                source: "../img_Lab05/icons/icons-left/mdi_car-handbrake.svg"
                x: 150
                y: 740
            }
            Image {
                source: "../img_Lab05/icons/icons-right/mdi_car-light-dimmed.svg"
                x: 3600
                y: 250
            }
            Image {
                source: "../img_Lab05/icons/icons-right/mdi_car-light-high.svg"
                x: 3750
                y: 356
            }

            Image {
                source: "../img_Lab05/icons/icons-right/mdi_car-brake-parking.svg"
                x: 3900
                y: 462
            }

            Image {
                source: "../img_Lab05/icons/icons-right/icon-park-solid_right-two.svg"
                x: 4050
                y: 568
            }

            Image {
                source: "../img_Lab05/icons/icons-right/mdi_seatbelt.svg"
                x: 4200
                y: 674
            }
            Image {
                source: "../img_Lab05/icons/icons-right/mdi_car-light-fog.svg"
                x: 4350
                y: 780
            }
            Image {
                source: "../img_Lab05/icons/desal.svg"
                x: 155
                y: 1000
            }
            Image {
                source: "../img_Lab05/icons/feaul.svg"
                x: 4330
                y: 993
            }
            Image {
                source: "../img_Lab05/icons/Road/SpeedLimit.svg"
                x: 1700
                y: 504
            }
            Image {
                source: "../img_Lab05/icons/Road/mdi_turn-right-bold.svg"
                x: 2067
                y: 510
            }
            Image {
                source: "../img_Lab05/icons/Road/mingcute_steering-wheel-fill.svg"
                x: 2700
                y: 507
            }

        }
    }
    Column {
        spacing: 20
        anchors.bottom: parent.bottom
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottomMargin: 40

        // ===== TACHO =====
        Row {
            spacing: 10

            Text { text: "Tacho"; color: "black" }

            QSlider {
                id: tachoSlider
                widthProgressBar: 400
                heightProgressBar: 20
                sizePoint: 30

                colorBackground: "#dcdcdc"
                colorTimeLine: "#5a8dee"
                colorPoint: "#f4a100"

                onPositionChanged: {
                    // scale từ slider -> góc quay kim
                    let percent = positionPoint / width
                    tachoNeedle.rotation = percent * 270 - 135
                }
            }
        }

        // ===== SPEED =====
        Row {
            spacing: 10

            Text { text: "Speed"; color: "black" }

            QSlider {
                id: speedSlider
                widthProgressBar: 400
                heightProgressBar: 20
                sizePoint: 30

                colorBackground: "#dcdcdc"
                colorTimeLine: "#5a8dee"
                colorPoint: "#f4a100"

                onPositionChanged: {
                    let percent = positionPoint / width
                    speedNeedle.rotation = percent * 270 - 135
                }
            }
        }
    }
}
