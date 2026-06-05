import QtQuick 2.15
import "."

// CallPopup: Popup toàn màn hình khi có cuộc gọi đến
Item {
    id: root
    anchors.fill: parent
    visible: backend && backend.callPopupVisible
    z: 100

    property var backend: null

    // Nền mờ
    Rectangle {
        anchors.fill: parent
        color: "#000000"
        opacity: 0.88

        // Gradient overlay
        Rectangle {
            anchors.fill: parent
            gradient: Gradient {
                orientation: Gradient.Vertical
                GradientStop { position: 0.0; color: "#1a0a2e" }
                GradientStop { position: 0.5; color: "#0a0a1a" }
                GradientStop { position: 1.0; color: "#000000" }
            }
            opacity: 0.9
        }
    }

    // Hiệu ứng sóng ripple khi đổ chuông
    Repeater {
        model: 3
        delegate: Rectangle {
            required property int index
            anchors.centerIn: parent
            width:  200 + index * 80
            height: width
            radius: width / 2
            color: "transparent"
            border.color: "#4455ff"
            border.width: 1.5
            opacity: 0

            SequentialAnimation on opacity {
                running: root.visible
                loops: Animation.Infinite
                PauseAnimation { duration: index * 600 }
                SequentialAnimation {
                    NumberAnimation { to: 0.5; duration: 400  }
                    NumberAnimation { to: 0.0; duration: 1200 }
                }
            }
            SequentialAnimation on scale {
                running: root.visible
                loops: Animation.Infinite
                PauseAnimation { duration: index * 600 }
                NumberAnimation { from: 0.6; to: 1.2; duration: 1600; easing.type: Easing.OutQuad }
            }
        }
    }

    // Card chính
    Column {
        anchors.centerIn: parent
        spacing: 24

        // Avatar caller
        Rectangle {
            anchors.horizontalCenter: parent.horizontalCenter
            width: 100; height: 100; radius: 50
            color: "#2a3050"
            border.color: "#5566ff"
            border.width: 3

            Text {
                anchors.centerIn: parent
                text: backend && backend.callerName.length > 0 ? backend.callerName[0].toUpperCase() : "?"
                color: "#ffffff"
                font.pixelSize: 44
                font.bold: true
            }
        }

        // Tên người gọi
        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: backend ? backend.callerName : ""
            color: "#ffffff"
            font.pixelSize: 32
            font.bold: true
        }

        // Số điện thoại
        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: backend ? backend.callerNumber : ""
            color: "#aaaacc"
            font.pixelSize: 18
        }

        // Label "Incoming Call"
        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: "Incoming Call"
            color: "#7788ff"
            font.pixelSize: 15
            font.letterSpacing: 2
        }

        // Countdown
        Rectangle {
            anchors.horizontalCenter: parent.horizontalCenter
            width: 120; height: 36; radius: 18
            color: Qt.rgba(0.4, 0.4, 1, 0.15)
            border.color: "#5566ff"
            border.width: 1

            Text {
                anchors.centerIn: parent
                text: "Auto-reject: " + (backend ? backend.callCountdown : 30) + "s"
                color: "#aaaaff"
                font.pixelSize: 13
            }
        }

        // Nút Nghe + Từ chối
        Row {
            anchors.horizontalCenter: parent.horizontalCenter
            spacing: 60

            // Từ chối
            Item {
                width: 80; height: 80

                Rectangle {
                    anchors.fill: parent
                    radius: 40
                    color: rejectMA.pressed ? "#c0392b" : "#e74c3c"

                    gradient: Gradient {
                        GradientStop { position: 0.0; color: rejectMA.pressed ? "#c0392b" : "#ff5544" }
                        GradientStop { position: 1.0; color: "#c0392b" }
                    }

                    Text {
                        anchors.centerIn: parent
                        text: "📵"
                        font.pixelSize: 28
                    }

                    Behavior on color { ColorAnimation { duration: 100 } }
                }
                Text {
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.top: parent.bottom; anchors.topMargin: 6
                    text: "Từ chối"
                    color: "#ff8888"
                    font.pixelSize: 13
                }
                MouseArea {
                    id: rejectMA
                    anchors.fill: parent
                    onClicked: if (backend) backend.rejectCall()
                }
            }

            // Nghe
            Item {
                width: 80; height: 80

                Rectangle {
                    anchors.fill: parent
                    radius: 40
                    gradient: Gradient {
                        GradientStop { position: 0.0; color: answerMA.pressed ? "#1e8449" : "#2ecc71" }
                        GradientStop { position: 1.0; color: "#1a7a3a" }
                    }

                    // Pulse khi đang chờ
                    SequentialAnimation on scale {
                        running: root.visible
                        loops: Animation.Infinite
                        NumberAnimation { to: 1.08; duration: 500; easing.type: Easing.InOutSine }
                        NumberAnimation { to: 1.0;  duration: 500; easing.type: Easing.InOutSine }
                    }

                    Text {
                        anchors.centerIn: parent
                        text: "📞"
                        font.pixelSize: 28
                    }
                }
                Text {
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.top: parent.bottom; anchors.topMargin: 6
                    text: "Nghe"
                    color: "#88ff88"
                    font.pixelSize: 13
                }
                MouseArea {
                    id: answerMA
                    anchors.fill: parent
                    onClicked: if (backend) backend.answerCall()
                }
            }
        }
    }

    // Entrance animation
    NumberAnimation on opacity {
        running: root.visible
        from: 0; to: 1
        duration: 300
        easing.type: Easing.OutCubic
    }
}
