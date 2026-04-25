import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Window 2.15
import Lab07_ModelView 1.0

Window {
    id: root
    width: 1280
    height: 800
    visible: true
    title: "Lab07 - QT Basic ModelView"

    property bool isLightMode: toggleTheme.statusBtn
    property color accentColor: "#F2A51A"
    property color panelBorderColor: isLightMode ? "#E4E4E4" : "#A8B0BB"
    property color backgroundTop: isLightMode ? "#5A5A5A" : "#252A31"
    property color backgroundMiddle: isLightMode ? "#B9B9B9" : "#4A525D"
    property color backgroundBottom: isLightMode ? "#0E0E0E" : "#080A0D"

    Rectangle {
        anchors.fill: parent
        gradient: Gradient {
            orientation: Gradient.Vertical
            GradientStop { position: 0.0; color: root.backgroundTop }
            GradientStop { position: 0.58; color: root.backgroundMiddle }
            GradientStop { position: 1.0; color: root.backgroundBottom }
        }
    }

    Image {
        id: topPanelImage
        anchors.horizontalCenter: parent.horizontalCenter
        y: 20
        width: 1180
        height: width * (112 / 1919)
        source: isLightMode ? "qrc:/img_Lab07/top_light.png" : "qrc:/img_Lab07/top_dark.png"
        fillMode: Image.PreserveAspectFit
        smooth: true
    }

    Rectangle {
        id: bluetoothBadge
        width: 60
        height: 60
        radius: 4
        anchors.horizontalCenter: parent.horizontalCenter
        y: topPanelImage.y + 10
        color: isLightMode ? "#101010" : "#F1F1F1"
        border.color: root.accentColor
        border.width: 1
        z: 2

        Image {
            anchors.centerIn: parent
            width: parent.width * 0.7
            height: width
            source: isLightMode ? "qrc:/img_Lab07/iconBltWhite.png" : "qrc:/img_Lab07/iconBltBlack.png"
            fillMode: Image.PreserveAspectFit
        }
    }

    Row {
        id: themeRow
        anchors.horizontalCenter: parent.horizontalCenter
        y: topPanelImage.y + topPanelImage.height + 4
        spacing: 10
        z: 2

        Text {
            text: "THEME:"
            color: root.accentColor
            font.pixelSize: 17
            font.bold: true
            anchors.verticalCenter: parent.verticalCenter
        }

        Text {
            text: "LIGHT"
            color: root.accentColor
            font.pixelSize: 16
            font.bold: true
            anchors.verticalCenter: parent.verticalCenter
        }

        QToggleButton {
            id: toggleTheme
            widthBtn: 64
            heightBtn: 34
            colorButton: root.accentColor
            statusBtn: true
            anchors.verticalCenter: parent.verticalCenter
        }

        Text {
            text: "DARK"
            color: root.accentColor
            font.pixelSize: 16
            font.bold: true
            anchors.verticalCenter: parent.verticalCenter
        }
    }

    Row {
        id: inputRow
        anchors.horizontalCenter: parent.horizontalCenter
        y: themeRow.y + themeRow.height + 10
        spacing: 10
        z: 2

        Text {
            text: "MAC:"
            color: root.accentColor
            font.pixelSize: 30
            font.bold: true
            anchors.verticalCenter: parent.verticalCenter
        }

        QTextBox {
            id: inputMac
            widthBox: 400
            heighthBox: 50
            colorBox: root.accentColor
            colorText: root.accentColor
            colorPlaceholder: "#99F2A51A"
            placeholderText: "00:33:5B:9D:3A:4E"
        }

        Text {
            text: "Name"
            color: root.accentColor
            font.pixelSize: 30
            font.bold: true
            anchors.verticalCenter: parent.verticalCenter
        }

        QTextBox {
            id: inputName
            widthBox: 400
            heighthBox: 50
            colorBox: root.accentColor
            colorText: root.accentColor
            colorPlaceholder: "#99F2A51A"
            placeholderText: "CameraTop"
        }

        QButton {
            id: addButton
            widthBtn: 60
            heightBtn: 50
            colorButton: root.accentColor
            borderColor: "#F5C15B"
            colorText: "#FFFFFF"
            textButton: "ADD"
            fontSize: 16
            onClicked: {
                const ok = deviceModel.addDevice(inputMac.text, inputName.text)
                if (ok) {
                    inputMac.text = ""
                    inputName.text = ""
                    messageText.text = ""
                } else {
                    messageText.text = "Vui long nhap day du MAC va Name."
                }
            }
        }
    }

    Text {
        id: messageText
        anchors.horizontalCenter: parent.horizontalCenter
        y: inputRow.y + inputRow.height + 8
        text: ""
        color: "#FF4B4B"
        font.pixelSize: 22
        font.bold: true
    }

    Rectangle {
        id: listPanel
        x: 50
        y: messageText.y + messageText.height + 8
        width: 1180
        height: 550
        color: "transparent"
        border.color: root.panelBorderColor
        border.width: 2
        radius: 4
        clip: true

        ListView {
            id: listViewDevice
            anchors.fill: parent
            anchors.margins: 16
            model: deviceModel
            spacing: 8
            clip: true

            delegate: Item {
                width: listViewDevice.width
                height: 50

                QDelegateBox {
                    anchors.horizontalCenter: parent.horizontalCenter
                    widthBox: 700
                    heightBox: 50
                    widthBoxItem1: 80
                    widthBoxItem2: 300
                    widthBoxItem3: 300
                    colorBorderBox: root.panelBorderColor
                    colorText: root.accentColor
                    fontSize: 35
                    textIndex: (index + 1).toString()
                    textMacID: macId
                    textNameDevice: nameDevice
                }
            }
        }

        Text {
            anchors.centerIn: parent
            visible: listViewDevice.count === 0
            text: "Chua co du lieu. Nhap thong tin va bam ADD."
            color: "#D9D9D9"
            font.pixelSize: 26
            font.bold: true
        }
    }
}
