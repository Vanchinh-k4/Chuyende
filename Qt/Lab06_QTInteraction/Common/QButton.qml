import QtQuick

Rectangle {
    id: root
    width: 118
    height: 36
    radius: 8

    property alias text: label.text
    property bool checked: false
    signal clicked()

    color: checked ? "#1EC95A" : "#2A3247"
    border.width: 1
    border.color: checked ? "#A6FFBF" : "#60719A"

    Text {
        id: label
        anchors.centerIn: parent
        color: "#EAF2FF"
        font.pixelSize: 13
        font.bold: true
    }

    MouseArea {
        anchors.fill: parent
        onClicked: root.clicked()
    }
}
