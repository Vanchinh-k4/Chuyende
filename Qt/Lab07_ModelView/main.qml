    import QtQuick 2.15
import QtQuick.Window 2.15
import "Common"

Window {
    width: 1280
    height: 800
    visible: true
    title: qsTr("KTGK")

    property color accentColor: "orange"
    property bool isLightMode: themeToggle.statusBtn

    Loader {
        id: bgLoader
        anchors.fill: parent
        sourceComponent: isLightMode ? lightBgComponent : darkBgComponent
    }

    Component {
        id: lightBgComponent
        Image {
            anchors.fill: parent
            source: "qrc:/Img/lightBg.png"
            fillMode: Image.Stretch
        }
    }

    Component {
        id: darkBgComponent
        Image {
            anchors.fill: parent
            source: "qrc:/Img/darkBg.png"
            fillMode: Image.Stretch
        }
    }

    Loader {
        id: topLoader
        anchors.top: parent.top
        anchors.horizontalCenter: parent.horizontalCenter
        width: parent.width
        height: 80
        sourceComponent: isLightMode ? lightTopComponent : darkTopComponent
    }

    Component {
        id: lightTopComponent
        Image {
            anchors.fill: parent
            source: "qrc:/Img/top_light.png"
            fillMode: Image.Stretch
        }
    }

    Component {
        id: darkTopComponent
        Image {
            anchors.fill: parent
            source: "qrc:/Img/top_dark.png"
            fillMode: Image.Stretch
        }
    }

    Image {
        anchors.top: parent.top
        anchors.topMargin: 6
        anchors.horizontalCenter: parent.horizontalCenter
        width: 60
        height: 60
        source: isLightMode ? "qrc:/Img/iconBltBlack.png" : "qrc:/Img/iconBltWhite.png"
        fillMode: Image.PreserveAspectFit
    }

    Row {
        id: themeRow
        anchors.top: topLoader.bottom
        anchors.topMargin: 8
        anchors.horizontalCenter: parent.horizontalCenter
        spacing: 8

        Text {
            text: "THEME:"
            color: accentColor
            font.pixelSize: 12
            font.bold: true
            anchors.verticalCenter: parent.verticalCenter
        }

        Text {
            text: "LIGHT"
            color: accentColor
            font.pixelSize: 12
            font.bold: true
            anchors.verticalCenter: parent.verticalCenter
        }

        QToggleButton {
            id: themeToggle
            widthBtn: 64
            heightBtn: 34
            colorButton: accentColor
            statusBtn: true
            anchors.verticalCenter: parent.verticalCenter
        }

        Text {
            text: "DARK"
            color: accentColor
            font.pixelSize: 12
            font.bold: true
            anchors.verticalCenter: parent.verticalCenter
        }
    }

    Row {
        id: inputRow
        anchors.top: themeRow.bottom
        anchors.topMargin: 12
        anchors.horizontalCenter: parent.horizontalCenter
        spacing: 10

        Text {
            text: "MAC:"
            color: accentColor
            font.pixelSize: 30
            font.bold: true
            anchors.verticalCenter: parent.verticalCenter
        }

        QTextBox {
            id: macInput
            widthBox: 400
            heighthBox: 50
            colorBox: "#9AA0A6"
            colorText: accentColor
        }

        Text {
            text: "Name"
            color: accentColor
            font.pixelSize: 30
            font.bold: true
            anchors.verticalCenter: parent.verticalCenter
        }

        QTextBox {
            id: nameInput
            widthBox: 400
            heighthBox: 50
            colorBox: "#9AA0A6"
            colorText: accentColor
        }

        QButton {
            id: addButton
            widthBtn: 60
            heightBtn: 50
            colorButton: accentColor
            colorText: "#FFFFFF"
            textButton: "ADD"
            fontSize: 18
            anchors.verticalCenter: parent.verticalCenter
            onClicked: {
                if (deviceModel.addDevice(macInput.text, nameInput.text)) {
                    macInput.text = ""
                    nameInput.text = ""
                }
            }
        }
    }

    Rectangle {
        id: listContainer
        width: 1180
        height: 550
        anchors.top: inputRow.bottom
        anchors.topMargin: 18
        anchors.horizontalCenter: parent.horizontalCenter
        radius: 4
        color: "transparent"
        border.width: 1
        border.color: "#9AA0A6"
        clip: true

        ListView {
            id: deviceList
            anchors.fill: parent
            anchors.margins: 8
            spacing: 5
            model: deviceModel
            clip: true

            add: Transition {
                NumberAnimation {
                    properties: "opacity"
                    from: 0
                    to: 1
                    duration: 180
                }
            }

            delegate: Item {
                width: deviceList.width
                height: 50

                QDelegateBox {
                    anchors.horizontalCenter: parent.horizontalCenter
                    widthBox: 700
                    widthBoxItem1: 80
                    widthBoxItem2: 300
                    widthBoxItem3: 300
                    heightBox: 50
                    colorBorderBox: "#9AA0A6"
                    colorText: accentColor
                    fontSize: 30
                    textIndex: (index + 1).toString()
                    textMacID: macId
                    textNameDevice: nameDevice
                }
            }
        }
    }
}
