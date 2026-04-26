import QtQuick 2.12
import QtQuick.Window 2.12
import "Common"

Window {
    width: 1280
    height: 800
    visible: true

    property bool isLight: true


    Item {
        id: rootUI

        // kích thước gốc theo thiết kế (ảnh của bạn)
        width: 1920
        height: 1200

        anchors.centerIn: parent

        // scale để fit window
        scale: Math.min(parent.width / width, parent.height / height)

        // ===== Background =====
        Image {
            anchors.fill: parent
            source: isLight ? "Img/darkBg.png" :  "Img/lightBg.png"
            fillMode: Image.PreserveAspectFit
        }

        // ===== Top Light (đè lên) =====
        Image {
            id: topLight
            source: isLight ? "Img/top_dark.png" : "Img/top_light.png"

            anchors.top: parent.top
            anchors.horizontalCenter: parent.horizontalCenter
            fillMode: Image.PreserveAspectFit

            // ===== Icon ở giữa =====
            Image {
                source: isLight ? "Img/iconBltWhite.png"  : "Img/iconBltBlack.png"

                anchors.centerIn: parent
                fillMode: Image.PreserveAspectFit
            }
        }

        QToggleButton {
            id: toggleBtn
            x: 1000
            y: 150
            statusBtn: isLight
            onToggled: {
                isLight = status
            }

        }

        Text {
            text: "THEME: LIGHT"
            color: "white"

            anchors.verticalCenter: toggleBtn.verticalCenter
            anchors.right: toggleBtn.left
            anchors.rightMargin: 10
        }

        Text {
            text: "DARK"
            color: "white"

            anchors.verticalCenter: toggleBtn.verticalCenter
            anchors.left: toggleBtn.right
            anchors.leftMargin: 10
        }

        Text {
            text: "MAC:"
            color: "white"
            x: 150
            y:218
        }

        QTextBox {
            id: txtMac
            x: 200
            y: 200
            width: 500
        }

        Text {
            text: "NAME:"
            color: "white"
            x: 750
            y:218
        }

        QTextBox {
            id: txtName

            x: 800
            y: 200
            width: 500
        }

        Qbutton {
            x: 1350
            y: 200
            colorButton: "orange"

            onClicked: {

                var mac = txtMac.text
                var name = txtName.text

                if (mac === "" || name === "") {
                    console.log("EMPTY INPUT")
                    return
                }

                deviceModel.addDevice(mac, name)

                txtMac.text = ""
                txtName.text = ""
            }
        }

        Rectangle {
                id: listFrame

                x: 50
                y: 300
                width: 1800
                height: 750

                color: "transparent"
                border.width: 2
                border.color: "orange"
                radius: 8

                // ===== ListView =====
                ListView {
                    id: listView
                    anchors.fill: parent
                    anchors.margins: 10

                    model: deviceModel

                    // quan trọng: item thêm vào từ trên xuống
                    verticalLayoutDirection: ListView.TopToBottom
                    clip: true

                    delegate: QDelegateBox {
                        anchors.horizontalCenter: parent.horizontalCenter

                        widthBoxItem1: 80
                        widthBoxItem2: 300
                        widthBoxItem3: 300
                        heightBox: 50
                        fontSize: 22
                        textIndex: index + 1
                        textMacID: macID
                        textNameDevice: nameDevice
                    }
                }
            }

        }
}

