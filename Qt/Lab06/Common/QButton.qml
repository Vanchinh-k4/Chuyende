import QtQuick 2.12

Rectangle {
    id: root
    width: widthButton
    height: heightButton
    radius: height / 4
    color: stateButton ? colorOn : colorOff
    border.width: 1
    border.color: borderColor

    property int widthButton: 0
    property int heightButton: 0
    property string textButton: ""
    property bool stateButton: false
    property string colorOn: "#4CAF50"
    property string colorOff: "#444444"
    property string borderColor: "white"
    property string textColor: "white"
    signal clicked()

    Text {
        anchors.centerIn: parent
        text: root.textButton
        color: root.textColor
        font.bold: true
        font.pixelSize: parent.height * 0.38
    }

    MouseArea {
        anchors.fill: parent
        onClicked: root.clicked()
    }
}
