import QtQuick 2.15

// ActiveCallOverlay: Màn hình khi đang trong cuộc gọi
Item {
    id: root
    anchors.fill: parent
    visible: backend && backend.callActive
    z: 90

    property var backend: null
    property bool darkMode: true

    Rectangle {
        anchors.fill: parent
        color: darkMode ? "#060e0a" : "#f0faf5"
        opacity: darkMode ? 0.88 : 0.92
    }

    Column {
        anchors.centerIn: parent
        spacing: 14

        // Avatar
        Rectangle {
            anchors.horizontalCenter: parent.horizontalCenter
            width: 72; height: 72; radius: 36
            color: darkMode ? "#0d1a12" : "#d4f0e4"
            border.color: darkMode ? Qt.rgba(0.3,0.65,0.45,0.35) : Qt.rgba(0.1,0.5,0.3,0.4)
            border.width: 1.5
            Text {
                anchors.centerIn: parent
                text: backend && backend.callerName.length > 0 ? backend.callerName[0].toUpperCase() : "?"
                color: darkMode ? "#8ab8a0" : "#1a5a38"
                font.pixelSize: 28; font.bold: true; font.family: "Ubuntu"
            }
        }
        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: backend ? backend.callerName : ""
            color: darkMode ? "#c0d0c8" : "#1a2840"
            font.pixelSize: 20; font.family: "Ubuntu"; font.weight: Font.Medium
        }
        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: {
                if (!backend) return "00:00"
                var d = backend.callDuration
                var m = Math.floor(d / 60).toString().padStart(2, "0")
                var s = (d % 60).toString().padStart(2, "0")
                return m + ":" + s
            }
            color: darkMode ? "#48bb78" : "#1a7a44"
            font.pixelSize: 26; font.bold: true; font.family: "Ubuntu"
        }

        // Waveform - màu nhạt hơn
        Row {
            anchors.horizontalCenter: parent.horizontalCenter
            spacing: 3
            Repeater {
                model: 9
                Rectangle {
                    required property int index
                    width: 3; radius: 2
                    color: "#2d6e4a"
                    property real targetH: 8 + Math.random() * 24

                    SequentialAnimation on height {
                        running: root.visible; loops: Animation.Infinite
                        PauseAnimation { duration: index * 90 }
                        SequentialAnimation {
                            NumberAnimation { to: targetH;  duration: 280 + Math.random() * 160; easing.type: Easing.InOutSine }
                            NumberAnimation { to: 6; duration: 280 + Math.random() * 160; easing.type: Easing.InOutSine }
                        }
                    }
                }
            }
        }

        // Nút kết thúc
        Item {
            anchors.horizontalCenter: parent.horizontalCenter
            width: 58; height: 58

            Rectangle {
                anchors.fill: parent; radius: 29
                color: endCallMA.pressed ? "#4a1515" : "#2c1010"
                border.color: Qt.rgba(0.7, 0.2, 0.2, 0.35); border.width: 1
                Behavior on color { ColorAnimation { duration: 100 } }

                Text { anchors.centerIn: parent; text: "⊘"; font.pixelSize: 22; color: "#c04040" }
            }
            Text {
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.top: parent.bottom; anchors.topMargin: 5
                text: "Kết thúc"; color: "#6a4040"; font.pixelSize: 11
            }
            MouseArea { id: endCallMA; anchors.fill: parent; onClicked: if (backend) backend.endCall() }
        }
    }
}
