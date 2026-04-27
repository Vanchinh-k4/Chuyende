import QtQuick 2.15

Item {
    id: rootItem
    width: widthBox
    height: heighthBox

    property int    widthBox:   400
    property int    heighthBox: 50
    property color  colorBox:   "#FFFFFF"
    property color  colorText:  "#FFFFFF"
    property string text:       txtInput.text

    // Clear the input from outside
    function clear() { txtInput.text = "" }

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
            anchors.left:           parent.left
            anchors.right:          parent.right
            anchors.leftMargin:     10
            anchors.rightMargin:    10
            anchors.verticalCenter: parent.verticalCenter
            font.pixelSize: 22
            color: rootItem.colorText
            clip: true
        }
    }
}
