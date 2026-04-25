import QtQuick 2.15

Rectangle {
    id: rootToggle
    property int widthBtn: 64
    property int heightBtn: 34
    property color colorButton: "orange"
    property bool statusBtn: true

    width: widthBtn
    height: heightBtn
    radius: heightBtn / 2
    color: "transparent"
    border.color: colorButton
    border.width: 2

    Rectangle {
        width: rootToggle.heightBtn - 8
        height: rootToggle.heightBtn - 8
        radius: width / 2
        color: colorButton
        anchors.verticalCenter: parent.verticalCenter
        x: statusBtn ? rootToggle.width - width - 4 : 4

        Behavior on x { NumberAnimation { duration: 200 } }
    }

    MouseArea {
        anchors.fill: parent
        onClicked: statusBtn = !statusBtn
    }
}