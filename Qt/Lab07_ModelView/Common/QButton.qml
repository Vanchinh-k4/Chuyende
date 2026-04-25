import QtQuick 2.15

Item {
    id: rootItem
    width: widthBtn
    height: heightBtn

    property int widthBtn: 140
    property int heightBtn: 50
    property color colorButton: "#FF8A00"
    property color colorText: "#FFFFFF"
    property color borderColor: "#FFB25B"
    property string textButton: "ADD"
    property int fontSize: 24

    signal clicked()
    signal clickek()

    Rectangle {
        id: btnBg
        anchors.fill: parent
        radius: 10
        color: ma.pressed ? Qt.darker(rootItem.colorButton, 1.18) : rootItem.colorButton
        border.color: rootItem.borderColor
        border.width: 1

        Behavior on color {
            ColorAnimation { duration: 120 }
        }

        Text {
            anchors.centerIn: parent
            text: rootItem.textButton
            color: rootItem.colorText
            font.pixelSize: rootItem.fontSize
            font.bold: true
        }

        MouseArea {
            id: ma
            anchors.fill: parent
            hoverEnabled: true
            cursorShape: Qt.PointingHandCursor
            onClicked: {
                rootItem.clicked()
                rootItem.clickek()
            }
        }
    }
}
