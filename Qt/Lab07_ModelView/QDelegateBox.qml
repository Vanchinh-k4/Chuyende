import QtQuick 2.15

Rectangle {
    id: rootDelegate
    property int heightBox: 50
    property int widthBoxItem1: 80
    property int widthBoxItem2: 300
    property int widthBoxItem3: 300
    property color colorBorderBox: "gray"
    property color colorText: "white"
    property int fontSize: 18

    property string textIndex: ""
    property string textMacID: ""
    property string textNameDevice: ""

    height: heightBox
    color: "transparent"

    Row {
        anchors.fill: parent
        spacing: 0

        Rectangle {
            width: widthBoxItem1; height: parent.height
            color: "transparent"
            border.color: colorBorderBox
            border.width: 1
            Text { text: textIndex; color: colorText; font.pixelSize: fontSize; anchors.centerIn: parent }
        }
        Rectangle {
            width: widthBoxItem2; height: parent.height
            color: "transparent"
            border.color: colorBorderBox
            border.width: 1
            Text { text: textMacID; color: colorText; font.pixelSize: fontSize; anchors.verticalCenter: parent.verticalCenter; anchors.left: parent.left; anchors.leftMargin: 15 }
        }
        Rectangle {
            width: widthBoxItem3; height: parent.height
            color: "transparent"
            border.color: colorBorderBox
            border.width: 1
            Text { text: textNameDevice; color: colorText; font.pixelSize: fontSize; anchors.verticalCenter: parent.verticalCenter; anchors.left: parent.left; anchors.leftMargin: 15 }
        }
    }
}