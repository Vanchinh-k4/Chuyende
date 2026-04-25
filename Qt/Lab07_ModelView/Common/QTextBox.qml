import QtQuick 2.15

Item {
    id: rootItem
    width: widthBox
    height: heighthBox
    property int widthBox: 100
    property int heighthBox: 50
    property color colorBox: "#FFFFFF"
    property color colorText: "#FFFFFF"
    property color colorPlaceholder: "#88FFFFFF"
    property alias text: txtInput.text
    property string placeholderText: ""

    Rectangle{
        id: bgTB
        anchors.fill: parent
        color: "transparent"
        border.width: 1
        border.color: rootItem.colorBox
        radius: 5
        clip: true

        TextInput{
            id: txtInput
            anchors.fill: bgTB
            anchors.left: bgTB.left
            anchors.top: bgTB.top
            anchors.leftMargin: 10
            anchors.rightMargin: 10
            font.pixelSize: 30
            color: rootItem.colorText
            clip: true
        }

        Text {
            visible: txtInput.text.length === 0 && rootItem.placeholderText.length > 0
            anchors.left: bgTB.left
            anchors.leftMargin: 10
            anchors.verticalCenter: bgTB.verticalCenter
            text: rootItem.placeholderText
            color: rootItem.colorPlaceholder
            font.pixelSize: 26
        }
    }
}
