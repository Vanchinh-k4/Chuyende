import QtQuick 2.15

Item {
    id: root
    property string text: "Button"
    property color colorNormal: "#3498db"
    property color colorPressed: "#2980b9"
    property int fontSize: 24

    width: 200
    height: 90
    signal clicked()

    Rectangle {
        id: body
        anchors.fill: parent
        color: mouseArea.pressed ? root.colorPressed : root.colorNormal
        radius: 12
        border.color: "white"
        border.width: 2

        Text {
            text: root.text
            anchors.centerIn: parent
            color: "white"
            font.bold: true
            font.pixelSize: root.fontSize
        }
    }

    MouseArea {
        id: mouseArea
        anchors.fill: parent
        onClicked: root.clicked()
    }
}
