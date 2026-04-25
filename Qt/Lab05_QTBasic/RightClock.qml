import QtQuick 2.15

Item {
    Image {
        id: bgClock
        anchors.fill: parent
        source: "qrc:/Speedometer.png"
        fillMode: Image.PreserveAspectFit
    }

    // Tích hợp Kim đồng hồ
    Rectangle {
        id: needle
        width: 4
        height: parent.height * 0.35
        color: "red"

        anchors.bottom: parent.verticalCenter
        anchors.horizontalCenter: parent.horizontalCenter

        transformOrigin: Item.Bottom
        rotation: -120 // Góc bắt đầu (Tốc độ 0)

        Behavior on rotation { NumberAnimation { duration: 300 } }
    }
}