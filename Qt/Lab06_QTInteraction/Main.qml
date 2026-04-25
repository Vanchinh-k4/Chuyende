import QtQuick 2.15
import QtQuick.Window 2.15

Window {
    width: 1280; height: 800
    visible: true; title: "Lab05 Dashboard"; color: "white"


    Item {
        id: mainContainer
        width: 1280; height: 480
        anchors.centerIn: parent
        scale: Math.min(parent.width / width, parent.height / height)


        Image {
            anchors.fill: parent
            source: "qrc:/Panel.png"
            fillMode: Image.PreserveAspectFit
        }


        BottomBar {
            anchors.bottom: parent.bottom
            anchors.horizontalCenter: parent.horizontalCenter
            width: parent.width * 0.4
            height: 50
        }


        TopBar {
            anchors.top: parent.top
            anchors.horizontalCenter: parent.horizontalCenter
            width: parent.width * 0.40
            height: parent.height * 0.18
        }


        LeftClock {
            width: parent.width * 0.4
            height: parent.height * 0.8
            anchors.left: parent.left
            anchors.leftMargin: parent.width * 0.06
            anchors.verticalCenter: parent.verticalCenter
            anchors.verticalCenterOffset: 25

        }


        RightClock {
            width: parent.width * 0.35
            height: parent.height * 0.75
            anchors.right: parent.right
            anchors.rightMargin: parent.width * 0.09
            anchors.verticalCenter: parent.verticalCenter
            anchors.verticalCenterOffset: 25
        }


        Road {
            width: parent.width * 0.30
            height: parent.height * 0.7
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottom: parent.bottom
            anchors.bottomMargin: parent.height * 0.07
        }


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


        SideGauge {
            id: leftGauge
            gaugeSource: "qrc:/icons/left.svg"
            anchors.left: parent.left
            anchors.bottom: parent.bottom
            anchors.leftMargin: 150
            anchors.bottomMargin: 20
                }

        Image {
            id: leftStatusIcon
            source: "qrc:/icons/feaul.svg"
            width: 30
            height: 30
            fillMode: Image.PreserveAspectFit
            anchors.bottom: leftGauge.top
            anchors.horizontalCenter: leftGauge.horizontalCenter
            anchors.horizontalCenterOffset:-60
            anchors.bottomMargin: -30
        }

                SideGauge {
                    id: rightGauge
                    gaugeSource: "qrc:/icons/right.svg"
                    anchors.right: parent.right
                    anchors.bottom: parent.bottom
                    anchors.rightMargin: 150
                    anchors.bottomMargin: 15
                }

                Image {
                    id: rightStatusIcon
                    source: "qrc:/icons/desal.svg"
                    width: 30
                    height: 30
                    fillMode: Image.PreserveAspectFit
                    anchors.bottom: rightGauge.top
                    anchors.horizontalCenter: rightGauge.horizontalCenter
                    anchors.horizontalCenterOffset: 60
                    anchors.bottomMargin: -30
                }

    }

    Row {
                anchors.bottom: parent.bottom
                anchors.left: parent.left
                anchors.bottomMargin: 110
                anchors.leftMargin: 200
                spacing: 15

                Text {
                    text: "Tacho"
                    color: "black"
                    font.pixelSize: 18
                    font.bold: true
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.verticalCenterOffset: -5
                }

                QSlider {
                    widthProgressBar: 250
                    heightProgressBar: 10
                    sizePoint: 30
                    colorBackground: "#7f8c8d"
                    colorTimeLine: "#3498db"
                    colorPoint: "#f1c40f"

                    onPositionChanged: {
                        // Tacho max là 8
                        let calculatedTacho = (positionPoint / widthProgressBar) * 8
                        myController.setTacho(calculatedTacho)
                    }
                }
            }


    Row {
                anchors.bottom: parent.bottom
                anchors.right: parent.right
                anchors.bottomMargin: 110
                anchors.rightMargin: 200
                spacing: 15

                Text {
                    text: "Speed"
                    color: "black"
                    font.pixelSize: 18
                    font.bold: true
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.verticalCenterOffset: -5
                }

                QSlider {
                    widthProgressBar: 250
                    heightProgressBar: 10
                    sizePoint: 30
                    colorBackground: "#7f8c8d"
                    colorTimeLine: "#3498db"
                    colorPoint: "#f1c40f"

                    onPositionChanged: {

                        let calculatedSpeed = (positionPoint / widthProgressBar) * 200
                        myController.setSpeed(calculatedSpeed)
                    }
                }
            }
            Row {
                        anchors.bottom: parent.bottom
                        anchors.horizontalCenter: parent.horizontalCenter
                        anchors.bottomMargin: 30


                        QButton {
                            text: "Turn-Left"
                            isActive: myController.turnLeft
                            onClicked: myController.setTurnLeft(!myController.turnLeft)
                        }


                        QButton {
                            text: "Turn-Right"
                            isActive: myController.turnRight
                            onClicked: myController.setTurnRight(!myController.turnRight)
                        }


                        QButton {
                            text: "Hi-Beam"
                            isActive: myController.hiBeam
                            onClicked: myController.setHiBeam(!myController.hiBeam)
                        }


                        QButton {
                            text: "Engine Oil"
                            isActive: myController.engineOil
                            onClicked: myController.setEngineOil(!myController.engineOil)
                        }


                        QButton {
                            text: "Battery"
                            isActive: myController.battery
                            onClicked: myController.setBattery(!myController.battery)
                        }
                    }


}