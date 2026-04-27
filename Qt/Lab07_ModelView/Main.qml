import QtQuick 2.15
import QtQuick.Window 2.15

Window {
    id: root
    width: 1280
    height: 800
    visible: true
    title: qsTr("Bluetooth Manager")

    property bool isDark: false

    Image {
        id: bgImage
        anchors.fill: parent
        source: root.isDark ? "qrc:/img/Img/darkBg.png" : "qrc:/img/Img/lightBg.png"
        fillMode: Image.PreserveAspectCrop
    }

    Column {
        width: parent.width
        height: parent.height
        spacing: 10

        Item {
            width: parent.width
            height: 80

            Image {
                id: topBar
                width: parent.width
                height: parent.height
                anchors.top: parent.top
                source: root.isDark ? "qrc:/img/Img/top_dark.png" : "qrc:/img/Img/top_light.png"
                fillMode: Image.Stretch

                Image {
                    id: iconBlt
                    width: 60
                    height: 60
                    source: root.isDark ? "qrc:/img/Img/iconBltWhite.png" : "qrc:/img/Img/iconBltBlack.png"
                    fillMode: Image.PreserveAspectFit
                    anchors.centerIn: parent
                }
            }
        }

        Row {
            width: 200
            height: 50
            anchors.horizontalCenter: parent.horizontalCenter
            spacing: 10

            Text {
                text: "THEME:"
                color: "orange"
                font.pixelSize: 20
                font.bold: true
                anchors.verticalCenter: parent.verticalCenter
            }

            Text {
                text: "LIGHT"
                color: "orange"
                font.pixelSize: 20
                font.bold: true
                anchors.verticalCenter: parent.verticalCenter
            }

            QToggleButton {
                id: toggleBtn
                colorButton: "orange"
                statusBtn: root.isDark
                anchors.verticalCenter: parent.verticalCenter
                onStatusBtnChanged: {
                    root.isDark = toggleBtn.statusBtn
                }
            }

            Text {
                text: "DARK"
                color: "orange"
                font.pixelSize: 20
                font.bold: true
                anchors.verticalCenter: parent.verticalCenter
            }
        }

        Row {
            id: inputArea
            width: parent.width * 0.9
            height: 50
            spacing: 20
            anchors.horizontalCenter: parent.horizontalCenter

            Text {
                text: "MAC"
                color: "orange"
                font.pixelSize: 20
                font.bold: true
            }
            QTextBox {
                id: txtMacID
                widthBox: 400
                heighthBox: 50
                colorBox: "#FFFFFF"
                colorText: "orange"
            }

            Text {
                text: "Name"
                color: "orange"
                font.pixelSize: 20
                font.bold: true
            }

            QTextBox {
                id: txtNameDevice
                widthBox: 400
                heighthBox: 50
                colorBox: "#FFFFFF"
                colorText: "orange"
            }

            Item {
                width: 60
                height: 50

                QButton {
                    id: addBtn
                    anchors.centerIn: parent
                    widthBtn: parent.width
                    heightBtn: parent.height
                    textBtn: "ADD"
                    colorButton: "orange"
                    colorText: "white"
                    fontSize: 24

                    onClicked: {
                        bluetoothModel.addDevice(txtMacID.text, txtNameDevice.text)
                        if (txtMacID.text.trim() !== "" && txtNameDevice.text.trim() !== "") {
                            txtMacID.clear()
                            txtNameDevice.clear()
                        }
                    }
                }
            }
        }

        Rectangle {
            width: 1180
            height: 550
            color: "transparent"
            border.width: 1
            border.color: "white"
            radius: 5
            anchors.horizontalCenter: parent.horizontalCenter

            ListView {
                id: deviceList
                anchors.fill: parent
                clip: true
                spacing: 10
                model: bluetoothModel
                anchors.margins: 5

                delegate: QDelegateBox {
                    width: deviceList.width
                    heightBox: 50
                    widthBox: deviceList.width
                    widthBoxItem1: 80
                    widthBoxItem2: 300
                    widthBoxItem3: 300
                    fontSize: 18
                    colorBorderBox: "#FFFFFF"
                    colorText: "orange"
                    textIndex:      indexDevice.toString()
                    textMacID:      macID
                    textNameDevice: nameDevice
                }

                Text {
                    anchors.centerIn: parent
                    visible: deviceList.count === 0
                    text: "No devices added yet"
                    color: "#ffffff"
                    font.pixelSize: 24
                }
            }
        }
    }
}
