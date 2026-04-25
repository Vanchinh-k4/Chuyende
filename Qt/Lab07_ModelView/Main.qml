import QtQuick 2.15
import QtQuick.Window 2.15
import QtQuick.Controls 2.15
import "qrc:/common"

Window {
    id: root
    width: 1280
    height: 800
    visible: true
    title: "Lab 7: Model View - Bluetooth Manager"

    property bool isLightMode: !themeToggle.statusBtn
    property color mainTextColor: isLightMode ? "black" : "white"
    property color accentColor: "orange"

    Image {
        anchors.fill: parent
        source: isLightMode ? "qrc:/Data_Lab07/Img/lightBg.png" : "qrc:/Data_Lab07/Img/darkBg.png"
    }

    Image {
        id: headerBar
        width: parent.width
        height: 80
        source: isLightMode ? "qrc:/Data_Lab07/Img/top_light.png" : "qrc:/Data_Lab07/Img/top_dark.png"
    }

    Image {
        id: iconBlt
        width: 60; height: 60
        anchors.horizontalCenter: parent.horizontalCenter
        y: 10
        source: isLightMode ? "qrc:/Data_Lab07/Img/iconBltBlack.png" : "qrc:/Data_Lab07/Img/iconBltWhite.png"
    }

    QToggleButton {
        id: themeToggle
        anchors.horizontalCenter: parent.horizontalCenter
        y: 90
        widthBtn: 64; heightBtn: 34
        colorButton: accentColor
        statusBtn: false
    }

    Row {
        id: inputArea
        anchors.horizontalCenter: parent.horizontalCenter
        y: 150
        spacing: 20

        Text { text: "MAC:"; color: accentColor; font.pixelSize: 22; font.bold: true; anchors.verticalCenter: parent.verticalCenter }
        QTextBox { id: txtMac; widthBox: 400; heighthBox: 50; colorBox: accentColor; colorText: mainTextColor }

        Text { text: "Name:"; color: accentColor; font.pixelSize: 22; font.bold: true; anchors.verticalCenter: parent.verticalCenter }
        QTextBox { id: txtName; widthBox: 400; heighthBox: 50; colorBox: accentColor; colorText: mainTextColor }

        QButton {
            width: 60; height: 50
            textBtn: "ADD"

            onClicked: {
                if (txtMac.text !== "" && txtName.text !== "") {
                    // Gọi C++
                    myModel.addDevice(txtMac.text, txtName.text)

                    txtMac.text = ""
                    txtName.text = ""
                }
            }
        }
    }

    ListView {
        id: deviceListView
        width: 1180
        height: 550
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 20
        anchors.horizontalCenter: parent.horizontalCenter
        spacing: 8
        clip: true

        model: myModel

        delegate: QDelegateBox {
            widthBox: 1180
            heightBox: 50
            widthBoxItem1: 80
            widthBoxItem2: 300
            widthBoxItem3: 300

            colorBorderBox: "gray"
            colorText: mainTextColor
            fontSize: 18

            textIndex: String(index + 1)
            textMacID: model.macAddress
            textNameDevice: model.deviceName
        }
    }
}