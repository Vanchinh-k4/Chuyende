import QtQuick 2.15
import QtQuick.Window 2.15
import "qrc:/Common"

Window {
    id: root
    width: 1300
    height: 700
    visible: true
    color: "#ffffff"
    title: "Lab06_QTInteraction"

    readonly property real panelBaseWidth: 4610
    readonly property real panelBaseHeight: 2026

    Item {
        id: board
        anchors.fill: parent

        Item {
            id: cluster
            readonly property real panelScale: Math.min(
                                                board.width * 0.96 / root.panelBaseWidth,
                                                board.height * 0.66 / root.panelBaseHeight)

            width: root.panelBaseWidth * panelScale
            height: root.panelBaseHeight * panelScale
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: parent.top
            anchors.topMargin: parent.height * 0.01

            Image {
                anchors.fill: parent
                source: "qrc:/img_Lab05/Panel.png"
                fillMode: Image.PreserveAspectFit
                smooth: true
                antialiasing: true
            }

            Image {
                id: topBar
                width: parent.width * 0.56
                height: parent.height * 0.19
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.top: parent.top
                anchors.topMargin: parent.height * 0.015
                source: "qrc:/img_Lab05/Top Bar.png"
                fillMode: Image.PreserveAspectFit
                smooth: true
                antialiasing: true
                z: 4
            }

            Image {
                width: topBar.width * 0.055
                height: width
                anchors.left: topBar.left
                anchors.leftMargin: topBar.width * 0.18
                anchors.verticalCenter: topBar.verticalCenter
                anchors.verticalCenterOffset: -topBar.height * 0.22
                source: "qrc:/img_Lab05/icons/cloud.svg"
                fillMode: Image.PreserveAspectFit
                smooth: true
                antialiasing: true
                z: 5
            }

            Text {
                anchors.left: topBar.left
                anchors.leftMargin: topBar.width * 0.18 + topBar.width * 0.055 + topBar.width * 0.08
                anchors.verticalCenter: topBar.verticalCenter
                anchors.verticalCenterOffset: -topBar.height * 0.22
                text: "12 °C"
                color: "#E8F3FF"
                font.pixelSize: 40 * cluster.panelScale
                font.bold: true
                z: 5
            }

            Text {
                anchors.right: topBar.right
                anchors.rightMargin: topBar.width * 0.27
                anchors.verticalCenter: topBar.verticalCenter
                anchors.verticalCenterOffset: -topBar.height * 0.22
                text: "12:14 AM"
                color: "#E8F3FF"
                font.pixelSize: 40 * cluster.panelScale
                font.bold: true
                z: 5
            }

            Item {
                width: parent.width * 0.10
                height: parent.height * 0.40
                anchors.left: parent.left
                anchors.leftMargin: parent.width * 0.018
                anchors.top: parent.top
                anchors.topMargin: parent.height * 0.14
                z: 6

                Image {
                    width: parent.width * 0.3
                    height: width
                    x: parent.width * 2.3
                    y: parent.height * -0.14
                    visible: dashboardController.turnLeftEnabled && dashboardController.turnLeftBlinkVisible
                    source: "qrc:/img_Lab05/icons/icons-left-checked/icon-park-solid_right-two.svg"
                    fillMode: Image.PreserveAspectFit
                    smooth: true
                    antialiasing: true
                }

                Image {
                    width: parent.width * 0.3
                    height: width
                    x: parent.width * 1.42
                    y: parent.height * 0.01
                    source: "qrc:/img_Lab05/icons/icons-left/mdi_car-tire-alert.svg"
                    fillMode: Image.PreserveAspectFit
                    smooth: true
                    antialiasing: true
                }

                Image {
                    width: parent.width * 0.3
                    height: width
                    x: parent.width * 0.95
                    y: parent.height * 0.15
                    source: dashboardController.engineOilEnabled ? "qrc:/img_Lab05/icons/icons-left-checked/ph_engine-bold.svg" : "qrc:/img_Lab05/icons/icons-left/ph_engine-bold.svg"
                    fillMode: Image.PreserveAspectFit
                    smooth: true
                    antialiasing: true
                }

                Image {
                    width: parent.width * 0.3
                    height: width
                    x: parent.width * 0.62
                    y: parent.height * 0.30
                    source: dashboardController.batteryEnabled ? "qrc:/img_Lab05/icons/icons-left-checked/mdi_car-battery.svg" : "qrc:/img_Lab05/icons/icons-left/mdi_car-battery.svg"
                    fillMode: Image.PreserveAspectFit
                    smooth: true
                    antialiasing: true
                }

                Image {
                    width: parent.width * 0.3
                    height: width
                    x: parent.width * 0.25
                    y: parent.height * 0.40
                    source: dashboardController.engineOilEnabled ? "qrc:/img_Lab05/icons/icons-left-checked/mdi_oil.svg" : "qrc:/img_Lab05/icons/icons-left/mdi_oil.svg"
                    fillMode: Image.PreserveAspectFit
                    smooth: true
                    antialiasing: true
                }
            }

            Item {
                width: parent.width * 0.10
                height: parent.height * 0.40
                anchors.right: parent.right
                anchors.rightMargin: parent.width * 0.018
                anchors.top: parent.top
                anchors.topMargin: parent.height * 0.14
                z: 6

                Image {
                    width: parent.width * 0.3
                    height: width
                    x: parent.width * -1.5
                    y: parent.height * -0.14
                    visible: dashboardController.turnRightEnabled && dashboardController.turnRightBlinkVisible
                    source: "qrc:/img_Lab05/icons/icons-right-checked/icon-park-solid_right-two.svg"
                    fillMode: Image.PreserveAspectFit
                    smooth: true
                    antialiasing: true
                }

                Image {
                    width: parent.width * 0.3
                    height: width
                    x: parent.width * -0.82
                    y: parent.height * 0.01
                    source: "qrc:/img_Lab05/icons/icons-right-checked/mdi_seatbelt.svg"
                    fillMode: Image.PreserveAspectFit
                    smooth: true
                    antialiasing: true
                }

                Image {
                    width: parent.width * 0.3
                    height: width
                    x: parent.width * -0.3
                    y: parent.height * 0.15
                    source: dashboardController.hiBeamEnabled ? "qrc:/img_Lab05/icons/icons-right-checked/mdi_car-light-high.svg" : "qrc:/img_Lab05/icons/icons-right/mdi_car-light-high.svg"
                    fillMode: Image.PreserveAspectFit
                    smooth: true
                    antialiasing: true
                }

                Image {
                    width: parent.width * 0.3
                    height: width
                    x: parent.width * 0.12
                    y: parent.height * 0.30
                    source: "qrc:/img_Lab05/icons/icons-right-checked/mdi_car-light-fog.svg"
                    fillMode: Image.PreserveAspectFit
                    smooth: true
                    antialiasing: true
                }

                Image {
                    width: parent.width * 0.3
                    height: width
                    x: parent.width * 0.50
                    y: parent.height * 0.40
                    source: dashboardController.batteryEnabled ? "qrc:/img_Lab05/icons/icons-right-checked/mdi_car-brake-parking.svg" : "qrc:/img_Lab05/icons/icons-right/mdi_car-brake-parking.svg"
                    fillMode: Image.PreserveAspectFit
                    smooth: true
                    antialiasing: true
                }
            }

            Item {
                width: parent.width * 0.18
                height: parent.height * 0.46
                anchors.left: parent.left
                anchors.leftMargin: parent.width * 0.03
                anchors.bottom: parent.bottom
                anchors.bottomMargin: parent.height * 0.08
                z: 6

                Image {
                    anchors.fill: parent
                    anchors.margins: -12
                    anchors.leftMargin: 12
                    source: "qrc:/img_Lab05/icons/Vector 1.png"
                    fillMode: Image.PreserveAspectFit
                    smooth: true
                    antialiasing: true
                }

                Image {
                    width: parent.width * 0.18
                    height: width
                    anchors.top: parent.top
                    anchors.topMargin: -height * 0.6
                    anchors.left: parent.left
                    anchors.leftMargin: 5
                    source: "qrc:/img_Lab05/icons/desal.svg"
                    fillMode: Image.PreserveAspectFit
                }
            }

            Item {
                width: parent.width * 0.18
                height: parent.height * 0.46
                anchors.right: parent.right
                anchors.rightMargin: parent.width * 0.03
                anchors.bottom: parent.bottom
                anchors.bottomMargin: parent.height * 0.08
                z: 6

                Image {
                    anchors.fill: parent
                    anchors.margins: -12
                    anchors.rightMargin: 12
                    source: "qrc:/img_Lab05/icons/Vector 2.png"
                    fillMode: Image.PreserveAspectFit
                    smooth: true
                    antialiasing: true
                }

                Image {
                    width: parent.width * 0.18
                    height: width
                    anchors.top: parent.top
                    anchors.topMargin: -height * 0.6
                    anchors.right: parent.right
                    anchors.rightMargin: 5
                    source: "qrc:/img_Lab05/icons/feaul.svg"
                    fillMode: Image.PreserveAspectFit
                }
            }

            Image {
                id: leftGauge
                width: parent.width * 0.32
                height: width
                anchors.left: parent.left
                anchors.leftMargin: parent.width * 0.055
                anchors.bottom: parent.bottom
                anchors.bottomMargin: parent.height * 0.07
                source: "qrc:/img_Lab05/Speedometer.png"
                fillMode: Image.PreserveAspectFit
                smooth: true
                antialiasing: true
            }

                    QIndicator {
                        anchors.fill: leftGauge
                        needleAngle: dashboardController.speedAngle
                        needleColor: "#d93a3a"
                        pivotColor: "#707070"
                        needleWidth: leftGauge.width * 0.018
                        needleLength: leftGauge.width * 0.32
                    }

            Image {
                id: rightGauge
                width: parent.width * 0.32
                height: width
                anchors.right: parent.right
                anchors.rightMargin: parent.width * 0.055
                anchors.bottom: parent.bottom
                anchors.bottomMargin: parent.height * 0.07
                source: "qrc:/img_Lab05/Tacometer.png"
                fillMode: Image.PreserveAspectFit
                smooth: true
                antialiasing: true
            }

            QIndicator {
                anchors.fill: rightGauge
                needleAngle: dashboardController.tachoAngle
                needleColor: "#d93a3a"
                pivotColor: "#707070"
                needleWidth: rightGauge.width * 0.018
                needleLength: rightGauge.width * 0.32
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
                    text: "Tacho"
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
                    text: "Speed"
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
