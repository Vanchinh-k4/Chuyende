import QtQuick 2.15
import QtQuick.Window 2.15
import "Common"

Window {
    width: 1500
    height: 1500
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
            QIndicator {
                            anchors.fill: speedometer
                            needleAngle: dashboardController.tachoAngle
                            needleColor: "#d93a3a"
                            pivotColor: "#707070"
                            needleWidth: speedometer.width * 0.018
                            needleLength: speedometer.width * 0.32
                        }
            Image {
                id: tacometer
                source: "qrc:/img_Lab05/Tacometer.png"

                anchors.right: parent.right
                anchors.rightMargin: 300   // chỉnh khoảng cách từ mép phải

                anchors.verticalCenter: parent.verticalCenter
                anchors.verticalCenterOffset: 100   // giống bên trái để cân

                fillMode: Image.PreserveAspectFit
            }
            QIndicator {
                            anchors.fill: tacometer
                            needleAngle: dashboardController.speedAngle
                            needleColor: "#d93a3a"
                            pivotColor: "#707070"
                            needleWidth: tacometer.width * 0.018
                            needleLength: tacometer.width * 0.32
                        }
            Image {
                id: topBar
                source: "qrc:/img_Lab05/Top Bar.png"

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
               // source: "../img_Lab05/icons/icons-left/mdi_car-battery.svg"
                x: 950
                y: 200
                source: dashboardController.batteryEnabled
                        ? "../img_Lab05/icons/icons-left-checked/mdi_car-battery.svg"
                        : "../img_Lab05/icons/icons-left/mdi_car-battery.svg"
            }
            Image {
                source: "../img_Lab05/icons/icons-left/mdi_car-tire-alert.svg"
                x: 790
                y: 308
            }

            Image {
                //source: "../img_Lab05/icons/icons-left/mdi_oil.svg"
                x: 630
                y: 416
                source: dashboardController.engineOilEnabled
                            ? "../img_Lab05/icons/icons-left-checked/mdi_oil.svg"
                            : "../img_Lab05/icons/icons-left/mdi_oil.svg"
            }

            Image {
                //source: "../img_Lab05/icons/icons-left/icon-park-solid_right-two.svg"
                x: 470
                y: 524
                source: dashboardController.turnLeftEnabled
                            ? "../img_Lab05/icons/icons-left-checked/icon-park-solid_right-two.svg"
                            : "../img_Lab05/icons/icons-left/icon-park-solid_right-two.svg"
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
                //source: "../img_Lab05/icons/icons-right/mdi_car-light-high.svg"
                x: 3750
                y: 356
                source: dashboardController.hiBeamEnabled
                        ? "../img_Lab05/icons/icons-right-checked/mdi_car-light-high.svg"
                        : "../img_Lab05/icons/icons-right/mdi_car-light-high.svg"
            }

            Image {
                source: "../img_Lab05/icons/icons-right/mdi_car-brake-parking.svg"
                x: 3900
                y: 462
            }

            Image {
               // source: "../img_Lab05/icons/icons-right/icon-park-solid_right-two.svg"
                x: 4050
                y: 568
                source: dashboardController.turnRightEnabled
                            ? "../img_Lab05/icons/icons-right-checked/icon-park-solid_right-two.svg"
                            : "../img_Lab05/icons/icons-right/icon-park-solid_right-two.svg"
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

        Item {
                    width: parent.width * 0.92
                    height: parent.height * 0.24
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.bottom: parent.bottom
                    anchors.bottomMargin: parent.height * 0.015
                    z: 20

                    Item {
                        width: parent.width * 0.47
                        height: parent.height * 0.38
                        anchors.left: parent.left
                        anchors.top: parent.top

                        Text {
                            text: "Speed"
                            color: "#232323"
                            font.pixelSize: 22
                            anchors.left: parent.left
                            anchors.top: parent.top
                        }

                        QSlider {
                            id: tachoSlider
                            width: parent.width
                            anchors.left: parent.left
                            anchors.bottom: parent.bottom
                            sliderValue: dashboardController.tachoValue
                            minimumValue: 0
                            maximumValue: 200
                            sizePoint: 24

                            onSliderDragged: dashboardController.setTachoFromSlider(value)
                        }
                    }

                    Item {
                        width: parent.width * 0.47
                        height: parent.height * 0.38
                        anchors.right: parent.right
                        anchors.top: parent.top

                        Text {
                            text: "Tacho"
                            color: "#232323"
                            font.pixelSize: 22
                            anchors.left: parent.left
                            anchors.top: parent.top
                        }

                        QSlider {
                            id: speedSlider
                            width: parent.width
                            anchors.left: parent.left
                            anchors.bottom: parent.bottom
                            sliderValue: dashboardController.speedValue
                            minimumValue: 0
                            maximumValue: 200
                            sizePoint: 24

                            onSliderDragged: dashboardController.setSpeedFromSlider(value)
                        }
                    }

                         Row {
                        width: parent.width
                        height: parent.height * 0.46
                        anchors.left: parent.left
                        anchors.bottom: parent.bottom
                        spacing: parent.width * 0.02

                        QButton {
                            width: (parent.width - parent.spacing * 4) / 5
                            height: parent.height
                            text: "Turn-Left"
                            checked: dashboardController.turnLeftEnabled
                            onClicked: dashboardController.toggleTurnLeft()
                        }

                        QButton {
                            width: (parent.width - parent.spacing * 4) / 5
                            height: parent.height
                            text: "Turn-Right"
                            checked: dashboardController.turnRightEnabled
                            onClicked: dashboardController.toggleTurnRight()
                        }
                        QButton {
                                            width: (parent.width - parent.spacing * 4) / 5
                                            height: parent.height
                                            text: "Hi-Beam"
                                            checked: dashboardController.hiBeamEnabled
                                            onClicked: dashboardController.toggleHiBeam()
                                        }

                                        QButton {
                                            width: (parent.width - parent.spacing * 4) / 5
                                            height: parent.height
                                            text: "Engine Oil"
                                            checked: dashboardController.engineOilEnabled
                                            onClicked: dashboardController.toggleEngineOil()
                                        }

                                        QButton {
                                            width: (parent.width - parent.spacing * 4) / 5
                                            height: parent.height
                                            text: "Battery"
                                            checked: dashboardController.batteryEnabled
                                            onClicked: dashboardController.toggleBattery()
                                        }
                                    }
                                }

    }

}
