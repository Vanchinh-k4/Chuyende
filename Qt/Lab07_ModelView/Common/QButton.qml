import QtQuick 2.15

Item {
    id: rootItem
    width: widthBtn
    height: heightBtn

    property int    widthBtn:    120
    property int    heightBtn:   50
    property color  colorButton: "orange"
    property string textBtn:     "ADD"
    property int    fontSize:    30
    property color  colorText:   "white"

    signal clicked()

    Rectangle {
        id: bgBtn
        anchors.fill: parent
        radius: 8
        color: mouseArea.pressed
               ? Qt.darker(rootItem.colorButton, 1.4)
               : rootItem.colorButton

        Behavior on color {
            ColorAnimation { duration: 100 }
        }

        Text {
            anchors.centerIn: parent
            text:             rootItem.textBtn
            color:            rootItem.colorText
            font.pixelSize:   rootItem.fontSize
            font.bold:        true
        }
    }

    MouseArea {
        id: mouseArea
        anchors.fill: parent
        onClicked: rootItem.clicked()
    }
}