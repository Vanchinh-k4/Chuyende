import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

Window {
    id: root
    visible: true
    width: 1920
    height: 720
    title: "Suzuki Digital Instrument Cluster"
    color: "black"

    // Background
    Image {
        anchors.fill: parent
        source: "qrc:/Panel.png"
        fillMode: Image.PreserveAspectFit
    }
    // ====================== TOP BAR ======================
    Image {
        id: topBar
        anchors.top: parent.top
        anchors.horizontalCenter: parent.horizontalCenter
        source: "qrc:/Top Bar.png"
        width: parent.width * 0.96
    }

    RowLayout {
        anchors.top: topBar.top
        anchors.left: topBar.left
        anchors.right: topBar.right
        anchors.margins: 25
        spacing: 20

        Text {
            text: "12°C"
            color: "white"
            font.pixelSize: 28
            font.bold: true
        }

        Image {
            source: "qrc:/icons/cloud.svg"
            width: 36
            height: 36
        }

        Text {
            text: "Suzuki"
            color: "white"
            font.pixelSize: 42
            font.bold: true
            Layout.fillWidth: true
            horizontalAlignment: Text.AlignHCenter
        }

        Text {
            text: "12:14 AM"
            color: "white"
            font.pixelSize: 28
            font.bold: true
        }
    }

    // ====================== LEFT GAUGE (Eco / Tachometer) ======================
    Item {
        id: leftGauge
        anchors.left: parent.left
        anchors.leftMargin: 90
        anchors.verticalCenter: parent.verticalCenter
        width: 420
        height: 420

        Image {
            anchors.fill: parent
            source: "qrc:/Tacometer.png"
            fillMode: Image.PreserveAspectFit
        }

        // Kim trái
        Image {
            id: leftNeedle
            source: "qrc:/icons/Vector 1.png"
            anchors.centerIn: parent
            anchors.horizontalCenterOffset: -10
            width: 210
            height: 18
            transformOrigin: Item.Left
            rotation: -130
        }

        Text {
            anchors.bottom: parent.bottom
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottomMargin: 65
            text: "Eco"
            color: "#00ff88"
            font.pixelSize: 34
            font.bold: true
        }
    }

    // ====================== RIGHT GAUGE (Speedometer) ======================
    Item {
        id: rightGauge
        anchors.right: parent.right
        anchors.rightMargin: 90
        anchors.verticalCenter: parent.verticalCenter
        width: 420
        height: 420

        Image {
            anchors.fill: parent
            source: "qrc:/Speedometer.png"
            fillMode: Image.PreserveAspectFit
        }

        // Kim phải
        Image {
            id: rightNeedle
            source: "qrc:/icons/Vector 2.png"
            anchors.centerIn: parent
            anchors.horizontalCenterOffset: -10
            width: 210
            height: 18
            transformOrigin: Item.Left
            rotation: -120
        }

        Text {
            anchors.bottom: parent.bottom
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottomMargin: 55
            text: "km/h"
            color: "white"
            font.pixelSize: 26
        }
    }

    // ====================== CENTER NAVIGATION ======================
    Item {
        anchors.centerIn: parent
        width: 680
        height: 460

        // Road background
        Image {
            anchors.fill: parent
            source: "qrc:/icons/Road/road3.svg"
            opacity: 0.95
        }

        // Lead Car
        Image {
            source: "qrc:/icons/Road/car.png"
            width: 72
            height: 48
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: parent.top
            anchors.topMargin: 110
        }

        // Ego Car
        Image {
            id: egoCar
            source: "qrc:/icons/Road/car.png"
            width: 85
            height: 55
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottom: parent.bottom
            anchors.bottomMargin: 95
        }

        // Turn Arrow
        Image {
            source: "qrc:/icons/Road/mdi_turn-right-bold.svg"
            width: 72
            height: 72
            anchors.top: parent.top
            anchors.right: parent.right
            anchors.margins: 40
        }

        // Distance to turn
        Rectangle {
            anchors.top: parent.top
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.topMargin: 25
            width: 220
            height: 68
            color: "#000000dd"
            radius: 10

            Text {
                anchors.centerIn: parent
                text: "372 m"
                color: "white"
                font.pixelSize: 38
                font.bold: true
            }
        }

        // Speed Limit
        Image {
            source: "qrc:/icons/Road/SpeedLimit.svg"
            width: 85
            height: 85
            anchors.left: parent.left
            anchors.top: parent.top
            anchors.margins: 30
        }

        // Bottom Info
        Row {
            anchors.bottom: parent.bottom
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottomMargin: 40
            spacing: 60

            Column {
                Text {
                    text: "90"
                    color: "#00ddff"
                    font.pixelSize: 52
                    font.bold: true
                    horizontalAlignment: Text.AlignHCenter
                }
                Text {
                    text: "km/h"
                    color: "white"
                    font.pixelSize: 20
                    horizontalAlignment: Text.AlignHCenter
                }
            }

            Column {
                Text { text: "26 KM"; color: "white"; font.pixelSize: 26 }
                Text { text: "22 Min"; color: "white"; font.pixelSize: 26 }
            }
        }
    }

    // Steering Wheel Icon
    Image {
        source: "qrc:/icons/Road/mingcute_steering-wheel-fill.svg"
        width: 90
        height: 90
        anchors.top: parent.top
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.topMargin: 135
    }

    // ====================== ANIMATIONS ======================
    RotationAnimator {
        id: leftAnimator
        target: leftNeedle
        duration: 700
        easing.type: Easing.OutQuad
    }

    RotationAnimator {
        id: rightAnimator
        target: rightNeedle
        duration: 600
        easing.type: Easing.OutQuad
    }

    // ====================== FUNCTIONS ======================
    function updateSpeed(kmh) {
        // -120° = 0 km/h    →   120° = 200 km/h
        var angle = -120 + (kmh / 200) * 240
        rightAnimator.to = Math.max(-120, Math.min(120, angle))
        rightAnimator.restart()
    }

    function updateRpm(rpm) {
        // -130° = 0 RPM    →   130° = 8000 RPM
        var angle = -130 + (rpm / 8000) * 260
        leftAnimator.to = Math.max(-130, Math.min(130, angle))
        leftAnimator.restart()
    }

    // Test animation khi mở ứng dụng
    Component.onCompleted: {
        updateSpeed(95)   // 95 km/h
        updateRpm(2850)   // 2850 RPM
    }

    // ====================== ICONS LEFT & RIGHT ======================
    // Left side icons
    Column {
        anchors.left: leftGauge.right
        anchors.leftMargin: 30
        anchors.top: parent.top
        anchors.topMargin: 160
        spacing: 18

        Repeater {
            model: [
                "mdi_car-battery.svg",
                "mdi_oil.svg",
                "ph_engine-bold.svg",
                "mdi_car-handbrake.svg"
            ]
            Image {
                source: "qrc:/icons/icons-left/" + modelData
                width: 52
                height: 52
            }
        }
    }

    // Right side icons
    Column {
        anchors.right: rightGauge.left
        anchors.rightMargin: 30
        anchors.top: parent.top
        anchors.topMargin: 160
        spacing: 18

        Repeater {
            model: [
                "mdi_seatbelt.svg",
                "mdi_car-brake-parking.svg",
                "mdi_car-light-high.svg"
            ]
            Image {
                source: "qrc:/icons/icons-right/" + modelData
                width: 52
                height: 52
            }
        }
    }
}
