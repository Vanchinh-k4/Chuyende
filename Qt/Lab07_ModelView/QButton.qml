import QtQuick 2.15

Rectangle {
    id: rootBtn
    property string textBtn: "ADD"
    signal clicked() // Signal bắt buộc phải có

    color: "transparent"
    border.color: "orange"
    border.width: 1
    radius: 8

    Text {
        text: rootBtn.textBtn
        color: "orange"
        font.pixelSize: 20
        font.bold: true
        anchors.centerIn: parent
    }

    MouseArea {
        anchors.fill: parent
        onClicked: rootBtn.clicked() // Phát tín hiệu khi ấn
    }
}