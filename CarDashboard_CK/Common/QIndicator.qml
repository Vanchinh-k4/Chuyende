import QtQuick 2.15

Item {
    id: root

    // Tạo 2 cổng kết nối để truyền chiều dài và góc xoay từ bên ngoài vào
    property int length: 180
    property real valueRotation: 150

    width: length
    height: 34

    transformOrigin: Item.Left
    rotation: valueRotation // Gắn góc xoay vào trục

    // Thân kim
    Rectangle {
        width: parent.width
        height: 4
        color: "#FF0000"
        anchors.left: parent.left
        anchors.verticalCenter: parent.verticalCenter
        antialiasing: true

        // Chấm trắng ở đầu kim
        Rectangle {
            width: 4; height: 4; radius: 2
            color: "#FFFFFF"
            anchors.right: parent.right
            anchors.verticalCenter: parent.verticalCenter
        }
    }

    // Trục xoay
    Rectangle {
        width: 34; height: 34; radius: 17
        color: "#555555"
        anchors.left: parent.left
        anchors.verticalCenter: parent.verticalCenter
        anchors.leftMargin: -17
        border.color: "#333333"
        border.width: 1
    }
}
