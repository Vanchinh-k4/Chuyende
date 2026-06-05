import QtQuick 2.15

Rectangle {
    id: root
    width: widthIndicator
    height: heightIndicator
    radius: width / 2
    color: colorIndicator
    antialiasing: true
    transformOrigin: Item.Bottom
    rotation: angleIndicator

    property int widthIndicator: 0
    property int heightIndicator: 0
    property string colorIndicator: "red"
    property real angleIndicator: 0
}