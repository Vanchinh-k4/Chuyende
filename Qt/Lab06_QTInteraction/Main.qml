import QtQuick 2.15
import QtQuick.Window 2.15
import QtQuick.Controls.impl

import "Common"

Window {
    id: root
    width: 1500
    height: 900
    visible: true
    title: "Lab06_QTInteracion_DangTranUy_22IT336"
    color: "white"

    VehicleController {
            id: backend
    }

    Timer {
            id: blinkTimer
            interval: 500
            repeat: true
            running: backend.leftTurnActive || backend.rightTurnActive
            property bool blinkState: true
            onTriggered: blinkState = !blinkState
        }

    Item {
        id: dashboard
        width: 1280
        height: 560
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.top: parent.top
        anchors.topMargin: 20

        Image {
            id: mainPanel
            source: "qrc:/img_Lab05/Panel.png"
            width: parent.width
            height: parent.height
        }

        Image {
            id: topBar
            source: "qrc:/img_Lab05/Top Bar.png"
            anchors.top: parent.top
            anchors.horizontalCenter: parent.horizontalCenter
            width: implicitWidth * 0.3
            fillMode: Image.PreserveAspectFit
        }

        Image {
            id: bottomBar
            source: "qrc:/img_Lab05/icons/bottom.png"
            anchors.bottom: parent.bottom
            anchors.horizontalCenter: parent.horizontalCenter
            width: implicitWidth * 0.3
            fillMode: Image.PreserveAspectFit
        }

        Image {
            id: roadImg
            source: "qrc:/img_Lab05/icons/Road/road3.svg"
            anchors.top: topBar.bottom
            anchors.bottom: bottomBar.top
            anchors.horizontalCenter: parent.horizontalCenter
            fillMode: Image.PreserveAspectFit
            anchors.bottomMargin: -50
        }

        Image {
            id: car1
            source: "qrc:/img_Lab05/icons/Road/car.png"
            x: 596.90234375
            y: 231.953125
            width: 45
            fillMode: Image.PreserveAspectFit
        }

        Image {
            id: myCar
            source: "qrc:/img_Lab05/icons/Road/car.png"
            x: 622.33203125
            y: 349.171875
            width: 90
            fillMode: Image.PreserveAspectFit
        }

        Image {
            id: cloudIcon
            source: "qrc:/img_Lab05/icons/cloud.svg"
            x: 391.61328125;  y: 36.76171875
            width: 35
            fillMode: Image.PreserveAspectFit

        }

        Text {
            id: tempText
            text: "12 °C"
            color: "white"
            font.pixelSize: 20
            font.bold: true
            x: 436.80078125
            y: 38.40234375
        }

        Text {
            id: clockText
            text: "12:14 AM"
            color: "white"
            font.pixelSize: 20
            font.bold: true
            x: 795.5703125
            y: 38.40234375
        }

        Image {
            source: "qrc:/img_Lab05/icons/Road/ss.svg"
            x: 465.6210937; y: 116.33203125
            width: 58
            fillMode: Image.PreserveAspectFit
        }

        Text {
            text: "90"
            color: "black"
            font.pixelSize: 30
            font.bold: true
            x: 476.984375;  y: 145.72265625
        }

        Image {
            source: "qrc:/img_Lab05/icons/Road/mdi_turn-right-bold.svg"
            x: 573.62890625;  y: 114.68359375
            width: 58
            fillMode: Image.PreserveAspectFit
        }

        Text {
            text: "90"
            color: "black"
            font.pixelSize: 30
            font.bold: true
            x: 476.984375;  y: 145.72265625
        }

        Text {
            text: "372 m"
            color: "white"
            font.pixelSize: 25
            font.bold: true
            x: 641.9140625;  y: 111.85546875
        }

        Text {
            text: "Enter St. Street and\ntake first right"
            color: "#00CCFF"
            font.pixelSize: 10
            font.bold: true
            lineHeight: 1.2
            x: 643.16796875;  y: 146.1640625
        }

        Image {
            source: "qrc:/img_Lab05/icons/Road/mingcute_steering-wheel-fill.svg"
            x: 765.2421875;  y: 108.93359375
            width: 80
            fillMode: Image.PreserveAspectFit
        }

        Image {
            source: "qrc:/img_Lab05/icons/Road/mdi_map-marker-outline.svg"
            x: 500.15234375;  y: 428.50390625
            width: 26
            fillMode: Image.PreserveAspectFit

        }

        Text {
            text: "26 KM"
            color: "white"
            font.pixelSize: 20
            font.bold: true
            x: 529.5703125;  y: 429.91015625
        }

        Image {
            source: "qrc:/img_Lab05/icons/Road/mdi_clock-time-four-outline.svg"
            x: 700.77734375;  y: 432.6953125
            width: 26
            fillMode: Image.PreserveAspectFit
        }

        Text {
            text: "26 Min"
            color: "white"
            font.pixelSize: 20
            font.bold: true
            x: 729.375;  y: 434.203125
        }

        Image {
            id: tachometerBg
            source: "qrc:/img_Lab05/Tacometer.png"
            x: 21.64453125;  y: 78.80859375
            width: 494
            fillMode: Image.PreserveAspectFit

        }

        Image {
            id: speedometerBg
            source: "qrc:/img_Lab05/Speedometer.png"
            x: 770.08984375;  y: 110.80859375
            width: 460
            fillMode: Image.PreserveAspectFit

        }

        // Kim vòng tua (Tachometer)
        QIndicator {
            id: tachometerNeedle
            anchors.left: tachometerBg.horizontalCenter
            anchors.verticalCenter: tachometerBg.verticalCenter
            length: 180
            valueRotation: backend.tachoAngle
        }

        // Kim tốc độ (Speedometer)
        QIndicator {
            id: speedometerNeedle
            anchors.left: speedometerBg.horizontalCenter
            anchors.verticalCenter: speedometerBg.verticalCenter
            length: 165
            valueRotation: backend.speedAngle
        }

        Item {
            id: fuelGauge
            x: 23;  y: 302
            width: 250
            height: 225

            property real fuelLevel: 0.5

            ColorImage {
                id: bgImage
                source: "qrc:/img_Lab05/icons/Vector 1.png"
                color: "#FFFFFF"

                anchors.fill: parent
                fillMode: Image.PreserveAspectFit
            }

            Item {
                id: clipBox
                width: parent.width
                height: parent.height * fuelGauge.fuelLevel

                anchors.bottom: parent.bottom
                anchors.left: parent.left
                clip: true

                ColorImage {
                    id: fillImage
                    source: "qrc:/img_Lab05/icons/Vector 1.png"
                    color: "#00FF00"

                    width: fuelGauge.width
                    height: fuelGauge.height
                    anchors.bottom: clipBox.bottom
                    anchors.left: clipBox.left
                    fillMode: Image.PreserveAspectFit
                }
            }
        }

        Item {
                id: coolantGauge
                x: 1000; y: 302
                width: 250
                height: 225

                property real coolantLevel: 0.5

                ColorImage {
                    id: bgImageRight
                    source: "qrc:/img_Lab05/icons/Vector 2.png"
                    color: "#FFFFFF"
                    anchors.fill: parent
                    fillMode: Image.PreserveAspectFit
                }

                Item {
                    id: clipBoxRight
                    width: parent.width
                    height: parent.height * coolantGauge.coolantLevel
                    anchors.bottom: parent.bottom
                    anchors.left: parent.left
                    clip: true

                    ColorImage {
                        id: fillImageRight
                        source: "qrc:/img_Lab05/icons/Vector 2.png"
                        color: "#00FF00"
                        width: coolantGauge.width
                        height: coolantGauge.height
                        anchors.bottom: clipBoxRight.bottom
                        anchors.left: clipBoxRight.left
                        fillMode: Image.PreserveAspectFit
                    }
                }
            }

        Text {
            text: "🍃Echo"
            color: "#00FF00"
            font.pixelSize: 20
            font.bold: true
            x: 231.4453125;  y: 353.35546875
        }

        Text {
            text: "🍃Echo"
            color: "#00FF00"
            font.pixelSize: 20
            font.bold: true
            x: 963.53125;  y: 359.2109375
        }

        Image {
            source: "qrc:/img_Lab05/icons/desal.svg"
            x: 1213;  y: 259
            width: 32
            fillMode: Image.PreserveAspectFit

        }

        Image {
            source: "qrc:/img_Lab05/icons/feaul.svg"
            x: 28;  y: 259
            width: 32
            fillMode: Image.PreserveAspectFit
        }

                //// Cụm bên trái
                Image {
                    source: "qrc:/img_Lab05/icons/icons-left-checked/mdi_car-tire-alert.svg"
                    x: 73;  y: 164; width: 36
                    fillMode: Image.PreserveAspectFit
                    opacity: 0.2
                }

                Image {
                    source: "qrc:/img_Lab05/icons/icons-left-checked/mdi_oil.svg"
                    x: 115;  y: 141; width: 36
                    fillMode: Image.PreserveAspectFit
                    opacity: backend.oilActive ? 1.0 : 0.2
                }

                Image {
                    source: "qrc:/img_Lab05/icons/icons-left-checked/ph_engine-bold.svg"
                    x: 155;  y: 116; width: 36
                    fillMode: Image.PreserveAspectFit
                    opacity: 0.2
                }

                Image {
                    source: "qrc:/img_Lab05/icons/icons-left-checked/mdi_car-battery.svg"
                    x: 197;  y: 93; width: 36
                    fillMode: Image.PreserveAspectFit
                    opacity: backend.batteryActive ? 1.0 : 0.2
                }

                Image {
                    source: "qrc:/img_Lab05/icons/icons-left-checked/mdi_car-handbrake.svg"
                    x: 239;  y: 70; width: 36
                    fillMode: Image.PreserveAspectFit
                    opacity: 0.2
                }

                Image {
                    source: "qrc:/img_Lab05/icons/icons-left-checked/icon-park-solid_right-two.svg"
                    x: 285;  y: 51; width: 36
                    fillMode: Image.PreserveAspectFit
                    opacity: (backend.leftTurnActive && blinkTimer.blinkState) ? 1.0 : 0.2
                }

                //// Cụm bên phải
                Image {
                    source: "qrc:/img_Lab05/icons/icons-right-checked/icon-park-solid_right-two.svg"
                    x: 961;  y: 51; width: 36
                    fillMode: Image.PreserveAspectFit
                    opacity: (backend.rightTurnActive && blinkTimer.blinkState) ? 1.0 : 0.2
                }

                Image {
                    source: "qrc:/img_Lab05/icons/icons-right-checked/mdi_seatbelt.svg"
                    x: 1007;  y: 70; width: 36
                    fillMode: Image.PreserveAspectFit
                    opacity: 0.2
                }

                Image {
                    source: "qrc:/img_Lab05/icons/icons-right-checked/mdi_car-brake-parking.svg"
                    x: 1049;  y: 93; width: 36
                    fillMode: Image.PreserveAspectFit
                    opacity: 0.2
                }

                Image {
                    source: "qrc:/img_Lab05/icons/icons-right-checked/mdi_car-light-dimmed.svg"
                    x: 1091;  y: 116; width: 36
                    fillMode: Image.PreserveAspectFit
                    opacity: 0.2
                }

                Image {
                    source: "qrc:/img_Lab05/icons/icons-right-checked/mdi_car-light-high.svg"
                    x: 1131;  y: 141; width: 36
                    fillMode: Image.PreserveAspectFit
                    opacity: backend.hiBeamActive ? 1.0 : 0.2
                }

                Image {
                    source: "qrc:/img_Lab05/icons/icons-right-checked/mdi_car-light-fog.svg"
                    x: 1173;  y: 164; width: 36
                    fillMode: Image.PreserveAspectFit
                    opacity: 0.2
                }

//===================================================================================== Lab 06 =====================================================================================
        Column {
            id: controlsArea
            anchors.top: dashboard.bottom
            anchors.topMargin: 50
            anchors.horizontalCenter: parent.horizontalCenter
            spacing: 50

            // Hàng 1: Hai cụm Slider Tacho và Speed
            Row {
                spacing: 80
                anchors.horizontalCenter: parent.horizontalCenter

                // Cụm Tacho
                Row {
                    spacing: 15
                    Text {
                        text: "Tacho"
                        font.pixelSize: 22; font.bold: true; color: "#333"
                        anchors.verticalCenter: parent.verticalCenter
                    }

                    QSlider {
                        id: tachoSlider
                        widthProgressBar: 480
                        heightProgressBar: 12
                        sizePoint: 28
                        colorBackground: "#e0e0e0"
                        colorTimeLine: "#3498db"
                        colorPoint: "#f1c40f"
                        anchors.verticalCenter: parent.verticalCenter
                        onPositionChanged: backend.setTachoValue(positionPoint, widthProgressBar)
                    }
                }

                // Cụm Speed
                Row {
                    spacing: 15
                    Text {
                        text: "Speed"
                        font.pixelSize: 22; font.bold: true; color: "#333"
                        anchors.verticalCenter: parent.verticalCenter
                    }
                    QSlider {
                        id: speedSlider
                        widthProgressBar: 480
                        heightProgressBar: 12
                        sizePoint: 28
                        colorBackground: "#e0e0e0"
                        colorTimeLine: "#3498db"
                        colorPoint: "#f1c40f"
                        anchors.verticalCenter: parent.verticalCenter
                        onPositionChanged: backend.setSpeedValue(positionPoint, widthProgressBar)
                    }
                }
            }

            // Hàng 2: Dàn 5 nút bấm QButton
            Row {
                spacing: 45
                anchors.horizontalCenter: parent.horizontalCenter

                QButton {
                    text: "Turn-Left"
                    width: 210; height: 95
                    colorNormal: backend.leftTurnActive ? "#2ecc71" : "#3498db"
                    onClicked: backend.toggleLeftTurn()
                    fontSize: 26
                }

                QButton {
                    text: "Turn-Right"
                    width: 210; height: 95
                    colorNormal: backend.rightTurnActive ? "#2ecc71" : "#3498db"
                    onClicked: backend.toggleRightTurn()
                    fontSize: 26
                }

                QButton {
                    text: "Hi-Beam"
                    width: 210; height: 95
                    colorNormal: backend.hiBeamActive ? "#2ecc71" : "#3498db"
                    onClicked: backend.toggleHiBeam()
                    fontSize: 26
                }

                QButton {
                    text: "Engine Oil"
                    width: 210; height: 95
                    colorNormal: backend.oilActive ? "#2ecc71" : "#3498db"
                    onClicked: backend.toggleOil()
                    fontSize: 26
                }

                QButton {
                    text: "Battery"
                    width: 210; height: 95
                    colorNormal: backend.batteryActive ? "#2ecc71" : "#3498db"
                    onClicked: backend.toggleBattery()
                    fontSize: 26
                }
            }
        }

    }
}

