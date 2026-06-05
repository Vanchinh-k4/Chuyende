import QtQuick 2.15

// MessagePopupStack: Hiển thị tối đa 3 popup tin nhắn nhỏ ở góc phải
Item {
    id: root
    anchors.fill: parent
    z: 80

    property var backend: null
    property bool darkMode: true

    ListView {
        id: msgListView
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        anchors.rightMargin: 14
        anchors.bottomMargin: 14
        width: 280
        height: Math.min((backend ? backend.activeMessages.length : 0), 3) * (72 + 8)
        spacing: 8
        verticalLayoutDirection: ListView.BottomToTop
        interactive: false
        model: backend ? backend.activeMessages : []

        delegate: Item {
            id: msgItem
            required property var modelData
            required property int index
            width: 280; height: 72

            opacity: 0; x: 30
            NumberAnimation on opacity { running: true; from: 0; to: 1; duration: 240; easing.type: Easing.OutCubic }
            NumberAnimation on x      { running: true; from: 30; to: 0; duration: 240; easing.type: Easing.OutCubic }

            Rectangle {
                anchors.fill: parent
                radius: 8
                color: darkMode ? "#161d2a" : "#ffffff"
                border.color: darkMode ? Qt.rgba(1,1,1,0.13) : Qt.rgba(0,0,0,0.10); border.width: 1

                // Không dùng gradient ngang loè loẹt, chỉ subtle top highlight
                Rectangle {
                    anchors.top: parent.top; anchors.left: parent.left; anchors.right: parent.right
                    height: parent.height / 2; radius: parent.radius
                    color: Qt.rgba(1,1,1,0.02)
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: if (backend) backend.readMessageFromPopup(msgItem.index)
                }

                // Accent bar trái - xanh nhạt hơn
                Rectangle {
                    width: 3; height: parent.height - 20
                    anchors.left: parent.left; anchors.leftMargin: 0
                    anchors.verticalCenter: parent.verticalCenter
                    radius: 1.5
                    color: "#3a5fa8"
                }

                Column {
                    anchors {
                        left: parent.left; leftMargin: 12
                        right: parent.right; rightMargin: 32
                        verticalCenter: parent.verticalCenter
                    }
                    spacing: 4

                    Row {
                        spacing: 6
                        Text { text: "✉"; font.pixelSize: 11; color: darkMode ? "#5a7090" : "#8090b0" }
                        Text {
                            text: msgItem.modelData ? msgItem.modelData.sender : ""
                            color: darkMode ? "#a0b8d4" : "#1a2840"
                            font.pixelSize: 12; font.bold: true; font.family: "Ubuntu"
                        }
                        Text {
                            text: msgItem.modelData ? msgItem.modelData.time : ""
                            color: darkMode ? "#3a4455" : "#90a0b8"; font.pixelSize: 10
                        }
                    }

                    Text {
                        text: msgItem.modelData ? msgItem.modelData.content : ""
                        color: darkMode ? "#8898aa" : "#4a6080"
                        font.pixelSize: 11; font.family: "Ubuntu"
                        elide: Text.ElideRight; width: parent.width
                    }
                }

                // Nút đóng
                MouseArea {
                    id: closeArea
                    width: 26; height: 26
                    anchors.right: parent.right; anchors.rightMargin: 3
                    anchors.top: parent.top; anchors.topMargin: 3
                    hoverEnabled: true

                    Rectangle {
                        anchors.fill: parent; radius: 13
                        color: closeArea.containsMouse ? Qt.rgba(1,1,1,0.07) : "transparent"
                        Text {
                            anchors.centerIn: parent; text: "✕"
                            color: closeArea.containsMouse ? "#7a8898" : "#303848"
                            font.pixelSize: 10
                            Behavior on color { ColorAnimation { duration: 100 } }
                        }
                    }
                    onClicked: if (backend) backend.dismissMessage(msgItem.index)
                }

                Timer {
                    interval: 8000; running: true; repeat: false
                    onTriggered: if (backend) backend.dismissMessage(msgItem.index)
                }
            }
        }
    }
}
