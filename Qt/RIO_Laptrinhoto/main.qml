// --- 1. IMPORTS & DEPENDENCIES ---
import QtQuick 2.15
import QtQuick.Window 2.15
import QtGraphicalEffects 1.15
import QtQuick.Shapes 1.15
import "Common"

// --- 2. MAIN WINDOW CONFIGURATION ---
Window {
    id: mainWindow
    width: 1920
    height: 1080
    visible: true
    title: qsTr("EV Dashboard")
    color: "#040508"

    // --- 3. MAIN DISPLAY CONTAINER ---
    Item {
        id: mainContainer
        anchors.fill: parent

        // 5.1. Background Layer (Window color is solid #040508)

        Image {
            id: panelBg
            source: "img_RIO/IMG_RIO/Img/modern_panel_2.png" // Khung chính khớp với C++ Widget
            anchors.fill: parent
            fillMode: Image.PreserveAspectFit
            z: 1
        }

        // 5.2. Date & Time (Bottom Left - Khớp với vị trí C++ Widget)
        Column {
            x: 120
            y: 950
            spacing: 5
            z: 5

            Text {
                text: "18:00 PM - DaNang"
                color: "#00d2ff"
                font.pixelSize: 22
                font.bold: true
            }
            Text {
                text: "06/06/2026"
                color: "#00d2ff"
                font.pixelSize: 20
                font.bold: true
            }
        }

        // 5.3. Weather (Bottom Right - Khớp với vị trí C++ Widget)
        Column {
            x: 1920 - width - 200
            y: 950
            spacing: 5
            z: 5
            width: 200

            Text {
                text: "28.5°C"
                color: "#00d2ff"
                font.pixelSize: 22
                font.bold: true
                horizontalAlignment: Text.AlignRight
                anchors.right: parent.right
            }
            Text {
                text: "Trời quang"
                color: "#00d2ff"
                font.pixelSize: 20
                font.bold: true
                horizontalAlignment: Text.AlignRight
                anchors.right: parent.right
            }
        }

        // 5.4. Top Center: Warning Frame & Dynamic Warnings OR Fading Logo
        Item {
            id: topCenterArea
            x: 1920 / 2 - 250
            y: 120
            width: 500
            height: 150
            z: 5

            MouseArea {
                anchors.fill: parent
                onClicked: dashboardController.toggleWarningActive()
            }

            // Warning Frame & Text
            Image {
                id: warningFrame
                source: "img_RIO/IMG_RIO/Img/warning_frame.png"
                anchors.fill: parent
                fillMode: Image.PreserveAspectFit
                visible: dashboardController.warningActive

                Text {
                    anchors.centerIn: parent
                    text: dashboardController.warningText
                    color: "#ff3232"
                    font.pixelSize: 22
                    font.bold: true
                    horizontalAlignment: Text.AlignHCenter
                    opacity: dashboardController.blinkFlag ? 1.0 : 0.4
                }
            }

            // Fading RIO Logo
            Image {
                id: rioLogo
                source: "img_RIO/IMG_RIO/Img/rio_logo.png"
                height: parent.height * 1.3
                fillMode: Image.PreserveAspectFit
                anchors.centerIn: parent
                visible: !dashboardController.warningActive

                // Smooth fading animation
                SequentialAnimation on opacity {
                    loops: Animation.Infinite
                    NumberAnimation { from: 0.2; to: 1.0; duration: 1000; easing.type: Easing.InOutQuad }
                    NumberAnimation { from: 1.0; to: 0.2; duration: 1000; easing.type: Easing.InOutQuad }
                }
            }
        }

        // 5.5. Top Corner Turn Signals (Khớp với vị trí C++ Widget)
        Image {
            id: leftTurnSignal
            x: 175
            y: 145
            width: 130
            height: 130
            fillMode: Image.PreserveAspectFit
            source: ((dashboardController.leftTurnState || dashboardController.hazardState) && dashboardController.blinkFlag) ? "img_RIO/IMG_RIO/Img/turn_signal_left_green.png" : "img_RIO/IMG_RIO/Img/turn_signal_left_black.png"
            z: 5

            MouseArea {
                anchors.fill: parent
                onClicked: dashboardController.toggleLeftTurn()
            }
        }

        Image {
            id: rightTurnSignal
            x: 1920 - 305
            y: 145
            width: 130
            height: 130
            fillMode: Image.PreserveAspectFit
            source: ((dashboardController.rightTurnState || dashboardController.hazardState) && dashboardController.blinkFlag) ? "img_RIO/IMG_RIO/Img/turn_signal_right_green.png" : "img_RIO/IMG_RIO/Img/turn_signal_right_black.png"
            z: 5

            MouseArea {
                anchors.fill: parent
                onClicked: dashboardController.toggleRightTurn()
            }
        }

        // 5.6. Left Zone: Speedometer & Battery
        Item {
            x: 60
            y: 190
            width: 700
            height: 700
            z: 4

            Image {
                id: speedImgBg
                anchors.fill: parent
                source: "img_RIO/IMG_RIO/Img/ev_speedo_1.png"
                fillMode: Image.PreserveAspectFit
            }

            Image {
                id: speedImg
                anchors.fill: parent
                source: "img_RIO/IMG_RIO/Img/ev_speedo.png"
                fillMode: Image.PreserveAspectFit
                visible: false
            }

            Shape {
                id: speedShapeMask
                anchors.fill: parent
                visible: false

                ShapePath {
                    fillColor: "black"
                    strokeColor: "transparent"
                    strokeWidth: 0
                    
                    startX: speedShapeMask.width / 2
                    startY: speedShapeMask.height / 2

                    PathAngleArc {
                        centerX: speedShapeMask.width / 2
                        centerY: speedShapeMask.height / 2
                        radiusX: speedShapeMask.width / 2
                        radiusY: speedShapeMask.height / 2
                        startAngle: 135
                        sweepAngle: (270 * dashboardController.speedValue / 240.0)
                    }

                    PathLine {
                        x: speedShapeMask.width / 2
                        y: speedShapeMask.height / 2
                    }
                }
            }

            OpacityMask {
                anchors.fill: parent
                source: speedImg
                maskSource: speedShapeMask
            }

            // Digital Speed Text
            Row {
                anchors.centerIn: parent
                anchors.verticalCenterOffset: 30
                spacing: 8
                z: 5
                Text {
                    text: Math.round(dashboardController.speedValue)
                    color: "#ff0066"
                    font.pixelSize: 45
                    font.bold: true
                }
                Text {
                    text: "KM/H"
                    color: "#00ffcc"
                    font.pixelSize: 30
                    font.bold: true
                    anchors.baseline: parent.bottom
                }
            }

            // Needle
            QIndicator {
                id: needle1
                widthIndicator: 12
                heightIndicator: 280
                colorIndicator: "#00d2ff"
                x: parent.width / 2 - widthIndicator / 2
                y: parent.height / 2 - heightIndicator
                angleIndicator: dashboardController.speedAngle
                z: 2
            }

            // Battery under Speedometer (Layered and Clipped Percentage Bar)
            Item {
                id: batteryContainer
                anchors.top: parent.bottom
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.topMargin: -40
                width: 300
                height: 60
                z: 5

                Image {
                    id: batteryEmpty
                    source: "img_RIO/IMG_RIO/Img/battery_bar_empty.png"
                    anchors.fill: parent
                    fillMode: Image.PreserveAspectFit
                }

                Item {
                    id: batteryFillClip
                    width: parent.width * (dashboardController.batteryValue / 100.0)
                    height: parent.height
                    clip: true

                    Image {
                        source: "img_RIO/IMG_RIO/Img/battery_bar_fill_only.png"
                        width: batteryContainer.width
                        height: batteryContainer.height
                        fillMode: Image.Stretch
                    }
                }

                // Battery Text with black outline shadow
                Text {
                    text: dashboardController.batteryValue + " %"
                    color: "white"
                    font.pixelSize: 20
                    font.bold: true
                    anchors.centerIn: parent
                    style: Text.Outline
                    styleColor: "black"
                }
            }
        }

        // 5.7. Center Zone: Car Body & Warnings
        Item {
            id: carBodyZone
            x: 660
            y: 162
            width: 600
            height: 756
            z: 3

            // Container matching the 240x512 car size at cx=180, cy=110
            Item {
                id: carImageContainer
                x: 180
                y: 110
                width: 240
                height: 512

                // The car itself (240x512 when rotated)
                Image {
                    id: carSelf
                    source: "img_RIO/IMG_RIO/Img/car_1.png"
                    width: parent.height  // 512
                    height: parent.width  // 240
                    anchors.centerIn: parent
                    rotation: 90
                }

                // Front Left Tire Warning
                Image {
                    source: "img_RIO/IMG_RIO/Img/tire_status_warning.png"
                    width: 24
                    height: 48
                    fillMode: Image.Stretch
                    x: 2
                    y: 85
                    visible: dashboardController.flTireState && dashboardController.blinkFlag
                }

                // Front Right Tire Warning
                Image {
                    source: "img_RIO/IMG_RIO/Img/tire_status_warning.png"
                    width: 24
                    height: 48
                    fillMode: Image.Stretch
                    x: 214
                    y: 85
                    visible: dashboardController.frTireState && dashboardController.blinkFlag
                }

                // Rear Left Tire Warning
                Image {
                    source: "img_RIO/IMG_RIO/Img/tire_status_warning.png"
                    width: 24
                    height: 48
                    fillMode: Image.Stretch
                    x: 2
                    y: 379
                    visible: dashboardController.rlTireState && dashboardController.blinkFlag
                }

                // Rear Right Tire Warning
                Image {
                    source: "img_RIO/IMG_RIO/Img/tire_status_warning.png"
                    width: 24
                    height: 48
                    fillMode: Image.Stretch
                    x: 214
                    y: 379
                    visible: dashboardController.rrTireState && dashboardController.blinkFlag
                }

                // Front Left Door Warning
                Image {
                    source: "img_RIO/IMG_RIO/Img/car_door_left.png"
                    width: 307
                    height: 512
                    fillMode: Image.Stretch
                    x: -73
                    y: -20
                    visible: dashboardController.flDoorState && dashboardController.blinkFlag
                }

                // Front Right Door Warning
                Image {
                    source: "img_RIO/IMG_RIO/Img/car_door_right.png"
                    width: 307
                    height: 512
                    fillMode: Image.Stretch
                    x: 7
                    y: -20
                    visible: dashboardController.frDoorState && dashboardController.blinkFlag
                }

                // Rear Left Door Warning
                Image {
                    source: "img_RIO/IMG_RIO/Img/car_door_left.png"
                    width: 261
                    height: 435
                    fillMode: Image.Stretch
                    x: -70
                    y: 130
                    visible: dashboardController.rlDoorState && dashboardController.blinkFlag
                }

                // Rear Right Door Warning
                Image {
                    source: "img_RIO/IMG_RIO/Img/car_door_right.png"
                    width: 261
                    height: 435
                    fillMode: Image.Stretch
                    x: 50
                    y: 130
                    visible: dashboardController.rrDoorState && dashboardController.blinkFlag
                }

                // --- INTERACTIVE MOUSEAREAS FOR TOGGLING TIRES & DOORS ---
                // Tires hitboxes
                MouseArea {
                    x: 2 - 13
                    y: 85 - 1
                    width: 50
                    height: 50
                    onClicked: dashboardController.toggleFlTire()
                }
                MouseArea {
                    x: 214 - 13
                    y: 85 - 1
                    width: 50
                    height: 50
                    onClicked: dashboardController.toggleFrTire()
                }
                MouseArea {
                    x: 2 - 13
                    y: 379 - 1
                    width: 50
                    height: 50
                    onClicked: dashboardController.toggleRlTire()
                }
                MouseArea {
                    x: 214 - 13
                    y: 379 - 1
                    width: 50
                    height: 50
                    onClicked: dashboardController.toggleRrTire()
                }

                // Doors hitboxes
                MouseArea {
                    x: -60
                    y: 100
                    width: 180
                    height: 156
                    onClicked: dashboardController.toggleFlDoor()
                }
                MouseArea {
                    x: -60
                    y: 256
                    width: 180
                    height: 156
                    onClicked: dashboardController.toggleRlDoor()
                }
                MouseArea {
                    x: 120
                    y: 100
                    width: 180
                    height: 156
                    onClicked: dashboardController.toggleFrDoor()
                }
                MouseArea {
                    x: 120
                    y: 256
                    width: 180
                    height: 156
                    onClicked: dashboardController.toggleRrDoor()
                }
            }
        }

        // 5.8. Right Zone: Energy Gauge (kW)
        Item {
            x: 1190
            y: 220
            width: 640
            height: 640
            z: 4

            Image {
                id: energyImgBg
                anchors.fill: parent
                source: "img_RIO/IMG_RIO/Img/ev_energy_gauge.png"
                fillMode: Image.PreserveAspectFit
            }

            Image {
                id: energyImg
                anchors.fill: parent
                source: "img_RIO/IMG_RIO/Img/power_bar.png"
                fillMode: Image.PreserveAspectFit
                visible: false
            }

            Shape {
                id: energyShapeMask
                anchors.fill: parent
                visible: false

                ShapePath {
                    fillColor: "black"
                    strokeColor: "transparent"
                    strokeWidth: 0
                    
                    startX: energyShapeMask.width / 2
                    startY: energyShapeMask.height / 2

                    PathAngleArc {
                        centerX: energyShapeMask.width / 2
                        centerY: energyShapeMask.height / 2
                        radiusX: energyShapeMask.width / 2
                        radiusY: energyShapeMask.height / 2
                        startAngle: 135
                        sweepAngle: (270 * dashboardController.tachoValue / 150.0)
                    }

                    PathLine {
                        x: energyShapeMask.width / 2
                        y: energyShapeMask.height / 2
                    }
                }
            }

            OpacityMask {
                anchors.fill: parent
                source: energyImg
                maskSource: energyShapeMask
            }

            // Digital Energy Text
            Row {
                anchors.centerIn: parent
                anchors.verticalCenterOffset: 30
                spacing: 8
                z: 5
                Text {
                    text: Math.round(dashboardController.tachoValue)
                    color: "#ffcc00"
                    font.pixelSize: 45
                    font.bold: true
                }
                Text {
                    text: "kW"
                    color: "#00ff88"
                    font.pixelSize: 30
                    font.bold: true
                    anchors.baseline: parent.bottom
                }
            }

            // Needle
            QIndicator {
                id: needle2
                widthIndicator: 12
                heightIndicator: 280
                colorIndicator: "#00ff88"
                x: parent.width / 2 - widthIndicator / 2
                y: parent.height / 2 - heightIndicator
                angleIndicator: dashboardController.tachoAngle
                z: 2
            }
        }
        
        // 5.9. Bottom Dock (Warning/Light Indicators)
        Rectangle {
            id: dockBg
            x: 460
            y: 930
            width: 1000
            height: 120
            color: "#0B0E14"
            radius: 20
            border.color: "#182232"
            border.width: 1.5
            opacity: 0.85
            z: 4

            Row {
                spacing: 35
                anchors.centerIn: parent
                
                // Seatbelt Indicator
                Image {
                    source: (dashboardController.seatbeltState && dashboardController.blinkFlag) ? "img_RIO/IMG_RIO/Img/seatbelt_red.png" : "img_RIO/IMG_RIO/Img/seatbelt_black.png"
                    width: 65
                    fillMode: Image.PreserveAspectFit
                    MouseArea {
                        anchors.fill: parent
                        onClicked: dashboardController.toggleSeatbelt()
                    }
                }
                // ASL Indicator
                Image {
                    source: (dashboardController.aslState && dashboardController.blinkFlag) ? "img_RIO/IMG_RIO/Img/asl_stylized_on.png" : "img_RIO/IMG_RIO/Img/asl_stylized_off.png"
                    width: 65
                    fillMode: Image.PreserveAspectFit
                    MouseArea {
                        anchors.fill: parent
                        onClicked: dashboardController.toggleAsl()
                    }
                }
                // Hazard Indicator
                Image {
                    source: (dashboardController.hazardState && dashboardController.blinkFlag) ? "img_RIO/IMG_RIO/Img/hazard_stylized_on.png" : "img_RIO/IMG_RIO/Img/hazard_stylized_off.png"
                    width: 65
                    fillMode: Image.PreserveAspectFit
                    MouseArea {
                        anchors.fill: parent
                        onClicked: dashboardController.toggleHazard()
                    }
                }

                // Engine/Cos Indicator
                Image {
                    source: dashboardController.cosState ? "img_RIO/IMG_RIO/Img/light_cos_on.png" : "img_RIO/IMG_RIO/Img/light_cos_off.png"
                    width: 65
                    fillMode: Image.PreserveAspectFit
                    MouseArea {
                        anchors.fill: parent
                        onClicked: dashboardController.toggleCos()
                    }
                }
                // High Beam (Pha) Indicator
                Image {
                    source: dashboardController.phaState ? "img_RIO/IMG_RIO/Img/light_pha_on.png" : "img_RIO/IMG_RIO/Img/light_pha_off.png"
                    width: 65
                    fillMode: Image.PreserveAspectFit
                    MouseArea {
                        anchors.fill: parent
                        onClicked: dashboardController.togglePha()
                    }
                }
                // Fog Indicator
                Image {
                    source: dashboardController.fogState ? "img_RIO/IMG_RIO/Img/light_fog_on.png" : "img_RIO/IMG_RIO/Img/light_fog_off.png"
                    width: 65
                    fillMode: Image.PreserveAspectFit
                    MouseArea {
                        anchors.fill: parent
                        onClicked: dashboardController.toggleFog()
                    }
                }
            }
        }
    } // End MainContainer

    // --- 6. DEBUG CONTROLS CONTROLLER (SEMI-TRANSPARENT OVERLAY) ---

    Column {
        anchors.right: parent.right
        anchors.verticalCenter: parent.verticalCenter
        anchors.margins: 20
        spacing: 20
        z: 10
        opacity: 0.3

        QSlider {
            id: speedSlider
            widthProgressBar: 150
            heightProgressBar: 10
            sizePoint: 12
            colorBackground: "#1E1E1E"
            colorTimeLine: "#00C2FF"
            colorPoint: "white"
            onPositionPointChanged: dashboardController.setSpeedFromSlider(positionPoint, widthProgressBar)
        }
        QSlider {
            id: tachoSlider
            widthProgressBar: 150
            heightProgressBar: 10
            sizePoint: 12
            colorBackground: "#1E1E1E"
            colorTimeLine: "#00FF88"
            colorPoint: "white"
            onPositionPointChanged: dashboardController.setTachoFromSlider(positionPoint, widthProgressBar)
        }
        QSlider {
            id: batterySlider
            widthProgressBar: 150
            heightProgressBar: 10
            sizePoint: 12
            colorBackground: "#1E1E1E"
            colorTimeLine: "#FF3232"
            colorPoint: "white"
            onPositionPointChanged: dashboardController.setBatteryFromSlider(positionPoint, widthProgressBar)
        }
    }
}
