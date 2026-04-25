import QtQuick 2.15

Rectangle {
    id: rootBox
    property int widthBox: 400
    property int heighthBox: 50
    property color colorBox: "orange"
    property color colorText: "white"

    property alias text: myInput.text // Đưa dữ liệu text ra ngoài

    width: widthBox
    height: heighthBox
    color: "transparent"
    border.color: colorBox
    border.width: 1
    radius: 8

    TextInput {
        id: myInput
        anchors.fill: parent
        anchors.margins: 10
        verticalAlignment: Text.AlignVCenter
        color: colorText
        font.pixelSize: 20
        clip: true
    }
}