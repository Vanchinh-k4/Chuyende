import QtQuick 2.15

Item {
    id: rootItem
    width: widthBox
    height: heightBox

    property int widthBox: 400
    property int heightBox: 50
    property color colorBox: "#888888"
    property color colorText: "orange"
    property alias text: txtInput.text

    Rectangle {
        id: bgTB
        anchors.fill: parent
        color: "transparent"
        border.width: 1
        border.color: rootItem.colorBox
        radius: 5
        clip: true

        TextInput {
            id: txtInput
            anchors.fill: parent
            anchors.leftMargin: 10
            anchors.rightMargin: 10
            font.pixelSize: 30
            verticalAlignment: TextInput.AlignVCenter
            color: rootItem.colorText
        }
    }
}
