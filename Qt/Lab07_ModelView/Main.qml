import QtQuick 2.15
import QtQuick.Controls 2.15
import "Common"


Window {
    id: root
    width: 1280
    height: 800
    visible: true
    title: "Lab07_ModelView_Dang Tran Uy"

    property bool isDark: false


    Image {
        id: bg
        source: root.isDark ? "qrc:/Img/darkBg.png" : "qrc:/Img/lightBg.png"
        anchors.fill: parent
        fillMode: Image.Stretch
    }

    Image {
        id: topBar
        source: root.isDark ? "qrc:/Img/top_dark.png" : "qrc:/Img/top_light.png"
        anchors.top: parent.top
        width: parent.width
        height: 80
        fillMode: Image.Stretch

        Image {
            id: bltIcon
            source: root.isDark ? "qrc:/Img/iconBltWhite.png" : "qrc:/Img/iconBltBlack.png"
            anchors.centerIn: parent
            width: 60
            height: 60
            fillMode: Image.PreserveAspectFit
        }
    }

    Row {
        id: themeRow
        anchors.top: topBar.bottom
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.topMargin: 20
        spacing: 20

        Text {
            text: "THEME: LIGHT"
            color: root.isDark ? "#888888" : "#FFAA00"
            font.bold: true
            font.pixelSize: 16
            anchors.verticalCenter: parent.verticalCenter
        }

        QToggleButton {
            id: themeToggle
            anchors.verticalCenter: parent.verticalCenter
            widthBtn: 64
            heightBtn: 34

            statusBtn: !root.isDark
            onStatusBtnChanged: {
                root.isDark = !statusBtn
            }
        }

        Text {
            text: "DARK"
            color: root.isDark ? "#FFAA00" : "#888888"
            font.bold: true
            font.pixelSize: 16
            anchors.verticalCenter: parent.verticalCenter
        }
    }

    Row {
        id: inputRow
        anchors.top: themeRow.bottom
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.topMargin: 20
        spacing: 15

        Text {
            text: "MAC:"
            color: "orange"
            font.bold: true
            font.pixelSize: 30
            anchors.verticalCenter: parent.verticalCenter
        }

        QTextBox {
            id: macInput
            widthBox: 400
            heightBox: 50
            anchors.verticalCenter: parent.verticalCenter
        }

        Item { width: 30; height: 1 }

        Text {
            text: "Name"
            color: "orange"
            font.bold: true
            font.pixelSize: 30
            anchors.verticalCenter: parent.verticalCenter
        }

        QTextBox {
            id: nameInput
            widthBox: 400
            heightBox: 50
            anchors.verticalCenter: parent.verticalCenter
        }

        QButton {
            id: addBtn
            anchors.verticalCenter: parent.verticalCenter

            onClicked: {
                if(macInput.text === "" || nameInput.text === "") {
                    return;
                }
                deviceModel.addDevice(macInput.text, nameInput.text);
                macInput.text = "";
                nameInput.text = "";
            }
        }
    }

    Rectangle {
            id: listContainer
            anchors.top: inputRow.bottom
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.topMargin: 20
            width: 1180
            height: 550
            color: "transparent"
            border.color: "#888888"
            border.width: 1
            radius: 4
            clip: true

            ListView {
                id: listView
                anchors.fill: parent
                anchors.topMargin: 15
                spacing: 10
                model: deviceModel

                delegate: QDelegateBox {
                    required property int index
                    required property var model

                    textIndex: (index + 1).toString()
                    textMacID: String(model.macID)
                    textNameDevice: String(model.nameDevice)
                }
            }
    }
}
