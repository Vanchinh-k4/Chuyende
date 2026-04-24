import QtQuick
import QtQuick.Window

Window {
    id: root
    width: 1280
    height: 640
    visible: true
    title: qsTr("Lab05 - Car Dashboard")
    color: "#050A17"

    readonly property real panelRatio: 4610 / 2026
    readonly property var leftWarningIcons: [
        { src: "qrc:/img_Lab05/icons/icons-left/icon-park-solid_right-two.svg", x: 0.78, y: 0.00 },
        { src: "qrc:/img_Lab05/icons/icons-left/mdi_car-handbrake.svg", x: 0.62, y: 0.11 },
        { src: "qrc:/img_Lab05/icons/icons-left/mdi_car-battery.svg", x: 0.42, y: 0.24 },
        { src: "qrc:/img_Lab05/icons/icons-left/ph_engine-bold.svg", x: 0.24, y: 0.37 },
        { src: "qrc:/img_Lab05/icons/icons-left-checked/mdi_oil.svg", x: 0.06, y: 0.52 },
        { src: "qrc:/img_Lab05/icons/icons-left/mdi_car-tire-alert.svg", x: 0.00, y: 0.68 }
    ]
    readonly property var rightWarningIcons: [
        { src: "qrc:/img_Lab05/icons/icons-right-checked/icon-park-solid_right-two.svg", x: 0.00, y: 0.00 },
        { src: "qrc:/img_Lab05/icons/icons-right/mdi_seatbelt.svg", x: 0.16, y: 0.11 },
        { src: "qrc:/img_Lab05/icons/icons-right/mdi_car-brake-parking.svg", x: 0.35, y: 0.24 },
        { src: "qrc:/img_Lab05/icons/icons-right/mdi_car-light-dimmed.svg", x: 0.54, y: 0.37 },
        { src: "qrc:/img_Lab05/icons/icons-right-checked/mdi_car-light-high.svg", x: 0.70, y: 0.52 },
        { src: "qrc:/img_Lab05/icons/icons-right/mdi_car-light-fog.svg", x: 0.80, y: 0.68 }
    ]

    Rectangle {
        anchors.fill: parent
        color: "#040915"
    }

    Image {
        anchors.fill: parent
        source: "qrc:/img_Lab05/shade.png"
        fillMode: Image.PreserveAspectCrop
        opacity: 0.9
    }

    Item {
        id: dashboard
        anchors.centerIn: parent
        width: Math.min(parent.width * 0.94, parent.height * panelRatio * 0.92)
        height: width / panelRatio

        Image {
            anchors.fill: parent
            source: "qrc:/img_Lab05/Panel.png"
            fillMode: Image.PreserveAspectFit
            smooth: true
            mipmap: true
        }

        Item {
            id: topBarWrap
            width: dashboard.width * 0.54
            height: width * (375 / 2027)
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: parent.top
            anchors.topMargin: parent.height * 0.07

            Image {
                anchors.fill: parent
                source: "qrc:/img_Lab05/Top%20Bar.png"
                fillMode: Image.PreserveAspectFit
                smooth: true
            }

            Row {
                spacing: topBarWrap.width * 0.015
                anchors.left: parent.left
                anchors.leftMargin: topBarWrap.width * 0.15
                anchors.verticalCenter: parent.verticalCenter

                Image {
                    source: "qrc:/img_Lab05/icons/cloud.svg"
                    width: topBarWrap.height * 0.32
                    height: width
                    fillMode: Image.PreserveAspectFit
                }

                Text {
                    text: "12 \u00B0C"
                    color: "#ECF2FF"
                    font.pixelSize: topBarWrap.height * 0.22
                    font.bold: true
                }
            }

            Text {
                text: "12:14 AM"
                anchors.right: parent.right
                anchors.rightMargin: topBarWrap.width * 0.15
                anchors.verticalCenter: parent.verticalCenter
                color: "#ECF2FF"
                font.pixelSize: topBarWrap.height * 0.22
                font.bold: true
            }
        }

        Item {
            id: leftGauge
            width: dashboard.width * 0.35
            height: width
            anchors.left: parent.left
            anchors.leftMargin: dashboard.width * 0.03
            anchors.verticalCenter: parent.verticalCenter
            anchors.verticalCenterOffset: dashboard.height * 0.12

            Image {
                anchors.fill: parent
                source: "qrc:/img_Lab05/Tacometer.png"
                fillMode: Image.PreserveAspectFit
                smooth: true
            }

            Rectangle {
                id: leftNeedle
                width: leftGauge.width * 0.012
                height: leftGauge.height * 0.41
                radius: width / 2
                color: "#F0302C"
                x: leftGauge.width * 0.5 - width / 2
                y: leftGauge.height * 0.5 - height + leftGauge.height * 0.03
                transformOrigin: Item.Bottom
                rotation: -62
                z: 2
            }

            Rectangle {
                width: leftGauge.width * 0.08
                height: width
                radius: width / 2
                anchors.centerIn: parent
                color: "#1B2436"
                z: 3

                Rectangle {
                    anchors.centerIn: parent
                    width: parent.width * 0.5
                    height: width
                    radius: width / 2
                    color: "#A7B5D0"
                }
            }
        }

        Item {
            id: rightGauge
            width: dashboard.width * 0.35
            height: width
            anchors.right: parent.right
            anchors.rightMargin: dashboard.width * 0.03
            anchors.verticalCenter: parent.verticalCenter
            anchors.verticalCenterOffset: dashboard.height * 0.12

            Image {
                anchors.fill: parent
                source: "qrc:/img_Lab05/Speedometer.png"
                fillMode: Image.PreserveAspectFit
                smooth: true
            }

            Rectangle {
                id: rightNeedle
                width: rightGauge.width * 0.012
                height: rightGauge.height * 0.40
                radius: width / 2
                color: "#F0302C"
                x: rightGauge.width * 0.5 - width / 2
                y: rightGauge.height * 0.5 - height + rightGauge.height * 0.03
                transformOrigin: Item.Bottom
                rotation: -58
                z: 2
            }

            Rectangle {
                width: rightGauge.width * 0.08
                height: width
                radius: width / 2
                anchors.centerIn: parent
                color: "#1B2436"
                z: 3

                Rectangle {
                    anchors.centerIn: parent
                    width: parent.width * 0.5
                    height: width
                    radius: width / 2
                    color: "#A7B5D0"
                }
            }
        }

        Item {
            id: roadPanel
            width: dashboard.width * 0.23
            height: dashboard.height * 0.60
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.verticalCenter: parent.verticalCenter
            anchors.verticalCenterOffset: dashboard.height * 0.11
            z: 2

            Image {
                anchors.fill: parent
                source: "qrc:/img_Lab05/icons/Road/road2.png"
                fillMode: Image.PreserveAspectFit
                smooth: true
            }

            Row {
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.top: parent.top
                anchors.topMargin: parent.height * 0.10
                spacing: parent.width * 0.06

                Item {
                    width: roadPanel.width * 0.17
                    height: width

                    Image {
                        anchors.fill: parent
                        source: "qrc:/img_Lab05/icons/Road/SpeedLimit.svg"
                        fillMode: Image.PreserveAspectFit
                    }

                    Text {
                        text: "90"
                        anchors.horizontalCenter: parent.horizontalCenter
                        anchors.bottom: parent.bottom
                        anchors.bottomMargin: parent.height * 0.06
                        color: "#090C14"
                        font.bold: true
                        font.pixelSize: parent.height * 0.42
                    }
                }

                Row {
                    spacing: roadPanel.width * 0.02

                    Image {
                        source: "qrc:/img_Lab05/icons/Road/mdi_turn-right-bold.svg"
                        width: roadPanel.width * 0.10
                        height: width
                        anchors.verticalCenter: parent.verticalCenter
                        fillMode: Image.PreserveAspectFit
                    }

                    Column {
                        spacing: roadPanel.height * 0.005
                        anchors.verticalCenter: parent.verticalCenter

                        Text {
                            text: "372 m"
                            color: "#ECF2FF"
                            font.bold: true
                            font.pixelSize: roadPanel.width * 0.09
                        }

                        Text {
                            text: "Enter St, Street and"
                            color: "#18B8FF"
                            font.pixelSize: roadPanel.width * 0.03
                        }

                        Text {
                            text: "take first right"
                            color: "#18B8FF"
                            font.pixelSize: roadPanel.width * 0.03
                        }
                    }
                }

                Image {
                    source: "qrc:/img_Lab05/icons/Road/mingcute_steering-wheel-fill.svg"
                    width: roadPanel.width * 0.12
                    height: width
                    fillMode: Image.PreserveAspectFit
                }
            }

            Image {
                id: frontCar
                source: "qrc:/img_Lab05/icons/Road/car.png"
                width: roadPanel.width * 0.14
                height: width
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.horizontalCenterOffset: -roadPanel.width * 0.02
                anchors.bottom: parent.bottom
                anchors.bottomMargin: parent.height * 0.50
                fillMode: Image.PreserveAspectFit
                smooth: true
                z: 2
            }

            Image {
                id: selfCarShadow
                source: "qrc:/img_Lab05/SportCarFloorShadow.png"
                width: roadPanel.width * 0.12
                height: width
                anchors.horizontalCenter: selfCar.horizontalCenter
                anchors.bottom: selfCar.bottom
                anchors.bottomMargin: selfCar.height * 0.02
                opacity: 0.5
                z: 2
            }

            Image {
                id: selfCar
                source: "qrc:/img_Lab05/icons/Road/car.png"
                width: roadPanel.width * 0.26
                height: width
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.horizontalCenterOffset: roadPanel.width * 0.08
                anchors.bottom: parent.bottom
                anchors.bottomMargin: parent.height * 0.08
                fillMode: Image.PreserveAspectFit
                smooth: true
                z: 3
            }

            Row {
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.bottom: parent.bottom
                anchors.bottomMargin: parent.height * 0.03
                spacing: roadPanel.width * 0.10

                Row {
                    spacing: roadPanel.width * 0.012

                    Image {
                        source: "qrc:/img_Lab05/icons/Road/mdi_map-marker-outline.svg"
                        width: roadPanel.width * 0.045
                        height: width
                        fillMode: Image.PreserveAspectFit
                    }

                    Text {
                        text: "26 KM"
                        color: "#ECF2FF"
                        font.pixelSize: roadPanel.width * 0.06
                        font.bold: true
                    }
                }

                Row {
                    spacing: roadPanel.width * 0.012

                    Image {
                        source: "qrc:/img_Lab05/icons/Road/mdi_clock-time-four-outline.svg"
                        width: roadPanel.width * 0.045
                        height: width
                        fillMode: Image.PreserveAspectFit
                    }

                    Text {
                        text: "22 Min"
                        color: "#ECF2FF"
                        font.pixelSize: roadPanel.width * 0.06
                        font.bold: true
                    }
                }
            }
        }

        Item {
            id: bottomBarWrap
            width: dashboard.width * 0.53
            height: width * (270 / 2025)
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottom: parent.bottom
            anchors.bottomMargin: dashboard.height * 0.02
            z: 1

            Image {
                anchors.fill: parent
                source: "qrc:/img_Lab05/icons/bottom.png"
                fillMode: Image.PreserveAspectFit
                smooth: true
            }
        }

        Image {
            source: "qrc:/img_Lab05/icons/Vector%201.png"
            width: dashboard.width * 0.12
            height: width
            anchors.left: parent.left
            anchors.leftMargin: dashboard.width * 0.018
            anchors.bottom: parent.bottom
            anchors.bottomMargin: dashboard.height * 0.04
            fillMode: Image.PreserveAspectFit
        }

        Image {
            source: "qrc:/img_Lab05/icons/Vector%202.png"
            width: dashboard.width * 0.12
            height: width
            anchors.right: parent.right
            anchors.rightMargin: dashboard.width * 0.018
            anchors.bottom: parent.bottom
            anchors.bottomMargin: dashboard.height * 0.04
            fillMode: Image.PreserveAspectFit
        }

        Image {
            source: "qrc:/img_Lab05/icons/left.svg"
            width: dashboard.width * 0.055
            height: dashboard.height * 0.36
            anchors.left: parent.left
            anchors.leftMargin: dashboard.width * 0.006
            anchors.verticalCenter: parent.verticalCenter
            anchors.verticalCenterOffset: dashboard.height * 0.22
            fillMode: Image.PreserveAspectFit
        }

        Image {
            source: "qrc:/img_Lab05/icons/right.svg"
            width: dashboard.width * 0.055
            height: dashboard.height * 0.36
            anchors.right: parent.right
            anchors.rightMargin: dashboard.width * 0.006
            anchors.verticalCenter: parent.verticalCenter
            anchors.verticalCenterOffset: dashboard.height * 0.22
            fillMode: Image.PreserveAspectFit
        }

        Image {
            source: "qrc:/img_Lab05/icons/feaul.svg"
            width: dashboard.width * 0.026
            height: width
            anchors.left: parent.left
            anchors.leftMargin: dashboard.width * 0.015
            anchors.verticalCenter: parent.verticalCenter
            anchors.verticalCenterOffset: dashboard.height * 0.05
            fillMode: Image.PreserveAspectFit
        }

        Image {
            source: "qrc:/img_Lab05/icons/desal.svg"
            width: dashboard.width * 0.026
            height: width
            anchors.right: parent.right
            anchors.rightMargin: dashboard.width * 0.015
            anchors.verticalCenter: parent.verticalCenter
            anchors.verticalCenterOffset: dashboard.height * 0.05
            fillMode: Image.PreserveAspectFit
        }

        Item {
            id: leftWarnings
            width: dashboard.width * 0.22
            height: dashboard.height * 0.33
            anchors.left: parent.left
            anchors.leftMargin: dashboard.width * 0.02
            anchors.top: parent.top
            anchors.topMargin: dashboard.height * 0.08

            Repeater {
                model: leftWarningIcons
                delegate: Image {
                    required property var modelData
                    source: modelData.src
                    width: leftWarnings.width * 0.12
                    height: width
                    x: modelData.x * leftWarnings.width
                    y: modelData.y * leftWarnings.height
                    fillMode: Image.PreserveAspectFit
                }
            }
        }

        Item {
            id: rightWarnings
            width: dashboard.width * 0.22
            height: dashboard.height * 0.33
            anchors.right: parent.right
            anchors.rightMargin: dashboard.width * 0.02
            anchors.top: parent.top
            anchors.topMargin: dashboard.height * 0.08

            Repeater {
                model: rightWarningIcons
                delegate: Image {
                    required property var modelData
                    source: modelData.src
                    width: rightWarnings.width * 0.12
                    height: width
                    x: modelData.x * rightWarnings.width
                    y: modelData.y * rightWarnings.height
                    fillMode: Image.PreserveAspectFit
                }
            }
        }

        SequentialAnimation {
            running: true
            loops: Animation.Infinite
            NumberAnimation {
                target: leftNeedle
                property: "rotation"
                from: -62
                to: 15
                duration: 2800
                easing.type: Easing.InOutQuad
            }
            NumberAnimation {
                target: leftNeedle
                property: "rotation"
                from: 15
                to: -48
                duration: 2400
                easing.type: Easing.InOutQuad
            }
        }

        SequentialAnimation {
            running: true
            loops: Animation.Infinite
            NumberAnimation {
                target: rightNeedle
                property: "rotation"
                from: -58
                to: 8
                duration: 3000
                easing.type: Easing.InOutQuad
            }
            NumberAnimation {
                target: rightNeedle
                property: "rotation"
                from: 8
                to: -44
                duration: 2200
                easing.type: Easing.InOutQuad
            }
        }
    }
}
