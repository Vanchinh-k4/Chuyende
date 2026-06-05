import QtQuick 2.15

// MessagePopupStack: Hiển thị tối đa 3 popup tin nhắn nhỏ ở góc phải
Item {
    id: root
    anchors.fill: parent
    z: 80

    property var backend: null

    // Stack popup từ dưới lên, góc phải dưới - dùng ListView để stack từ dưới
    ListView {
        id: msgListView
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        anchors.rightMargin: 16
        anchors.bottomMargin: 16
        width: 300
        height: Math.min((backend ? backend.activeMessages.length : 0), 3) * (78 + 8)
        spacing: 8
        verticalLayoutDirection: ListView.BottomToTop
        interactive: false

        model: backend ? backend.activeMessages : []

        delegate: Item {
            id: msgItem
            required property var modelData
            required property int index

            width: 300
            height: 78

            // Entrance animation
            opacity: 0
            x: 40

            NumberAnimation on opacity { running: true; from: 0; to: 1; duration: 300; easing.type: Easing.OutCubic }
            NumberAnimation on x      { running: true; from: 40; to: 0; duration: 300; easing.type: Easing.OutCubic }

            Rectangle {
                anchors.fill: parent
                radius: 10
                color: "#0d1525"
                border.color: "#2244aa"
                border.width: 1

                gradient: Gradient {
                    orientation: Gradient.Horizontal
                    GradientStop { position: 0.0; color: "#0a1020" }
                    GradientStop { position: 1.0; color: "#1a2040" }
                }

                // Click vào toàn bộ popup để đọc tin nhắn
                MouseArea {
                    anchors.fill: parent
                    onClicked: if (backend) backend.readMessageFromPopup(msgItem.index)
                }

                // Accent bar trái
                Rectangle {
                    width: 4; height: parent.height - 16
                    anchors.left: parent.left
                    anchors.verticalCenter: parent.verticalCenter
                    radius: 2
                    color: "#4488ff"
                }

                Column {
                    anchors {
                        left: parent.left; leftMargin: 14
                        right: parent.right; rightMargin: 36
                        verticalCenter: parent.verticalCenter
                    }
                    spacing: 4

                    Row {
                        spacing: 6
                        Text { text: "💬"; font.pixelSize: 14 }
                        Text {
                            text: msgItem.modelData ? msgItem.modelData.sender : ""
                            color: "#88aaff"; font.pixelSize: 13; font.bold: true
                        }
                        Text {
                            text: msgItem.modelData ? msgItem.modelData.time : ""
                            color: "#666688"; font.pixelSize: 11
                        }
                    }

                    Text {
                        text: msgItem.modelData ? msgItem.modelData.content : ""
                        color: "#ccccdd"; font.pixelSize: 12
                        elide: Text.ElideRight; width: parent.width
                    }
                }

                // Nút đóng
                MouseArea {
                    id: closeArea
                    width: 28; height: 28
                    anchors.right: parent.right; anchors.rightMargin: 4
                    anchors.top: parent.top; anchors.topMargin: 4

                    Rectangle {
                        anchors.fill: parent; radius: 14
                        color: closeArea.pressed ? "#334" : "transparent"
                        Text {
                            anchors.centerIn: parent
                            text: "✕"; color: "#8888aa"; font.pixelSize: 11
                        }
                    }
                    onClicked: if (backend) backend.dismissMessage(msgItem.index)
                }

                // Auto-dismiss sau 8s
                Timer {
                    interval: 8000; running: true; repeat: false
                    onTriggered: if (backend) backend.dismissMessage(msgItem.index)
                }
            }
        }
    }
}
