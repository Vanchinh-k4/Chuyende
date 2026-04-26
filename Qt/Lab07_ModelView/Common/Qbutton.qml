import QtQuick 2.12

Rectangle {
    id: root

    property color colorButton: "orange"
    property string text: "ADD"

    width: 120
    height: 50
    radius: 8

    color: "transparent"
    border.width: 2
    border.color: colorButton

    signal clicked()

    Text {
        text: root.text
        anchors.centerIn: parent
        color: colorButton
        font.pixelSize: 20
        font.bold: true
    }

    MouseArea {
        anchors.fill: parent
        onClicked: root.clicked()
    }
}
