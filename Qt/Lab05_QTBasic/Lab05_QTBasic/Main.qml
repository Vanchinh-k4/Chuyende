import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import QtQuick.Window 2.15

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
        source: "qrc:/images/Panel.png"
        fillMode: Image.PreserveAspectFit
    }

    // Top Bar
    Image {
        id: topBar
        anchors.top: parent.top
        anchors.horizontalCenter: parent.horizontalCenter
        source: "qrc:/images/Top Bar.png"
        width: parent.width * 0.96
    }

    RowLayout {
        anchors.top: topBar.top
        anchors.left: topBar.left
        anchors.right: topBar.right
        anchors.margins: 25
        spacing: 20

        Text { text: "12°C"; color: "white"; font.pixelSize: 28; font.bold: true }
        Image { source: "qrc:/images/icons/cloud.svg"; width: 36; height: 36 }

        Text {
            text: "Suzuki"
            color: "white"
            font.pixelSize: 42
            font.bold: true
            Layout.fillWidth: true
            horizontalAlignment: Text.AlignHCenter
        }

        Text { text: "12:14 AM"; color: "white"; font.pixelSize: 28; font.bold: true }
    }

    // Left Gauge
    Item {
        id: leftGauge
        anchors.left: parent.left
        anchors.leftMargin: 90
        anchors.verticalCenter: parent.verticalCenter
        width: 420
        height: 420

        Image { anchors.fill: parent; source: "qrc:/images/Tacometer.png"; fillMode: Image.PreserveAspectFit }

        Image {
            id: leftNeedle
            source: "qrc:/images/icons/Vector 1.png"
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
            text: "Eco"; color: "#00ff88"; font.pixelSize: 34; font.bold: true
        }
    }

    // Right Gauge
    Item {
        id: rightGauge
        anchors.right: parent.right
        anchors.rightMargin: 90
        anchors.verticalCenter: parent.verticalCenter
        width: 420
        height: 420

        Image { anchors.fill: parent; source: "qrc:/images/Speedometer.png"; fillMode: Image.PreserveAspectFit }

        Image {
            id: rightNeedle
            source: "qrc:/images/icons/Vector 2.png"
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
            text: "km/h"; color: "white"; font.pixelSize: 26
        }
    }

    // Center Navigation
    Item {
        anchors.centerIn: parent
        width: 680
        height: 460

        Image {
            anchors.fill: parent
            source: "qrc:/images/icons/Road/road3.svg"
            opacity: 0.95
        }

        Image {
            source: "qrc:/images/icons/Road/car.png"
            width: 72; height: 48
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: parent.top
            anchors.topMargin: 110
        }

        Image {
            source: "qrc:/images/icons/Road/car.png"
            width: 85; height: 55
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottom: parent.bottom
            anchors.bottomMargin: 95
        }

        Image {
            source: "qrc:/images/icons/Road/mdi_turn-right-bold.svg"
            width: 72; height: 72
            anchors.top: parent.top
            anchors.right: parent.right
            anchors.margins: 40
        }

        Rectangle {
            anchors.top: parent.top
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.topMargin: 25
            width: 220; height: 68
            color: "#000000dd"; radius: 10

            Text {
                anchors.centerIn: parent
                text: "372 m"
                color: "white"
                font.pixelSize: 38
                font.bold: true
            }
        }
    }

    // Steering Wheel
    Image {
        source: "qrc:/images/icons/Road/mingcute_steering-wheel-fill.svg"
        width: 90; height: 90
        anchors.top: parent.top
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.topMargin: 135
    }

    // Animations
    RotationAnimator { id: leftAnimator;  target: leftNeedle;  duration: 700; easing.type: Easing.OutQuad }
    RotationAnimator { id: rightAnimator; target: rightNeedle; duration: 600; easing.type: Easing.OutQuad }

    function updateSpeed(kmh) {
        var angle = -120 + (kmh / 200) * 240
        rightAnimator.to = Math.max(-120, Math.min(120, angle))
        rightAnimator.restart()
    }

    function updateRpm(rpm) {
        var angle = -130 + (rpm / 8000) * 260
        leftAnimator.to = Math.max(-130, Math.min(130, angle))
        leftAnimator.restart()
    }

    Component.onCompleted: {
        updateSpeed(95)
        updateRpm(2850)
    }
}
