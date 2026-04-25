import QtQuick 2.15
import QtQuick.Window 2.15
import QtGraphicalEffects 1.15
import "Common"

 Window {
    width: 1100
    height: 540
    maximumWidth: 1100
    maximumHeight: 540
    minimumWidth: 1100
    minimumHeight: 540
    visible: true
    title: qsTr("Dashboard")
    property real uiScale: width / 1100
    property real sideGradientSplit: 0.1
    property bool blinkFlag: false

    Timer {
        id: blinkTimer
        interval: 500
        running: dashboardController.leftTurnState || dashboardController.rightTurnState
        repeat: true
        onTriggered: blinkFlag = !blinkFlag
    }

    // Panel
    Image {
        id: panelImg
        source: "img_Lab05/Panel.png"
        anchors.centerIn: parent
        anchors.verticalCenterOffset: -15 // Kéo panel lên một chút để nhường chỗ cho phía dưới
        width: parent.width * 0.75
        height: parent.height * 0.75
        fillMode: Image.PreserveAspectFit
    }

     // UI on panel
    Item {
        anchors.fill: panelImg
        z: 1

        Image {
            id: topBar
            source: "img_Lab05/Top Bar.png"

            anchors.top: parent.top
            anchors.horizontalCenter: parent.horizontalCenter

            anchors.topMargin: parent.height * 0.08   

            width: parent.width * 0.6
            height: parent.height * 0.15

            fillMode: Image.PreserveAspectFit
            z: 3

            Item {
                id: topBarOverlay
                width: parent.paintedWidth
                height: parent.paintedHeight
                anchors.centerIn: parent
                z: 10

                Row {
                    spacing: 6
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.left: parent.left
                    anchors.leftMargin: 65

                    Image {
                        source: "img_Lab05/icons/cloud.svg"
                        width: 20
                        height: width
                        fillMode: Image.PreserveAspectFit
                    }

                    Text {
                        text: "12°C"
                        color: "white"
                        font.pixelSize: 14
                    }
                }

                Text {
                    text: "12:14 AM"
                    color: "white"
                    font.pixelSize: 14

                    anchors.verticalCenter: parent.verticalCenter
                    anchors.right: parent.right
                    anchors.rightMargin: 65
                }
            }
        }




        Image {
            id: bottomBar
            source: "img_Lab05/icons/bottom.png"

            width: panelImg.width * 0.5

            anchors.bottom: parent.bottom
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottomMargin: parent.height * 0.08

            fillMode: Image.PreserveAspectFit
            z: 3
        }

        Row {
            anchors.centerIn: parent
            anchors.verticalCenterOffset: panelImg.height * 0.06
            spacing: panelImg.width * 0.02

            // // Left clock
            // Image {
            //     id: rpmImg
            //     source: "img_Lab05/Tacometer.png"

            //     width: panelImg.width * 0.35
            //     height: width
            //     fillMode: Image.PreserveAspectFit

            //     scale: 1.12
            //     transformOrigin: Item.Center
            // }


            // ===== Container để overlay =====
            Item {
                width: panelImg.width * 0.35
                height: width

                // ===== Mặt đồng hồ =====
                Image {
                    id: rpmImg
                    anchors.fill: parent
                    source: "img_Lab05/Tacometer.png"
                    fillMode: Image.PreserveAspectFit

                    scale: 1.12
                    transformOrigin: Item.Center
                }

                // ===== Cây kim =====
                QIndicator {
                    id: needle
                    widthIndicator: parent.width * 0.01
                    heightIndicator: parent.height * 0.40
                    colorIndicator: "red"
                    x: parent.width / 2 - widthIndicator / 2
                    y: parent.height / 2 - heightIndicator
                    angleIndicator: dashboardController.tachoAngle
                    z: 2
                }

                // ===== Trục tròn (nam châm) =====
                Rectangle {
                    width: parent.width * 0.08
                    height: width
                    radius: width / 2

                    anchors.centerIn: parent
                    color: "#333"
                    z: 2

                    Rectangle {
                        anchors.centerIn: parent
                        width: parent.width * 0.5
                        height: width
                        radius: width / 2
                        color: "#aaa"
                    }
                }
            }

            // CenterRoad
            Rectangle {
                id: roadContainer
                width: panelImg.width * 0.2
                height: panelImg.height * 0.6
                color: "transparent"
                property real baseSize: width * 0.12 

                scale: 1.6   // Zoom without change layout
                transformOrigin: Item.Center

                // Road
                Image {
                    id: roadImg
                    source: "img_Lab05/icons/Road/road3.svg"
                    anchors.centerIn: parent
                    width: parent.width
                    height: parent.height
                    fillMode: Image.PreserveAspectFit
                }


                // ===== limitSpeed (TOP) =====
                Row {
                    id: topRow

                    anchors.top: parent.top
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.topMargin: parent.height * 0.25

                    spacing: roadContainer.width * 0.1   //dùng container ngoài

                    // ===== LEFT: limitSpeed =====
                    Item {
                        width: roadContainer.baseSize
                        height: width

                        Image {
                            anchors.fill: parent
                            source: "img_Lab05/icons/Road/SpeedLimit.svg"
                        }

                        Text {
                            text: "90"
                            anchors.horizontalCenter: parent.horizontalCenter
                            anchors.bottom: parent.bottom

                            color: "black"
                            font.bold: true
                            font.pixelSize: roadContainer.baseSize * 0.45
                        }
                    }

                    // ===== CENTER: turn + text =====
                    Row {
                        spacing: 6
                        height: roadContainer.baseSize

                        Image {
                            source: "img_Lab05/icons/Road/mdi_turn-right-bold.svg"
                            width: roadContainer.baseSize * 0.7
                            height: width
                        }

                        Text {
                            text: "372 m"
                            color: "white"
                            font.pixelSize: roadContainer.baseSize * 0.40
                            anchors.verticalCenter: parent.verticalCenter
                        }
                    }

                    // ===== RIGHT: steering =====
                    Image {
                        source: "img_Lab05/icons/Road/mingcute_steering-wheel-fill.svg"
                        width: roadContainer.baseSize
                        height: width
                    }
                }


                // Our Car
                Image {
                    id: carSelf
                    source: "img_Lab05/icons/Road/car.png"

                    width: parent.width * 0.22
                    height: width

                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.horizontalCenterOffset: parent.width * 0.06   //Increase to change right side

                    anchors.bottom: parent.bottom
                    anchors.bottomMargin: parent.height * 0.32

                    fillMode: Image.PreserveAspectFit
                    z: 2
                }

                // Other car
                Image {
                    id: carFront
                    source: "img_Lab05/icons/Road/car.png"

                    width: parent.width * 0.12
                    height: width

                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.horizontalCenterOffset: -parent.width * 0.05   // Increase to change left side

                    anchors.bottom: parent.bottom
                    anchors.bottomMargin: parent.height * 0.56

                    fillMode: Image.PreserveAspectFit
                    opacity: 0.9
                    z: 2
                 }

                // mdi_map
                Image {
                    id: mdi_map
                    source: "img_Lab05/icons/Road/mdi_map-marker-outline.svg"

                    width: parent.width * 0.05
                    height: width

                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.horizontalCenterOffset: -parent.width * 0.26   // Increase to change right side

                    anchors.bottom: parent.bottom
                    anchors.bottomMargin: parent.height * 0.27

                    fillMode: Image.PreserveAspectFit
                    z: 2
                }

                // mdi_clock
                Image {
                    id: mdi_clock
                    source: "img_Lab05/icons/Road/mdi_clock-time-four-outline.svg"

                    width: parent.width * 0.05
                    height: width

                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.horizontalCenterOffset: parent.width * 0.26   // Increase to change right side

                    anchors.bottom: parent.bottom
                    anchors.bottomMargin: parent.height * 0.27

                    fillMode: Image.PreserveAspectFit
                    z: 2
                }

          }


            // rightClock
            Item {
                id: speedContainer
                width: panelImg.width * 0.35
                height: width
                anchors.rightMargin: panelImg.width * 0.05

                Image {
                    id: speedImg
                    anchors.fill: parent
                    source: "img_Lab05/Speedometer.png"
                    fillMode: Image.PreserveAspectFit
                }

                QIndicator {
                    id: needle1
                    widthIndicator: parent.width * 0.01
                    heightIndicator: parent.height * 0.38
                    colorIndicator: "red"
                    x: parent.width / 2 - widthIndicator / 2
                    y: parent.height / 2 - heightIndicator
                    angleIndicator: dashboardController.speedAngle
                    z: 2
                }

                Rectangle {
                    width: parent.width * 0.08
                    height: width
                    radius: width / 2
                    anchors.centerIn: parent
                    color: "#333"
                    z: 3

                    Rectangle {
                        anchors.centerIn: parent
                        width: parent.width * 0.5
                        height: width
                        radius: width / 2
                        color: "#aaa"
                    }
                }
            }
        }

        // vectorLeft
        Item {
            id: vectorLeft

            width: parent.width * 0.15
            height: parent.height * 0.6

            anchors.left: parent.left
            anchors.verticalCenter: parent.verticalCenter
            anchors.verticalCenterOffset: parent.height * 0.22

            anchors.leftMargin: parent.width * 0.025
            z: 2

            Image {
                id: vectorLeftMask
                anchors.fill: parent
                source: "img_Lab05/icons/Vector 1.png"
                fillMode: Image.PreserveAspectFit
                visible: false
            }

            LinearGradient {
                id: vectorLeftGradient
                anchors.fill: parent
                start: Qt.point(0, height / 2)
                end: Qt.point(width, height / 2)
                gradient: Gradient {
                    GradientStop { position: 0.0; color: "#FFFFFF" }
                    GradientStop { position: sideGradientSplit; color: "#FFFFFF" }
                    GradientStop { position: 1.0; color: "#00FF00" }
                }
                visible: false
            }

            OpacityMask {
                anchors.fill: parent
                source: vectorLeftGradient
                maskSource: vectorLeftMask
            }
        }

        // feaulLeft
        Image {
            id: feaulLeft
            source: "img_Lab05/icons/feaul.svg"
            width: parent.width * 0.03
            height: width
            anchors.left: parent.left
            anchors.verticalCenter: parent.verticalCenter
            anchors.verticalCenterOffset: parent.height * 0.04

            anchors.leftMargin: parent.width * 0.02

            fillMode: Image.PreserveAspectFit
            z: 2
        }


        //leftIcons
        Item {
            id: leftIcons

            width: 200 * uiScale
            height: parent.height

            x: 20 * uiScale
            y: 20 * uiScale



            Image {
                id: leftTurnIcon
                source: (dashboardController.leftTurnState && blinkFlag) 
                        ? "img_Lab05/icons/icons-left-checked/icon-park-solid_right-two.svg" 
                        : "img_Lab05/icons/icons-left/icon-park-solid_right-two.svg"
                width: 22 * uiScale
                height: width
                x: 160 * uiScale
                y: 30
                
            }


            Image {
                source: "img_Lab05/icons/icons-left/mdi_car-handbrake.svg"
                width: 22 * uiScale
                height: width
                x: 130 * uiScale
                y: 45 * uiScale
            }


            Image {
                source: dashboardController.batteryState
                        ? "img_Lab05/icons/icons-left-checked/mdi_car-battery.svg"
                        : "img_Lab05/icons/icons-left/mdi_car-battery.svg"
                width: 22 * uiScale
                height: width
                x: 90 * uiScale
                y: 60 * uiScale
            }


            Image {
                source: dashboardController.engineState
                        ? "img_Lab05/icons/icons-left-checked/ph_engine-bold.svg"
                        : "img_Lab05/icons/icons-left/ph_engine-bold.svg"
                width: 22 * uiScale
                height: width
                x: 55 * uiScale
                y: 75 * uiScale
            }


            Image {
                source: "img_Lab05/icons/icons-left/mdi_oil.svg"
                width: 22 * uiScale
                height: width
                x: 20 * uiScale
                y: 100 * uiScale
            }


            Image {
                source: "img_Lab05/icons/icons-left/mdi_car-tire-alert.svg"
                width: 22 * uiScale
                height: width
                x:  0 * uiScale
                y: 130 * uiScale
            }
        }


        // rightIcons
        Item {
            id: rightIcons


            width: 200 * uiScale
            height: parent.height

            x: parent.width - width - 20 * uiScale   // đặt sang bên phải
            y: 20 * uiScale

            Image {
                id: rightTurnIcon
                source: (dashboardController.rightTurnState && blinkFlag)
                        ? "img_Lab05/icons/icons-right-checked/icon-park-solid_right-two.svg"
                        : "img_Lab05/icons/icons-right/icon-park-solid_right-two.svg"
                width: 22 * uiScale
                height: width
                x: 0 * uiScale
                y: 30
            }

            Image {
                source: "img_Lab05/icons/icons-right/mdi_seatbelt.svg"
                width: 22 * uiScale
                height: width
                x: 30 * uiScale
                y: 45 * uiScale
            }

            Image {
                source: "img_Lab05/icons/icons-right/mdi_car-brake-parking.svg"
                width: 22 * uiScale
                height: width
                x: 70 * uiScale
                y: 60 * uiScale
            }

            Image {
                source: "img_Lab05/icons/icons-right/mdi_car-light-dimmed.svg"
                width: 22 * uiScale
                height: width
                x: 105 * uiScale
                y: 75 * uiScale
            }

            Image {
                source: "img_Lab05/icons/icons-right/mdi_car-light-high.svg"
                width: 22 * uiScale
                height: width
                x: 140 * uiScale
                y: 100 * uiScale
            }

            Image {
                source: "img_Lab05/icons/icons-right/mdi_car-light-fog.svg"
                width: 22 * uiScale
                height: width
                x: 160 * uiScale
                y: 130 * uiScale
            }
        }

        // vectorRight
        Item {
            id: vectorRight

            width: parent.width * 0.15
            height: parent.height * 0.6

            anchors.right: parent.right
            anchors.verticalCenter: parent.verticalCenter
            anchors.verticalCenterOffset: parent.height * 0.22   // incresase to move bottom

            anchors.rightMargin: parent.width * 0.036 // decrease to move right
            z: 2

            Image {
                id: vectorRightMask
                anchors.fill: parent
                source: "img_Lab05/icons/Vector 2.png"
                fillMode: Image.PreserveAspectFit
                visible: false
            }

            LinearGradient {
                id: vectorRightGradient
                anchors.fill: parent
                start: Qt.point(width, height / 2)
                end: Qt.point(0, height / 2)
                gradient: Gradient {
                    GradientStop { position: 0.0; color: "#FFFFFF" }
                    GradientStop { position: sideGradientSplit; color: "#FFFFFF" }
                    GradientStop { position: 1.0; color: "#00FF00" }
                }
                visible: false
            }

            OpacityMask {
                anchors.fill: parent
                source: vectorRightGradient
                maskSource: vectorRightMask
            }
        }

        // desalRight
        Image {
            id: desalRight
            source: "img_Lab05/icons/desal.svg"
            width: parent.width * 0.03
            height: width
            anchors.right: parent.right
            anchors.verticalCenter: parent.verticalCenter
            anchors.verticalCenterOffset: parent.height * 0.04  // incresase to move bottom

            anchors.rightMargin: parent.width * 0.033 // decrease to move right

            fillMode: Image.PreserveAspectFit
            z: 2
        }

     }

    // Real controls for both gauges (outside panel)
    QSlider {
        id: tachoSlider
        widthProgressBar: panelImg.width * 0.18
        heightProgressBar: 14
        sizePoint: 16
        positionPoint: widthProgressBar * 0.15
        colorBackground: "#1E1E1E"
        colorTimeLine: "#00FF88"
        colorPoint: "white"

        anchors.left: panelImg.left
        anchors.top: panelImg.bottom
        anchors.leftMargin: panelImg.width * 0.09
        anchors.topMargin: 8
        z: 4

        onPositionPointChanged: {
            dashboardController.setTachoFromSlider(positionPoint, widthProgressBar)
        }
    }

    Text {
        id: tachoLabel
        text: "Tacho"
        color: "red"
        font.bold: true
        font.pixelSize: 14
        anchors.right: tachoSlider.left
        anchors.rightMargin: 10
        anchors.verticalCenter: tachoSlider.verticalCenter
        z: 4
    }

    QSlider {
        id: speedSlider
        widthProgressBar: panelImg.width * 0.18
        heightProgressBar: 14
        sizePoint: 16
        positionPoint: widthProgressBar * 0.15
        colorBackground: "#1E1E1E"
        colorTimeLine: "#00C2FF"
        colorPoint: "white"

        anchors.right: panelImg.right
        anchors.top: panelImg.bottom
        anchors.rightMargin: panelImg.width * 0.09
        anchors.topMargin: 8
        z: 4

        onPositionPointChanged: {
            dashboardController.setSpeedFromSlider(positionPoint, widthProgressBar)
        }
    }

    Text {
        id: speedLabel
        text: "Speed"
        color: "red"
        font.bold: true
        font.pixelSize: 14
        anchors.left: speedSlider.right
        anchors.leftMargin: 10
        anchors.verticalCenter: speedSlider.verticalCenter
        z: 4
    }

    // === Control Buttons at bottom ===
    Row {
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 15 // Căn margin đủ rộng dãi
        anchors.horizontalCenter: parent.horizontalCenter
        spacing: 25
        z: 10

        QButton {
            widthButton: 120
            heightButton: 40
            textButton: "Turn Left"
            stateButton: dashboardController.leftTurnState
            onClicked: dashboardController.toggleLeftTurn()
        }

        QButton {
            widthButton: 120
            heightButton: 40
            textButton: "Battery"
            stateButton: dashboardController.batteryState
            onClicked: dashboardController.toggleBattery()
        }

        QButton {
            widthButton: 120
            heightButton: 40
            textButton: "Engine"
            stateButton: dashboardController.engineState
            onClicked: dashboardController.toggleEngine()
        }

        QButton {
            widthButton: 120
            heightButton: 40
            textButton: "Turn Right"
            stateButton: dashboardController.rightTurnState
            onClicked: dashboardController.toggleRightTurn()
        }
    }
}
