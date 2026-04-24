import QtQuick

Item {
    id: root
    width: 240
    height: 240

    property real angle: -120
    property color needleColor: "#FF2C2C"
    property real needleLength: 100
    property real needleWidth: 6

    Rectangle {
        id: needle
        width: root.needleWidth
        height: root.needleLength
        radius: width / 2
        color: root.needleColor
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.verticalCenter: parent.verticalCenter
        anchors.verticalCenterOffset: -height * 0.5
        antialiasing: true

        transform: Rotation {
            origin.x: needle.width / 2
            origin.y: needle.height
            angle: root.angle
        }
    }

    Rectangle {
        width: 20
        height: 20
        radius: 10
        color: "#9AA8BF"
        anchors.centerIn: parent
        border.width: 1
        border.color: "#2B344A"
    }
}
