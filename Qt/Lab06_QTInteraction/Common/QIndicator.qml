import QtQuick 2.15

Item {
    id: root

    property real angle: -120
    property color needleColor: "red"
    property real needleX: 0.5
    property real needleY: 0.3

    Item {
        id: needle
        width: 4
        height: parent.height * 0.25
        x: parent.width * root.needleX
        y: parent.height * root.needleY

        transform: Rotation {
            origin.x: needle.width / 2
            origin.y: needle.height
            angle: root.angle
        }

        Rectangle {
            width: parent.width
            height: parent.height
            color: root.needleColor
            radius: 2
        }
    }
}