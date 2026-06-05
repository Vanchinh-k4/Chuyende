import QtQuick 2.15

// ActiveCallOverlay: Màn hình khi đang trong cuộc gọi
Item {
    id: root
    anchors.fill: parent
    visible: backend && backend.callActive
    z: 90

    property var backend: null

    Rectangle {
        anchors.fill: parent
        color: "#000000"
        opacity: 0.75
        gradient: Gradient {
            orientation: Gradient.Vertical
            GradientStop { position: 0.0; color: "#001a0a" }
            GradientStop { position: 1.0; color: "#000000" }
        }
    }

    Column {
        anchors.centerIn: parent
        spacing: 16

        Rectangle {
            anchors.horizontalCenter: parent.horizontalCenter
            width: 80; height: 80; radius: 40
            color: "#0d2a1a"
            border.color: "#2ecc71"
            border.width: 2

            Text {
                anchors.centerIn: parent
                text: backend && backend.callerName.length > 0 ? backend.callerName[0].toUpperCase() : "?"
                color: "#ffffff"
                font.pixelSize: 34
                font.bold: true
            }
        }

        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: backend ? backend.callerName : ""
            color: "#ffffff"
            font.pixelSize: 24
            font.bold: true
        }

        // Duration counter
        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: {
                if (!backend) return "00:00"
                var d = backend.callDuration
                var m = Math.floor(d / 60).toString().padStart(2, "0")
                var s = (d % 60).toString().padStart(2, "0")
                return m + ":" + s
            }
            color: "#2ecc71"
            font.pixelSize: 28
            font.bold: true
            font.family: "Monospace"
        }

        // Audio waveform animation (decorative)
        Row {
            anchors.horizontalCenter: parent.horizontalCenter
            spacing: 4
            Repeater {
                model: 9
                Rectangle {
                    required property int index
                    width: 4
                    color: "#2ecc71"
                    radius: 2
                    property real targetHeight: 10 + Math.random() * 30

                    SequentialAnimation on height {
                        running: root.visible
                        loops: Animation.Infinite
                        PauseAnimation { duration: index * 80 }
                        SequentialAnimation {
                            NumberAnimation { to: targetHeight; duration: 300 + Math.random() * 200; easing.type: Easing.InOutSine }
                            NumberAnimation { to: 8;            duration: 300 + Math.random() * 200; easing.type: Easing.InOutSine }
                        }
                    }
                }
            }
        }

        // End call button
        Item {
            anchors.horizontalCenter: parent.horizontalCenter
            width: 64; height: 64

            Rectangle {
                anchors.fill: parent
                radius: 32
                color: endCallMA.pressed ? "#c0392b" : "#e74c3c"

                Text { anchors.centerIn: parent; text: "📵"; font.pixelSize: 24 }
                Behavior on color { ColorAnimation { duration: 100 } }
            }
            Text {
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.top: parent.bottom; anchors.topMargin: 4
                text: "Kết thúc"
                color: "#ff8888"
                font.pixelSize: 12
            }
            MouseArea {
                id: endCallMA
                anchors.fill: parent
                onClicked: if (backend) backend.endCall()
            }
        }
    }
}
