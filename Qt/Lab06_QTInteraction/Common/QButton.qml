import QtQuick 2.15

Item {
    id: rootItem

    property string text: "Button"
    property bool checked: false
    property color checkedColor: '#00ffb3'
    property color normalColor: '#004e17'
    property color borderColor: "#cfe2f6"
    property color textColor: "#ffffff"

    signal clicked()

    implicitWidth: 150
    implicitHeight: 64

    Rectangle {
        anchors.fill: parent
        radius: 8
        color: rootItem.checked ? rootItem.checkedColor : rootItem.normalColor
        border.color: rootItem.borderColor
        border.width: 1

        Text {
            anchors.centerIn: parent
            text: rootItem.text
            color: rootItem.textColor
            font.pixelSize: 18
            font.bold: true
        }

        MouseArea {
            anchors.fill: parent
            onClicked: rootItem.clicked()
        }
    }
}
