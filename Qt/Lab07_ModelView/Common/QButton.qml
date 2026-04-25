import QtQuick 2.15

Item {
    id: rootItem
    width: widthBtn
    height: heightBtn

    property int widthBtn: 60
    property int heightBtn: 50
    property color colorButton: "orange"
    property color colorText: "#FFFFFF"
    property string textButton: "ADD"
    property int fontSize: 20

    signal clicked()

    Rectangle {
        id: btnBg
        anchors.fill: parent
        radius: 6
        color: mouseArea.pressed ? Qt.darker(rootItem.colorButton, 1.2) : rootItem.colorButton
        border.width: 1
        border.color: Qt.darker(rootItem.colorButton, 1.3)

        Text {
            anchors.centerIn: parent
            text: rootItem.textButton
            color: rootItem.colorText
            font.pixelSize: rootItem.fontSize
            font.bold: true
        }

        MouseArea {
            id: mouseArea
            anchors.fill: parent
            onClicked: rootItem.clicked()
        }
    }
}
