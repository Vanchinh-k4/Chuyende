import QtQuick 2.15

Item {
    id: rootItem

    property real needleAngle: 0
    property color needleColor: "#d83b3b"
    property color pivotColor: "#7a7a7a"
    property real needleWidth: 8
    property real needleLength: 160

    implicitWidth: needleLength
    implicitHeight: needleLength

    Item {
        id: needleLayer
        width: rootItem.needleWidth
        height: rootItem.needleLength * 0.82
        anchors.horizontalCenter: parent.horizontalCenter
        y: parent.height / 2 - height
        rotation: rootItem.needleAngle
        transformOrigin: Item.Bottom

        Rectangle {
            anchors.fill: parent
            radius: width / 2
            color: rootItem.needleColor
        }
    }

    Rectangle {
        width: rootItem.needleWidth * 2.2
        height: width
        radius: width / 2
        color: rootItem.pivotColor
        anchors.centerIn: parent
    }
}
