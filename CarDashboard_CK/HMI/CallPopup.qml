import QtQuick 2.15
import "."

// CallPopup: Popup toàn màn hình khi có cuộc gọi đến
Item {
    id: root
    anchors.fill: parent
    visible: backend && backend.callPopupVisible
    z: 100

    property var backend: null
    property bool darkMode: true

    // Nền mờ - không gradient sặc sỡ, chỉ tối nhẹ
    Rectangle {
        anchors.fill: parent
        color: darkMode ? "#000000" : "#ffffff"
        opacity: darkMode ? 0.82 : 0.88
    }

    // Subtle vignette
    Rectangle {
        anchors.fill: parent
        gradient: Gradient {
            orientation: Gradient.Vertical
            GradientStop { position: 0.0; color: darkMode ? Qt.rgba(0.05,0.07,0.15,0.7) : Qt.rgba(0.9,0.94,1,0.8) }
            GradientStop { position: 0.5; color: "transparent" }
            GradientStop { position: 1.0; color: darkMode ? Qt.rgba(0.02,0.04,0.1,0.5) : Qt.rgba(0.85,0.9,0.98,0.6) }
        }
    }

    // Ripple sóng - màu nhạt hơn, không neon
    Repeater {
        model: 3
        delegate: Rectangle {
            required property int index
            anchors.centerIn: parent
            width: 180 + index * 70; height: width; radius: width / 2
            color: "transparent"
            border.color: Qt.rgba(0.6, 0.7, 0.9, 0.18)
            border.width: 1
            opacity: 0

            SequentialAnimation on opacity {
                running: root.visible; loops: Animation.Infinite
                PauseAnimation { duration: index * 550 }
                SequentialAnimation {
                    NumberAnimation { to: 0.6; duration: 350 }
                    NumberAnimation { to: 0.0; duration: 1100 }
                }
            }
            SequentialAnimation on scale {
                running: root.visible; loops: Animation.Infinite
                PauseAnimation { duration: index * 550 }
                NumberAnimation { from: 0.7; to: 1.25; duration: 1450; easing.type: Easing.OutQuad }
            }
        }
    }

    // Nội dung chính
    Column {
        anchors.centerIn: parent
        spacing: 20

        // Avatar
        Rectangle {
            anchors.horizontalCenter: parent.horizontalCenter
            width: 88; height: 88; radius: 44
            color: darkMode ? "#111925" : "#e8f0ff"
            border.color: darkMode ? Qt.rgba(0.6,0.7,0.9,0.3) : Qt.rgba(0.3,0.4,0.8,0.4)
            border.width: 2
            Text {
                anchors.centerIn: parent
                text: backend && backend.callerName.length > 0 ? backend.callerName[0].toUpperCase() : "?"
                color: darkMode ? "#b0c4d8" : "#2a3a6a"
                font.pixelSize: 38; font.bold: true; font.family: "Ubuntu"
            }
        }
        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: backend ? backend.callerName : ""
            color: darkMode ? "#d0dcea" : "#1a2840"
            font.pixelSize: 26; font.family: "Ubuntu"; font.weight: Font.Medium
        }
        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: backend ? backend.callerNumber : ""
            color: darkMode ? "#6a7d91" : "#5a7090"; font.pixelSize: 15; font.family: "Ubuntu"
        }
        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: "Cuộc gọi đến"
            color: darkMode ? "#4a5568" : "#7a8898"; font.pixelSize: 11
            font.letterSpacing: 1.8; font.family: "Ubuntu"
        }
        Rectangle {
            anchors.horizontalCenter: parent.horizontalCenter
            width: 110; height: 26; radius: 6
            color: darkMode ? Qt.rgba(1,1,1,0.04) : Qt.rgba(0,0,0,0.04)
            border.color: darkMode ? Qt.rgba(1,1,1,0.1) : Qt.rgba(0,0,0,0.1); border.width: 1
            Text {
                anchors.centerIn: parent
                text: "Tự từ chối: " + (backend ? backend.callCountdown : 30) + "s"
                color: darkMode ? "#4a5568" : "#7a8898"; font.pixelSize: 11; font.family: "Ubuntu"
            }
        }

        // Nút Nghe + Từ chối
        Row {
            anchors.horizontalCenter: parent.horizontalCenter
            spacing: 64

            // Từ chối
            Item {
                width: 72; height: 72

                Rectangle {
                    anchors.fill: parent; radius: 36
                    color: rejectMA.pressed
                           ? (darkMode ? "#5a1a1a" : "#f5c0c0")
                           : (darkMode ? "#3d1212" : "#fce8e8")
                    border.color: darkMode ? Qt.rgba(0.8,0.2,0.2,0.4) : Qt.rgba(0.7,0.1,0.1,0.3)
                    border.width: 1
                    Behavior on color { ColorAnimation { duration: 100 } }
                    Text { anchors.centerIn: parent; text: "⊘"; font.pixelSize: 24
                           color: darkMode ? "#d45555" : "#c03030" }
                }
                Text {
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.top: parent.bottom; anchors.topMargin: 7
                    text: "Từ chối"
                    color: darkMode ? "#7a5555" : "#b04040"; font.pixelSize: 12; font.family: "Ubuntu"
                }
                MouseArea { id: rejectMA; anchors.fill: parent; onClicked: if (backend) backend.rejectCall() }
            }

            // Nghe
            Item {
                width: 72; height: 72

                Rectangle {
                    anchors.fill: parent; radius: 36
                    color: answerMA.pressed
                           ? (darkMode ? "#1a3d25" : "#b8e8cc")
                           : (darkMode ? "#112a1a" : "#d4f0e4")
                    border.color: darkMode ? Qt.rgba(0.3,0.7,0.5,0.4) : Qt.rgba(0.1,0.5,0.3,0.4)
                    border.width: 1
                    Behavior on color { ColorAnimation { duration: 100 } }
                    SequentialAnimation on scale {
                        running: root.visible; loops: Animation.Infinite
                        NumberAnimation { to: 1.06; duration: 550; easing.type: Easing.InOutSine }
                        NumberAnimation { to: 1.0;  duration: 550; easing.type: Easing.InOutSine }
                    }
                    Text { anchors.centerIn: parent; text: "✆"; font.pixelSize: 24
                           color: darkMode ? "#5ab880" : "#1a7a44" }
                }
                Text {
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.top: parent.bottom; anchors.topMargin: 7
                    text: "Nghe"
                    color: darkMode ? "#3a7055" : "#1a6040"; font.pixelSize: 12; font.family: "Ubuntu"
                }
                MouseArea { id: answerMA; anchors.fill: parent; onClicked: if (backend) backend.answerCall() }
            }
        }
    }

    NumberAnimation on opacity {
        running: root.visible; from: 0; to: 1
        duration: 250; easing.type: Easing.OutCubic
    }
}
