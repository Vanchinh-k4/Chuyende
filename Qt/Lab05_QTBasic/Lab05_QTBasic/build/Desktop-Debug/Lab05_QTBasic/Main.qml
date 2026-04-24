import QtQuick
import QtQuick.Window

Window {
    width: 1280
    height: 480
    visible: true
    title: "Car Dashboard - Lab05"
    color: "black"

    // BACKGROUND
    Image {
        anchors.fill: parent
        source: "qrc:/images/Panel.png"          // kiểm tra tên file chính xác
        fillMode: Image.PreserveAspectFit
    }

    // TOP BAR
    Image {
        anchors.top: parent.top
        anchors.horizontalCenter: parent.horizontalCenter
        source: "qrc:/images/Top Bar.png"
    }

    Text {
        text: "12:14 AM"
        color: "white"
        font.pixelSize: 28
        anchors.top: parent.top
        anchors.right: parent.right
        anchors.margins: 30
    }
}
