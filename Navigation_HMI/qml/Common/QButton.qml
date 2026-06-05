import QtQuick 2.15

Rectangle {
    id: root

    property string text: "Button"
    property bool   isOn: false
    property color  onColor:  "#00BFFF"
    property color  offColor: "#4F8EF7"
    property color  textColor: "#FFFFFF"

    signal clicked

    width:  160
    height: 48
    radius: 12

    color: isOn ? onColor
         : mouseArea.pressed ? Qt.darker(offColor, 1.3)
         : mouseArea.containsMouse ? Qt.darker(offColor, 1.1)
         : offColor

    Behavior on color { ColorAnimation { duration: 100 } }

    Text {
        anchors.centerIn: parent
        text:           root.text
        color:          root.textColor
        font.pixelSize: 15
        font.bold:      true
    }

    MouseArea {
        id: mouseArea
        anchors.fill: parent
        hoverEnabled: true
        cursorShape:  Qt.PointingHandCursor
        onClicked: {
            root.isOn = !root.isOn
            root.clicked()
        }
    }
}