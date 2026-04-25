import QtQuick
import QtQuick.Layouts

Window {
    id: root
    width: 1100
    height: 540
    visible: true
    title: qsTr("Vehicle Dashboard")
    property real uiScale: width / 1100

    Image {
        id: panelImg
        source: "img_Lab05/Panel.png"
        anchors.centerIn: parent
        width: parent.width * 0.78
        height: parent.height * 0.78
        fillMode: Image.PreserveAspectFit
        z: 0
    }

    Item {
        anchors.fill: panelImg
        z: 1

        Image {
            id: topBar
            source: "img_Lab05/TopBar.png"
            anchors.top: parent.top
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.topMargin: parent.height * 0.075
            width: parent.width * 0.52
            height: parent.height * 0.14
            fillMode: Image.PreserveAspectFit
            z: 5

            Row {
                spacing: 8
                anchors.verticalCenter: parent.verticalCenter
                anchors.left: parent.left
                anchors.leftMargin: parent.width * 0.12

                Image {
                    source: "img_Lab05/icons/cloud.svg"
                    width: 22
                    height: width
                    fillMode: Image.PreserveAspectFit
                }

                Text {
                    text: "12°C"
                    color: "#FFFFFF"
                    font.pixelSize: 15
                    font.weight: Font.Medium
                }
            }

            Text {
                text: "12:14 AM"
                color: "#FFFFFF"
                font.pixelSize: 15
                font.weight: Font.Medium
                anchors.verticalCenter: parent.verticalCenter
                anchors.right: parent.right
                anchors.rightMargin: parent.width * 0.12
            }
        }

        Image {
            id: bottomBar
            source: "img_Lab05/icons/bottom.png"
            width: parent.width * 0.48
            anchors.bottom: parent.bottom
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottomMargin: parent.height * 0.085
            fillMode: Image.PreserveAspectFit
            z: 5
        }

        Row {
            id: mainGauges
            anchors.centerIn: parent
            anchors.verticalCenterOffset: parent.height * 0.05
            spacing: parent.width * 0.015
            z: 2

            Item {
                id: rpmContainer
                width: panelImg.width * 0.34
                height: width

                Image {
                    id: rpmImg
                    anchors.fill: parent
                    source: "img_Lab05/Tacometer.png"
                    fillMode: Image.PreserveAspectFit
                    scale: 1.15
                    transformOrigin: Item.Center
                }

                Rectangle {
                    id: needleRpm
                    width: parent.width * 0.012
                    height: parent.height * 0.39
                    color: "#FF0000"
                    radius: width / 2
                    x: parent.width / 2 - width / 2
                    y: parent.height / 2 - height
                    transformOrigin: Item.Bottom
                    rotation: -120
                    z: 10
                }

                Rectangle {
                    id: hubRpm
                    width: parent.width * 0.085
                    height: width
                    radius: width / 2
                    anchors.centerIn: parent
                    color: "#222222"
                    z: 11
                    Rectangle {
                        anchors.centerIn: parent
                        width: parent.width * 0.45
                        height: width
                        radius: width / 2
                        color: "#BBBBBB"
                    }
                }
            }

            Rectangle {
                id: roadContainer
                width: panelImg.width * 0.22
                height: panelImg.height * 0.55
                color: "transparent"
                property real baseSize: width * 0.13
                scale: 1.55
                transformOrigin: Item.Center

                Image {
                    id: roadImg
                    source: "img_Lab05/icons/Road/road3.svg"
                    anchors.centerIn: parent
                    width: parent.width
                    height: parent.height
                    fillMode: Image.PreserveAspectFit
                }

                Row {
                    id: roadInfoTop
                    anchors.top: parent.top
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.topMargin: parent.height * 0.22
                    spacing: roadContainer.width * 0.08

                    Item {
                        width: roadContainer.baseSize
                        height: width
                        Image {
                            anchors.fill: parent
                            source: "img_Lab05/icons/Road/SpeedLimit.svg"
                        }
                        Text {
                            text: "90"
                            anchors.centerIn: parent
                            anchors.verticalCenterOffset: parent.height * 0.1
                            color: "black"
                            font.bold: true
                            font.pixelSize: roadContainer.baseSize * 0.42
                        }
                    }

                    Row {
                        spacing: 5
                        height: roadContainer.baseSize
                        Image {
                            source: "img_Lab05/icons/Road/mdi_turn-right-bold.svg"
                            width: roadContainer.baseSize * 0.75
                            height: width
                            anchors.verticalCenter: parent.verticalCenter
                        }
                        Text {
                            text: "372 m"
                            color: "white"
                            font.pixelSize: roadContainer.baseSize * 0.38
                            anchors.verticalCenter: parent.verticalCenter
                        }
                    }

                    Image {
                        source: "img_Lab05/icons/Road/mingcute_steering-wheel-fill.svg"
                        width: roadContainer.baseSize
                        height: width
                        anchors.verticalCenter: parent.verticalCenter
                    }
                }

                Image {
                    id: carSelf
                    source: "img_Lab05/icons/Road/car.png"
                    width: parent.width * 0.24
                    height: width
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.horizontalCenterOffset: parent.width * 0.05
                    anchors.bottom: parent.bottom
                    anchors.bottomMargin: parent.height * 0.30
                    fillMode: Image.PreserveAspectFit
                    z: 3
                }

                Image {
                    id: carFront
                    source: "img_Lab05/icons/Road/car.png"
                    width: parent.width * 0.14
                    height: width
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.horizontalCenterOffset: -parent.width * 0.04
                    anchors.bottom: parent.bottom
                    anchors.bottomMargin: parent.height * 0.54
                    fillMode: Image.PreserveAspectFit
                    opacity: 0.85
                    z: 2
                }

                Image {
                    id: mdi_map
                    source: "img_Lab05/icons/Road/mdi_map-marker-outline.svg"
                    width: parent.width * 0.055
                    height: width
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.horizontalCenterOffset: -parent.width * 0.28
                    anchors.bottom: parent.bottom
                    anchors.bottomMargin: parent.height * 0.28
                    fillMode: Image.PreserveAspectFit
                }

                Image {
                    id: mdi_clock
                    source: "img_Lab05/icons/Road/mdi_clock-time-four-outline.svg"
                    width: parent.width * 0.055
                    height: width
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.horizontalCenterOffset: parent.width * 0.28
                    anchors.bottom: parent.bottom
                    anchors.bottomMargin: parent.height * 0.28
                    fillMode: Image.PreserveAspectFit
                }
            }

            Item {
                id: speedContainer
                width: panelImg.width * 0.34
                height: width

                Image {
                    id: speedImg
                    anchors.fill: parent
                    source: "img_Lab05/Speedometer.png"
                    fillMode: Image.PreserveAspectFit
                    scale: 1.05
                }

                Rectangle {
                    id: needleSpeed
                    width: parent.width * 0.012
                    height: parent.height * 0.37
                    color: "#FF0000"
                    radius: width / 2
                    x: parent.width / 2 - width / 2
                    y: parent.height / 2 - height
                    transformOrigin: Item.Bottom
                    rotation: -120
                    z: 10
                }

                Rectangle {
                    id: hubSpeed
                    width: parent.width * 0.085
                    height: width
                    radius: width / 2
                    anchors.centerIn: parent
                    color: "#222222"
                    z: 11
                    Rectangle {
                        anchors.centerIn: parent
                        width: parent.width * 0.45
                        height: width
                        radius: width / 2
                        color: "#BBBBBB"
                    }
                }
            }
        }

        Image {
            id: vectorLeft
            source: "img_Lab05/icons/vector4.png"
            width: parent.width * 0.14
            height: parent.height * 0.58
            anchors.left: parent.left
            anchors.leftMargin: parent.width * 0.02
            anchors.verticalCenter: parent.verticalCenter
            anchors.verticalCenterOffset: parent.height * 0.20
            fillMode: Image.PreserveAspectFit
            z: 1
        }

        Image {
            id: vectorRight
            source: "img_Lab05/icons/vector3.png"
            width: parent.width * 0.14
            height: parent.height * 0.58
            anchors.right: parent.right
            anchors.rightMargin: parent.width * 0.032
            anchors.verticalCenter: parent.verticalCenter
            anchors.verticalCenterOffset: parent.height * 0.20
            fillMode: Image.PreserveAspectFit
            z: 1
        }

        Image {
            id: fuelIcon
            source: "img_Lab05/icons/feaul.svg"
            width: parent.width * 0.032
            height: width
            anchors.left: parent.left
            anchors.leftMargin: parent.width * 0.025
            anchors.verticalCenter: parent.verticalCenter
            anchors.verticalCenterOffset: parent.height * 0.035
            fillMode: Image.PreserveAspectFit
            z: 3
        }

        Image {
            id: desalIcon
            source: "img_Lab05/icons/desal.svg"
            width: parent.width * 0.032
            height: width
            anchors.right: parent.right
            anchors.rightMargin: parent.width * 0.038
            anchors.verticalCenter: parent.verticalCenter
            anchors.verticalCenterOffset: parent.height * 0.035
            fillMode: Image.PreserveAspectFit
            z: 3
        }

        Item {
            id: leftIconsGroup
            width: 180 * uiScale
            height: 250 * uiScale
            anchors.left: parent.left
            anchors.top: parent.top
            anchors.leftMargin: 25 * uiScale
            anchors.topMargin: 30 * uiScale

            Image { source: "img_Lab05/icons/icons-left/icon-park-solid_right-two.svg"; width: 22 * uiScale; height: width; x: 145 * uiScale; y: 15 * uiScale }
            Image { source: "img_Lab05/icons/icons-left/mdi_car-handbrake.svg"; width: 22 * uiScale; height: width; x: 115 * uiScale; y: 35 * uiScale }
            Image { source: "img_Lab05/icons/icons-left/mdi_car-battery.svg"; width: 22 * uiScale; height: width; x: 85 * uiScale; y: 55 * uiScale }
            Image { source: "img_Lab05/icons/icons-left/ph_engine-bold.svg"; width: 22 * uiScale; height: width; x: 50 * uiScale; y: 75 * uiScale }
            Image { source: "img_Lab05/icons/icons-left/mdi_oil.svg"; width: 22 * uiScale; height: width; x: 20 * uiScale; y: 105 * uiScale }
            Image { source: "img_Lab05/icons/icons-left/mdi_car-tire-alert.svg"; width: 22 * uiScale; height: width; x: 0 * uiScale; y: 140 * uiScale }
        }

        Item {
            id: rightIconsGroup
            width: 180 * uiScale
            height: 250 * uiScale
            anchors.right: parent.right
            anchors.top: parent.top
            anchors.rightMargin: 25 * uiScale
            anchors.topMargin: 30 * uiScale

            Image { source: "img_Lab05/icons/icons-right/icon-park-solid_right-two.svg"; width: 22 * uiScale; height: width; x: 10 * uiScale; y: 15 * uiScale }
            Image { source: "img_Lab05/icons/icons-right/mdi_seatbelt.svg"; width: 22 * uiScale; height: width; x: 40 * uiScale; y: 35 * uiScale }
            Image { source: "img_Lab05/icons/icons-right/mdi_car-brake-parking.svg"; width: 22 * uiScale; height: width; x: 75 * uiScale; y: 55 * uiScale }
            Image { source: "img_Lab05/icons/icons-right/mdi_car-light-dimmed.svg"; width: 22 * uiScale; height: width; x: 110 * uiScale; y: 75 * uiScale }
            Image { source: "img_Lab05/icons/icons-right/mdi_car-light-high.svg"; width: 22 * uiScale; height: width; x: 145 * uiScale; y: 105 * uiScale }
            Image { source: "img_Lab05/icons/icons-right/mdi_car-light-fog.svg"; width: 22 * uiScale; height: width; x: 165 * uiScale; y: 140 * uiScale }
        }
    }
}
