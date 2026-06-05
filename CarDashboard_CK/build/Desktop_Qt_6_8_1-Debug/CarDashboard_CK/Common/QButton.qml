import QtQuick 2.15

Item {
    id: root
    property string text: "Button"
    property color colorNormal: "#1e3a5f"
    property color colorPressed: "#2a4f7a"
    property color textColor: "#d0dcea"
    property int fontSize: 13

    width: 160
    height: 44
    signal clicked()

    Rectangle {
        id: body
        anchors.fill: parent
        color: mouseArea.containsMouse
               ? (mouseArea.pressed ? Qt.darker(root.colorNormal, 1.15) : Qt.lighter(root.colorNormal, 1.12))
               : root.colorNormal
        radius: 8
        border.color: Qt.rgba(1, 1, 1, mouseArea.containsMouse ? 0.18 : 0.09)
        border.width: 1

        Behavior on color { ColorAnimation { duration: 120 } }

        // Subtle top highlight
        Rectangle {
            anchors.top: parent.top
            anchors.left: parent.left
            anchors.right: parent.right
            height: parent.height / 2
            radius: parent.radius
            color: "transparent"
            gradient: Gradient {
                GradientStop { position: 0.0; color: Qt.rgba(1, 1, 1, 0.06) }
                GradientStop { position: 1.0; color: "transparent" }
            }
        }

        Text {
            text: root.text
            anchors.centerIn: parent
            color: root.textColor
            font.bold: false
            font.pixelSize: root.fontSize
            font.letterSpacing: 0.3
        }
    }

    MouseArea {
        id: mouseArea
        anchors.fill: parent
        hoverEnabled: true
        onClicked: root.clicked()
    }
}
