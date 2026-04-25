import QtQuick
import QtQuick.Window
import "Common"

Window {
    width: 1280
    height: 800
    visible: true
    title: "ModelView"

    property bool isLight: true

    Item {
        anchors.fill: parent

        // Background
        Image {
            anchors.fill: parent
            source: toggleBtn.statusBtn
                    ? "qrc:/Img/lightBg.png"
                    : "qrc:/Img/darkBg.png"
        }

        // ================= TOP BAR =================
        Image {
            id: topBar
            height: 80
            anchors.right: parent.right
            anchors.top: parent.top
            anchors.horizontalCenter: parent.horizontalCenter

            source: "qrc:/Img/" + (isLight ? "top_light.png" : "top_dark.png")
        }

        // Bluetooth icon
                Image {
                    width: 60
                    height: 60
                    anchors.centerIn: topBar
                    source: "qrc:/Img/" + (isLight ? "iconBltBlack.png" : "iconBltWhite.png")
                }

        Row {
            spacing: 15

            anchors.top: topBar.bottom
            anchors.topMargin: 10
            anchors.horizontalCenter: parent.horizontalCenter   // 🔥 center toàn bộ

            // TEXT: Theme
            Text {
                text: "Theme"
                color: "orange"
                font.pixelSize: 20
            }

            // TEXT: Light
            Text {
                text: "Light"
                color: isLight ? "orange" : "#888"
                font.pixelSize: 20
            }

            // Toggle Button
            QToggleButton {
                id: toggleBtn
                statusBtn: isLight
                colorButton: "orange"
                widthBtn: 64
                heightBtn: 34

                onClicked: {
                    isLight = statusBtn
                }
            }

            // TEXT: Dark
            Text {
                text: "Dark"
                color:"orange"
                font.pixelSize: 20
            }
        }

        // ================= INPUT =================
        Row {
            spacing: 20
            anchors.top: topBar.bottom
            anchors.topMargin: 50
            anchors.horizontalCenter: parent.horizontalCenter

            // MAC
            QTextBox {
                id: macBox
                widthBox: 400
                heightBox: 50
            }

            // NAME
            QTextBox {
                id: nameBox
                widthBox: 400
                heightBox: 50
            }

            // ADD BUTTON
            Rectangle {
                width: 60
                height: 50
                color: "orange"
                radius: 5

                Text {
                    anchors.centerIn: parent
                    text: "ADD"
                    color: "black"
                    font.pixelSize: 20
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: {
                        if (macBox.text !== "" && nameBox.text !== "") {
                            deviceModel.addDevice(macBox.text, nameBox.text)
                        }
                    }
                }
            }
        }

        // ================= LIST =================
        Rectangle {
            width: 1180
            height: 550
            anchors.bottom: parent.bottom
            anchors.bottomMargin: 50
            anchors.horizontalCenter: parent.horizontalCenter

            color: "#00000055"
            border.color: "#888"

            ListView {
                anchors.fill: parent
                anchors.margins: 20
                spacing: 10

                model: deviceModel

                delegate: QDelegateBox {
                    width: parent.width

                    textIndex: index + 1
                    textMacID: model.mac
                    textNameDevice: model.name
                }
            }
        }
    }
}