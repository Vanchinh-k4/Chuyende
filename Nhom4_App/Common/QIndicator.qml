import QtQuick 2.15

Item {
    id: root

    property bool active: false
            property color activeColor: "#2ecc71"
    property color inactiveColor: "#c3c8d0"
    property int diameter: 14

    width: diameter
    height: diameter

    Rectangle {
        anchors.fill: parent
        radius: width / 2
        color: root.active ? root.activeColor : root.inactiveColor
        border.width: 1
        border.color: Qt.darker(color, 1.2)
    }
}
