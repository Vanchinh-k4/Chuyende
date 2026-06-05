import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import "./Common/"

Item {
    Rectangle {
        anchors.fill: parent

        Column {
            width: parent.width
            height: parent.height

            Item {
                width: parent.width
                height: parent.height * 0.8
                Image {
                    id: background
                    anchors.fill: parent
                    source: "qrc:/assets/img_Lab05/Panel.png"
                    fillMode: Image.Stretch
                }

                Row {
                    anchors.fill: parent
                    spacing: 0

                    Item {
                        id: leftItem
                        width: parent.width * 0.35
                        height: parent.height

                        Image {
                            id: tacometer
                            width: parent.width
                            height: parent.height
                            anchors.bottom: parent.bottom
                            anchors.left: parent.left
                            anchors.bottomMargin: -parent.height * 0.08
                            anchors.leftMargin: parent.width * 0.05
                            source: "qrc:/assets/img_Lab05/Tacometer.png"
                            fillMode: Image.PreserveAspectFit
                        }

                        QIndicator {
                            width: leftItem.width
                            height: leftItem.height
                            angle: controller.tachoAngle
                            needleColor: "red"
                            needleX: 0.56
                            needleY: 0.32
                        }

                        Image {
                            width: parent.width * 0.5
                            height: parent.height * 0.5
                            anchors.bottom: parent.bottom
                            anchors.left: parent.left
                            anchors.leftMargin: parent.width * 0.05
                            source: "qrc:/assets/img_Lab05/icons/left.svg"
                            fillMode: Image.PreserveAspectFit
                        }

                        Item {
                            width: parent.width * 0.5
                            height: parent.height * 0.25
                            anchors.bottom: parent.bottom
                            anchors.left: parent.left
                            anchors.leftMargin: parent.width * 0.05
                            clip: true

                            Image {
                                width: parent.width
                                height: parent.height * 2
                                anchors.bottom: parent.bottom
                                source: "qrc:/assets/img_Lab05/icons/Vector1.svg"
                                fillMode: Image.PreserveAspectFit
                            }
                        }

                        Image {
                            width: parent.width * 0.08
                            height: parent.height * 0.08
                            anchors.bottom: parent.bottom
                            anchors.left: parent.left
                            anchors.leftMargin: parent.width * 0.05
                            anchors.bottomMargin: parent.width * 0.6
                            source: "qrc:/assets/img_Lab05/icons/feaul.svg"
                            fillMode: Image.PreserveAspectFit
                        }

                        Image {
                            source: "qrc:/assets/img_Lab05/icons/icons-left/mdi_car-tire-alert.svg"
                            width: leftItem.width * 0.05
                            height: leftItem.height * 0.05
                            x: leftItem.width * 0.15 + 0 * leftItem.width * 0.1
                            y: leftItem.height * 0.3 + 0 * (-leftItem.height * 0.05)
                        }

                        Image {
                            source: "qrc:/assets/img_Lab05/icons/icons-left/mdi_oil.svg"
                            width: leftItem.width * 0.05
                            height: leftItem.height * 0.05
                            x: leftItem.width * 0.15 + 1 * leftItem.width * 0.1
                            y: leftItem.height * 0.3 + 1 * (-leftItem.height * 0.05)
                        }

                        Image {
                            source: "qrc:/assets/img_Lab05/icons/icons-left-checked/ph_engine-bold.svg"
                            width: leftItem.width * 0.05
                            height: leftItem.height * 0.05
                            x: leftItem.width * 0.15 + 2 * leftItem.width * 0.1
                            y: leftItem.height * 0.3 + 2 * (-leftItem.height * 0.05)
                            opacity: controller.engineOilBlink ? 1.0 : 0.3
                            Behavior on opacity {
                                NumberAnimation {
                                    duration: 100
                                }
                            }
                        }

                        Image {
                            source: "qrc:/assets/img_Lab05/icons/icons-left-checked/mdi_car-battery.svg"
                            width: leftItem.width * 0.05
                            height: leftItem.height * 0.05
                            x: leftItem.width * 0.15 + 3 * leftItem.width * 0.1
                            y: leftItem.height * 0.3 + 3 * (-leftItem.height * 0.05)
                            opacity: controller.batteryBlink ? 1.0 : 0.3
                            Behavior on opacity {
                                NumberAnimation {
                                    duration: 100
                                }
                            }
                        }

                        Image {
                            source: "qrc:/assets/img_Lab05/icons/icons-left/mdi_car-handbrake.svg"
                            width: leftItem.width * 0.05
                            height: leftItem.height * 0.05
                            x: leftItem.width * 0.15 + 4 * leftItem.width * 0.1
                            y: leftItem.height * 0.3 + 4 * (-leftItem.height * 0.05)
                        }

                        Image {
                            source: "qrc:/assets/img_Lab05/icons/icons-left-checked/icon-park-solid_right-two.svg"
                            width: leftItem.width * 0.05
                            height: leftItem.height * 0.05
                            x: leftItem.width * 0.15 + 5 * leftItem.width * 0.1
                            y: leftItem.height * 0.3 + 5 * (-leftItem.height * 0.05)
                            opacity: controller.turnLeftBlink ? 1.0 : 0.3
                            Behavior on opacity {
                                NumberAnimation {
                                    duration: 100
                                }
                            }
                        }
                    }

                    Item {
                        width: parent.width * 0.3
                        height: parent.height

                        Image {
                            width: parent.width
                            height: parent.height * 0.6
                            anchors.top: parent.top
                            anchors.left: parent.left
                            anchors.topMargin: parent.height * 0.3
                            source: "qrc:/assets/img_Lab05/icons/Road/road.png"
                        }

                        Row {
                            width: parent.width
                            height: parent.height * 0.08
                            anchors.top: parent.top
                            anchors.topMargin: parent.height * 0.2
                            anchors.left: parent.left

                            Item {
                                width: parent.width * 0.33
                                height: parent.height

                                Image {
                                    width: parent.width
                                    height: parent.height
                                    source: "qrc:/assets/img_Lab05/icons/Road/ss.svg"
                                    fillMode: Image.PreserveAspectFit
                                }

                                Text {
                                    text: "90"
                                    color: "black"
                                    font.pixelSize: 12
                                    font.bold: true
                                    font.family: "Arial"
                                    anchors.top: parent.top
                                    anchors.topMargin: parent.height * 0.45
                                    anchors.left: parent.left
                                    anchors.leftMargin: parent.width * 0.4
                                }
                            }

                            Row {
                                width: parent.width * 0.34
                                height: parent.height
                                Image {
                                    width: parent.width * 0.5
                                    height: parent.height
                                    source: "qrc:/assets/img_Lab05/icons/Road/mdi_turn-right-bold.svg"
                                    fillMode: Image.PreserveAspectFit
                                }

                                Column {
                                    width: parent.width * 0.5
                                    height: parent.height

                                    Text {
                                        width: parent.width
                                        height: parent.height * 0.5
                                        text: "372 m"
                                        color: "#fff"
                                        font.pixelSize: 16
                                        font.bold: true
                                        font.family: "Arial"
                                        anchors.left: parent.left
                                        anchors.leftMargin: parent.width * 0.2
                                    }

                                    Text {
                                        width: parent.width
                                        height: parent.height * 0.5
                                        text: "Enter St. Street and\ntake first right"
                                        color: "cyan"
                                        font.pixelSize: 4
                                        font.bold: true
                                        font.family: "Arial"
                                        anchors.left: parent.left
                                        anchors.leftMargin: parent.width * 0.2
                                    }
                                }
                            }

                            Image {
                                width: parent.width * 0.33
                                height: parent.height
                                source: "qrc:/assets/img_Lab05/icons/Road/mingcute_steering-wheel-fill.svg"
                                fillMode: Image.PreserveAspectFit
                            }
                        }

                        Image {
                            width: parent.width * 0.2
                            height: parent.height * 0.05
                            anchors.left: parent.left
                            anchors.top: parent.top
                            anchors.leftMargin: parent.width * 0.35
                            anchors.topMargin: parent.height * 0.45
                            source: "qrc:/assets/img_Lab05/icons/Road/car.png"
                            fillMode: Image.PreserveAspectFit
                        }

                        Image {
                            width: parent.width * 0.4
                            height: parent.height * 0.12
                            anchors.right: parent.right
                            anchors.bottom: parent.bottom
                            anchors.rightMargin: parent.width * 0.22
                            anchors.bottomMargin: parent.height * 0.23
                            source: "qrc:/assets/img_Lab05/icons/Road/car.png"
                            fillMode: Image.PreserveAspectFit
                        }

                        Row {
                            width: parent.width
                            height: parent.height * 0.03
                            anchors.bottom: parent.bottom
                            anchors.bottomMargin: parent.height * 0.15
                            anchors.left: parent.left

                            Item {
                                width: parent.width * 0.5
                                height: parent.height

                                Image {
                                    width: parent.width * 0.5
                                    height: parent.height
                                    source: "qrc:/assets/img_Lab05/icons/Road/mdi_map-marker-outline.svg"
                                    fillMode: Image.PreserveAspectFit
                                }

                                Text {
                                    text: "26 KM"
                                    color: "#fff"
                                    font.pixelSize: 12
                                    font.bold: true
                                    font.family: "Arial"
                                    width: parent.width * 0.5
                                    anchors.leftMargin: parent.width * 0.3
                                    anchors.left: parent.left
                                    anchors.bottom: parent.bottom
                                }
                            }

                            Item {
                                width: parent.width * 0.5
                                height: parent.height
                                anchors.rightMargin: -parent.width * 0.1
                                anchors.right: parent.right

                                Image {
                                    width: parent.width * 0.5
                                    height: parent.height
                                    source: "qrc:/assets/img_Lab05/icons/Road/mdi_clock-time-four-outline.svg"
                                    fillMode: Image.PreserveAspectFit
                                }

                                Text {
                                    text: "22 Min"
                                    color: "#fff"
                                    font.pixelSize: 12
                                    font.bold: true
                                    font.family: "Arial"
                                    width: parent.width * 0.5
                                    anchors.leftMargin: parent.width * 0.3
                                    anchors.left: parent.left
                                    anchors.bottom: parent.bottom
                                }
                            }
                        }
                    }

                    Item {
                        id: rightItem
                        width: parent.width * 0.35
                        height: parent.height

                        Image {
                            id: speedometer
                            width: parent.width
                            height: parent.height
                            anchors.bottom: parent.bottom
                            anchors.right: parent.right
                            anchors.bottomMargin: -parent.height * 0.08
                            anchors.rightMargin: parent.width * 0.05
                            source: "qrc:/assets/img_Lab05/Speedometer.png"
                            fillMode: Image.PreserveAspectFit
                        }

                        QIndicator {
                            width: rightItem.width
                            height: rightItem.height
                            angle: controller.speedAngle
                            needleColor: "red"
                            needleX: 0.45
                            needleY: 0.32
                        }

                        Image {
                            width: parent.width * 0.5
                            height: parent.height * 0.5
                            anchors.bottom: parent.bottom
                            anchors.right: parent.right
                            anchors.rightMargin: parent.width * 0.05
                            source: "qrc:/assets/img_Lab05/icons/right.svg"
                            fillMode: Image.PreserveAspectFit
                        }

                        Item {
                            width: parent.width * 0.5
                            height: parent.height * 0.25
                            anchors.bottom: parent.bottom
                            anchors.right: parent.right
                            anchors.rightMargin: parent.width * 0.05
                            clip: true

                            Image {
                                width: parent.width
                                height: parent.height * 2
                                anchors.bottom: parent.bottom
                                source: "qrc:/assets/img_Lab05/icons/Vector2.svg"
                                fillMode: Image.PreserveAspectFit
                            }
                        }

                        Image {
                            width: parent.width * 0.08
                            height: parent.height * 0.08
                            anchors.bottom: parent.bottom
                            anchors.right: parent.right
                            anchors.rightMargin: parent.width * 0.05
                            anchors.bottomMargin: parent.width * 0.6
                            source: "qrc:/assets/img_Lab05/icons/desal.svg"
                            fillMode: Image.PreserveAspectFit
                        }

                        Image {
                            source: "qrc:/assets/img_Lab05/icons/icons-right/mdi_car-light-fog.svg"
                            width: rightItem.width * 0.05
                            height: rightItem.height * 0.05
                            x: rightItem.width * 0.85 + 0 * (-rightItem.width * 0.1)
                            y: rightItem.height * 0.3 + 0 * (-rightItem.height * 0.05)
                        }

                        Image {
                            source: "qrc:/assets/img_Lab05/icons/icons-right-checked/mdi_car-light-high.svg"
                            width: rightItem.width * 0.05
                            height: rightItem.height * 0.05
                            x: rightItem.width * 0.85 + 1 * (-rightItem.width * 0.1)
                            y: rightItem.height * 0.3 + 1 * (-rightItem.height * 0.05)
                            opacity: controller.hiBeamBlink ? 1.0 : 0.3
                            Behavior on opacity {
                                NumberAnimation {
                                    duration: 100
                                }
                            }
                        }

                        Image {
                            source: "qrc:/assets/img_Lab05/icons/icons-right/mdi_car-light-dimmed.svg"
                            width: rightItem.width * 0.05
                            height: rightItem.height * 0.05
                            x: rightItem.width * 0.85 + 2 * (-rightItem.width * 0.1)
                            y: rightItem.height * 0.3 + 2 * (-rightItem.height * 0.05)
                        }

                        Image {
                            source: "qrc:/assets/img_Lab05/icons/icons-right/mdi_car-brake-parking.svg"
                            width: rightItem.width * 0.05
                            height: rightItem.height * 0.05
                            x: rightItem.width * 0.85 + 3 * (-rightItem.width * 0.1)
                            y: rightItem.height * 0.3 + 3 * (-rightItem.height * 0.05)
                        }

                        Image {
                            source: "qrc:/assets/img_Lab05/icons/icons-right/mdi_seatbelt.svg"
                            width: rightItem.width * 0.05
                            height: rightItem.height * 0.05
                            x: rightItem.width * 0.85 + 4 * (-rightItem.width * 0.1)
                            y: rightItem.height * 0.3 + 4 * (-rightItem.height * 0.05)
                        }

                        Image {
                            source: "qrc:/assets/img_Lab05/icons/icons-right-checked/icon-park-solid_right-two.svg"
                            width: rightItem.width * 0.05
                            height: rightItem.height * 0.05
                            x: rightItem.width * 0.85 + 5 * (-rightItem.width * 0.1)
                            y: rightItem.height * 0.3 + 5 * (-rightItem.height * 0.05)
                            opacity: controller.turnRightBlink ? 1.0 : 0.3
                            Behavior on opacity {
                                NumberAnimation {
                                    duration: 100
                                }
                            }
                        }
                    }
                }

                Item {
                    width: parent.width * 0.5
                    height: parent.height * 0.15
                    anchors.top: parent.top
                    anchors.horizontalCenter: parent.horizontalCenter

                    Image {
                        id: top_bar
                        width: parent.width
                        height: parent.height
                        source: "qrc:/assets/img_Lab05/Top_Bar.png"
                        fillMode: Image.PreserveAspectFit
                    }

                    Image {
                        id: cloud
                        width: parent.width * 0.2
                        height: parent.height * 0.2
                        anchors.verticalCenter: parent.verticalCenter
                        anchors.leftMargin: parent.width * 0.1
                        anchors.left: parent.left
                        source: "qrc:/assets/img_Lab05/icons/cloud.svg"
                        fillMode: Image.PreserveAspectFit
                    }

                    Text {
                        text: "12 C"
                        color: "#fff"
                        font.pixelSize: 16
                        font.bold: true
                        font.family: "Arial"
                        width: parent.width * 0.2
                        height: parent.height * 0.2
                        anchors.verticalCenter: parent.verticalCenter
                        anchors.leftMargin: parent.width * 0.25
                        anchors.left: parent.left
                    }

                    Text {
                        text: "12:14 AM"
                        color: "#fff"
                        font.pixelSize: 16
                        font.bold: true
                        font.family: "Arial"
                        width: parent.width * 0.2
                        height: parent.height * 0.2
                        anchors.verticalCenter: parent.verticalCenter
                        anchors.rightMargin: parent.width * 0.1
                        anchors.right: parent.right
                    }
                }

                Image {
                    id: bottom
                    width: parent.width
                    height: parent.height * 0.12
                    anchors.bottom: parent.bottom
                    anchors.horizontalCenter: parent.horizontalCenter
                    source: "qrc:/assets/img_Lab05/icons/bottom.png"
                    fillMode: Image.PreserveAspectFit
                }
            }

            Row {
                width: parent.width
                height: parent.height * 0.1

                Row {
                    width: parent.width * 0.5
                    height: parent.height

                    Text {
                        text: "Tacho"
                        color: "#000"
                        font.pixelSize: 16
                        font.bold: true
                        font.family: "Arial"
                        width: parent.width * 0.2
                        height: parent.height
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }

                    QSlider {
                        width: parent.width * 0.6
                        height: parent.height * 0.2
                        widthProgressBar: parent.width * 0.6
                        heightProgressBar: parent.height * 0.2
                        sizePoint: parent.height * 0.4
                        colorBackground: "#333333"
                        colorTimeLine: "#00BFFF"
                        colorPoint: "#999999"
                        anchors.horizontalCenter: parent.horizontalCenter
                        anchors.verticalCenter: parent.verticalCenter

                        onPositionChanged: {
                            let ratio = positionPoint / widthProgressBar;
                            let value = ratio * 8;
                            controller.setTachoValue(value);
                        }
                    }
                }

                Row {
                    width: parent.width * 0.5
                    height: parent.height

                    Text {
                        text: "Speed"
                        color: "#000"
                        font.pixelSize: 16
                        font.bold: true
                        font.family: "Arial"
                        width: parent.width * 0.2
                        height: parent.height
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }

                    QSlider {
                        width: parent.width * 0.6
                        height: parent.height * 0.2
                        widthProgressBar: parent.width * 0.6
                        heightProgressBar: parent.height * 0.2
                        sizePoint: parent.height * 0.4
                        colorBackground: "#333333"
                        colorTimeLine: "#00BFFF"
                        colorPoint: "#999999"
                        anchors.horizontalCenter: parent.horizontalCenter
                        anchors.verticalCenter: parent.verticalCenter

                        onPositionChanged: {
                            let ratio = positionPoint / widthProgressBar;
                            controller.setSpeedValue(ratio * 220);
                        }
                    }
                }
            }

            RowLayout {
                anchors.left: parent.left
                anchors.right: parent.right
                anchors.leftMargin: parent.width * 0.05
                anchors.rightMargin: parent.width * 0.05
                height: parent.height * 0.1
                spacing: parent.width * 0.05

                QButton {
                    text: "Turn-left"
                    Layout.fillWidth: true
                    Layout.preferredHeight: parent.height * 0.6
                    isOn: controller.turnLeftBlink
                    onClicked: controller.toggleTurnLeft()
                }
                QButton {
                    text: "Turn-right"
                    Layout.fillWidth: true
                    Layout.preferredHeight: parent.height * 0.6
                    isOn: controller.turnRightBlink
                    onClicked: controller.toggleTurnRight()
                }
                QButton {
                    text: "Hi-Beam"
                    Layout.fillWidth: true
                    Layout.preferredHeight: parent.height * 0.6
                    isOn: controller.hiBeamBlink
                    onClicked: controller.toggleHiBeam()
                }
                QButton {
                    text: "Engine Oil"
                    Layout.fillWidth: true
                    Layout.preferredHeight: parent.height * 0.6
                    isOn: controller.engineOilBlink
                    onClicked: controller.toggleEngineOil()
                }
                QButton {
                    text: "Battery"
                    Layout.fillWidth: true
                    Layout.preferredHeight: parent.height * 0.6
                    isOn: controller.batteryBlink
                    onClicked: controller.toggleBattery()
                }
            }
        }
    }
}
