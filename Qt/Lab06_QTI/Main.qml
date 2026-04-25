import QtQuick
import QtQuick.Layouts
import Lab06_QTInteraction
import QtQuick 2.15
import QtQuick.Controls 2.15
import "common"

 Window {
    width: 1100
    height: 570
    visible: true
    title: qsTr("Dashboard")
    property real uiScale: width / 1100

    // Panel
    Image {
        id: panelImg
        source: "img_Lab06/Panel.png"
        anchors.centerIn: parent
        width: parent.width * 0.75
        height: parent.height * 0.75
        fillMode: Image.PreserveAspectFit
    }



    // ===== UI on panel ======
    Item {
        anchors.fill: panelImg
        z: 1

        //==== topBar ====
        Image {
            source: "img_Lab06/TopBar.png"

            anchors.top: parent.top
            anchors.horizontalCenter: parent.horizontalCenter

            anchors.topMargin: parent.height * 0.08   // 🔥 scale theo layout

            width: parent.width * 0.5
            height: parent.height * 0.15

            fillMode: Image.PreserveAspectFit

            // ===== LEFT: Cloud + nhiệt độ =====
                Row {
                    spacing: 6
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.left: parent.left
                    anchors.leftMargin: 65

                    Image {
                        source: "img_Lab06/icons/cloud.svg"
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

     //===== bottomBar =====
        Image {
            id: bottomBar
            source: "img_Lab06/icons/bottom.png"

            width: panelImg.width * 0.5

            anchors.bottom: parent.bottom
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottomMargin: parent.height * 0.08

            fillMode: Image.PreserveAspectFit
            z: 3
        }



        //===== CenterUI ======
        Row {
            anchors.centerIn: parent
            anchors.verticalCenterOffset: panelImg.height * 0.06
            spacing: panelImg.width * 0.02

            // ===== Container to overlay =====
            Item {
                width: panelImg.width * 0.35
                height: width

                // ===== faceClock =====
                Image {
                    id: rpmImg
                    anchors.fill: parent
                    source: "img_Lab06/Tacometer.png"
                    fillMode: Image.PreserveAspectFit

                    scale: 1.12
                    transformOrigin: Item.Center
                }

                // ===== needle =====
                Rectangle {
                    id: needle

                    width: parent.width * 0.01
                    height: parent.height * 0.40
                    color: "red"
                    radius: width / 2

                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.verticalCenterOffset: -height / 2

                    transformOrigin: Item.Bottom

                    rotation: backend.angle   // nhận từ C++

                    z: 2

                    Behavior on rotation {
                        NumberAnimation {
                            duration: 200
                            easing.type: Easing.InOutQuad
                        }
                    }
                }

                // ===== circularShaft =====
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
                property real baseSize: width * 0.12   //

                scale: 1.6   // Zoom without change layout
                transformOrigin: Item.Center

                // Road
                Image {
                    id: roadImg
                    source: "img_Lab06/icons/Road/road3.svg"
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

                    spacing: roadContainer.width * 0.1   //using out container

                    // ===== LEFT: limitSpeed =====
                    Item {
                        width: roadContainer.baseSize
                        height: width

                        Image {
                            anchors.fill: parent
                            source: "img_Lab06/icons/Road/SpeedLimit.svg"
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
                            source: "img_Lab06/icons/Road/mdi_turn-right-bold.svg"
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
                        source: "img_Lab06/icons/Road/mingcute_steering-wheel-fill.svg"
                        width: roadContainer.baseSize
                        height: width
                    }
                }


                // Our Car
                Image {
                    id: carSelf
                    source: "img_Lab06/icons/Road/car.png"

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
                    source: "img_Lab06/icons/Road/car.png"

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
                Row {
                    spacing: 5

                    anchors.left: parent.left
                    anchors.leftMargin: parent.width * 0.15   // khoảng cách lề trái
                    anchors.bottom: parent.bottom
                    anchors.bottomMargin: parent.height * 0.27

                    Image {
                        id: mdi_map
                        source: "img_Lab06/icons/Road/mdi_map-marker-outline.svg"

                        width: parent.width * 0.3
                        height: width

                        fillMode: Image.PreserveAspectFit
                    }

                    Text {
                        text: "26 km"
                        color: "white"
                        font.pixelSize: 7
                        anchors.verticalCenter: parent.verticalCenter
                    }
                }

                //====== mdiClock ======
                Row {
                    spacing: 5

                    anchors.right: parent.right
                    anchors.rightMargin: parent.width * 0.15      // distanceRight
                    anchors.bottom: parent.bottom
                    anchors.bottomMargin: parent.height * 0.27

                    Image {
                        id: mdi_clock
                        source: "img_Lab06/icons/Road/mdi_clock-time-four-outline.svg"

                        width: parent.width * 0.25
                        height: width

                        fillMode: Image.PreserveAspectFit
                    }

                    Text {
                        text: "22 Min"
                        color: "white"
                        font.pixelSize: 7
                        anchors.verticalCenter: parent.verticalCenter
                    }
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
                    source: "img_Lab06/Speedometer.png"
                    fillMode: Image.PreserveAspectFit
                }

                Rectangle {
                    id: needle1
                    width: parent.width * 0.01
                    height: parent.height * 0.38
                    color: "red"
                    radius: width / 2

                    x: parent.width / 2 - width / 2
                    y: parent.height / 2 - height
                    z: 2

                    transformOrigin: Item.Bottom
                    rotation: backend.speedAngle
                    Behavior on rotation {
                           NumberAnimation {
                               duration: 200
                               easing.type: Easing.InOutQuad
                           }
                       }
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
        Image {
            id: vectorLeft
            source: "img_Lab06/icons/vector4.png"

            width: parent.width * 0.15
            height: parent.height * 0.6

            anchors.left: parent.left
            anchors.verticalCenter: parent.verticalCenter
            anchors.verticalCenterOffset: parent.height * 0.22

            anchors.leftMargin: parent.width * 0.025

            fillMode: Image.PreserveAspectFit
            z: 2
        }

        // feaulLeft
        Image {
            id: feaulLeft
            source: "img_Lab06/icons/feaul.svg"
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

            x: 30 * uiScale
            y: 30 * uiScale



            Image {
                id: leftsignalIcon

                width: 22 * uiScale
                height: width
                x: 160 * uiScale
                y: 30

                property bool blinkState: false

                source: "img_Lab06/icons/icons-left/icon-park-solid_right-two.svg"

                Timer {
                    id: leftblinkTimer
                    interval: 400
                    repeat: true
                    running: backend.turnLeft

                    onTriggered: {
                        leftsignalIcon.blinkState = !leftsignalIcon.blinkState

                        leftsignalIcon.source = leftsignalIcon.blinkState
                            ? "img_Lab06/icons/icons-left-checked/icon-park-solid_right-two.svg"
                            : "img_Lab06/icons/icons-left/icon-park-solid_right-two.svg"
                    }
                }

                //==== the most important: reset when OFF
                Connections {
                    target: backend
                    function onTurnLeftChanged() {
                        if (!backend.turnLeft) {
                            leftsignalIcon.source = "img_Lab06/icons/icons-left/icon-park-solid_right-two.svg"
                            leftsignalIcon.blinkState = false
                        }
                    }
                }
            }


            Image {
                source: "img_Lab06/icons/icons-left/mdi_car-handbrake.svg"
                width: 22 * uiScale
                height: width
                x: 130 * uiScale
                y: 45 * uiScale
            }


            Image {
                width: 22 * uiScale
                height: width
                x: 90 * uiScale
                y: 60 * uiScale

                source: backend.battery
                        ? "img_Lab06/icons/icons-left-checked/mdi_car-battery.svg"
                        : "img_Lab06/icons/icons-left/mdi_car-battery.svg"
            }


            Image {
                width: 22 * uiScale
                height: width
                x: 55 * uiScale
                y: 75 * uiScale

                source: backend.engineOil
                    ? "img_Lab06/icons/icons-left-checked/ph_engine-bold.svg"
                    : "img_Lab06/icons/icons-left/ph_engine-bold.svg"
            }


            Image {
                source: "img_Lab06/icons/icons-left/mdi_oil.svg"
                width: 22 * uiScale
                height: width
                x: 20 * uiScale
                y: 100 * uiScale
            }


            Image {
                source: "img_Lab06/icons/icons-left/mdi_car-tire-alert.svg"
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
            y: 30 * uiScale


            Image {
                id: rightsignalIcon

                width: 22 * uiScale
                height: width
                x: 0 * uiScale
                y: 30

                property bool blinkState: false
                source: "img_Lab06/icons/icons-right/icon-park-solid_right-two.svg"

                Timer {
                    id: rightblinkTimer
                    interval: 400
                    repeat: true
                    running: backend.turnRight

                    onTriggered: {
                        rightsignalIcon.blinkState = !rightsignalIcon.blinkState

                        rightsignalIcon.source = rightsignalIcon.blinkState
                            ? "img_Lab06/icons/icons-right-checked/icon-park-solid_right-two.svg"
                            : "img_Lab06/icons/icons-right/icon-park-solid_right-two.svg"
                    }
                }

                // the most important: reset when OFF
                Connections {
                    target: backend
                    function onTurnRightChanged() {
                        if (!backend.turnRight) {
                            rightsignalIcon.source = "img_Lab06/icons/icons-right/icon-park-solid_right-two.svg"
                            rightsignalIcon.blinkState = false
                        }
                    }
                }
            }

            Image {
                source: "img_Lab06/icons/icons-right/mdi_seatbelt.svg"
                width: 22 * uiScale
                height: width
                x: 30 * uiScale
                y: 45 * uiScale
            }

            Image {
                source: "img_Lab06/icons/icons-right/mdi_car-brake-parking.svg"
                width: 22 * uiScale
                height: width
                x: 70 * uiScale
                y: 60 * uiScale
            }

            Image {
                source: "img_Lab06/icons/icons-right/mdi_car-light-dimmed.svg"
                width: 22 * uiScale
                height: width
                x: 105 * uiScale
                y: 75 * uiScale
            }


            Image {
                id: highlightIcon
                width: 22 * uiScale
                height: width
                x: 140 * uiScale
                y: 100 * uiScale

                source: backend.hiBeam
                    ? "img_Lab06/icons/icons-right-checked/mdi_car-light-high.svg"
                    : "img_Lab06/icons/icons-right/mdi_car-light-high.svg"
            }



            Image {
                source: "img_Lab06/icons/icons-right/mdi_car-light-fog.svg"
                width: 22 * uiScale
                height: width
                x: 160 * uiScale
                y: 130 * uiScale
            }
        }






        // vectorRight
        Image {
            id: vectorRight
            source: "img_Lab06/icons/vector3.png"

            width: parent.width * 0.15
            height: parent.height * 0.6

            anchors.right: parent.right
            anchors.verticalCenter: parent.verticalCenter
            anchors.verticalCenterOffset: parent.height * 0.22   // incresase to move bottom

            anchors.rightMargin: parent.width * 0.036 // decrease to move right

            fillMode: Image.PreserveAspectFit
            z: 2
        }

        // desalRight
        Image {
            id: desalRight
            source: "img_Lab06/icons/desal.svg"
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

    Column {
            id: bottomPanel
            spacing: 30
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottom: parent.bottom
            anchors.bottomMargin: 10
            // ================= SLIDERS =================
            Row {
                spacing: 50
                anchors.horizontalCenter: parent.horizontalCenter

                // TACHO
                QSlider {
                    id: tachoSlider
                    widthProgressBar: 200
                    heightProgressBar: 20
                    sizePoint: 20
                    positionPoint: 80

                    colorBackground: "#222"
                    colorTimeLine: "red"
                    colorPoint: "white"

                    onPositionChanged: {
                        backend.tachoValue = positionPoint
                        console.log("Tacho:", positionPoint)
                    }
                }

                // SPEED
                QSlider {
                    id: speedSlider
                    widthProgressBar: 200
                    heightProgressBar: 20
                    sizePoint: 20
                    positionPoint: 120

                    colorBackground: "#222"
                    colorTimeLine: "green"
                    colorPoint: "yellow"

                    onPositionChanged: {
                        backend.speedValue = positionPoint
                        console.log("Speed:", positionPoint)
                    }
                }
            }

            // ================= BUTTONS =================
            Row {
                spacing: 15
                anchors.horizontalCenter: parent.horizontalCenter

                // ===== TURN LEFT =====
                Button {
                    id: btnLeft
                    text: "Turn-Left"
                    width: 110
                    height: 40

                    onClicked: backend.turnLeft = !backend.turnLeft

                    background: Rectangle {
                        radius: 8
                        color: backend.turnLeft ? "#f1c40f" : "#3498db"
                    }

                    contentItem: Text {
                        text: parent.text
                        color: "white"
                        font.bold: true
                        anchors.centerIn: parent
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }
                }

                // ===== TURN RIGHT =====
                Button {
                    id: btnRight
                    text: "Turn-Right"
                    width: 110
                    height: 40

                    onClicked: backend.turnRight = !backend.turnRight

                    background: Rectangle {
                        radius: 8
                        color: backend.turnRight ? "#f1c40f" : "#3498db"
                    }

                    contentItem: Text {
                        text: parent.text
                        color: "white"
                        font.bold: true
                        anchors.centerIn: parent
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }
                }

                // ===== HI BEAM =====
                Button {
                    text: "Hi-Beam"
                    width: 110
                    height: 40

                    onClicked: backend.hiBeam = !backend.hiBeam

                    background: Rectangle {
                        radius: 8
                        color: backend.hiBeam ? "#00aaca" : "#3498db"
                    }

                    contentItem: Text {
                        text: parent.text
                        color: "white"
                        font.bold: true
                        anchors.centerIn: parent
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }
                }

                // ===== ENGINE OIL =====
                Button {
                    text: "Engine-Oil"
                    width: 110
                    height: 40

                    onClicked: backend.engineOil = !backend.engineOil

                    background: Rectangle {
                        radius: 8
                        color: backend.engineOil ? "#e67e22" : "#3498db"
                    }

                    contentItem: Text {
                        text: parent.text
                        color: "white"
                        font.bold: true
                        anchors.centerIn: parent
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }
                }

                // ===== BATTERY =====
                Button {
                    text: "Battery"
                    width: 110
                    height: 40

                    onClicked: backend.battery = !backend.battery

                    background: Rectangle {
                        radius: 8
                        color: backend.battery ? "#e74c3c" : "#3498db"
                    }

                    contentItem: Text {
                        text: parent.text
                        color: "white"
                        font.bold: true
                        anchors.centerIn: parent
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }
                }
            }
        }
}



