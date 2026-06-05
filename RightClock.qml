import QtQuick 2.15

Item {
    Image {
        id: bgClock
        anchors.fill: parent
        source: "qrc:/Speedometer.png"
        fillMode: Image.PreserveAspectFit

        // // HIỂN THỊ TỐC ĐỘ ĐỘNG
        // Text {
        //      id: speedText
        //      // Tính toán vận tốc (km/h) dựa trên góc quay của kim (speedAngle)
        //      // Giả định góc quay từ -135 độ (0 km/h) đến +135 độ (220 km/h)
        //      property int currentSpeed: Math.max(0, Math.round((myController.speedAngle + 135) * (220 / 270)))

        //      text: currentSpeed
        //      color: "white"
        //      font.pixelSize: 45
        //      font.bold: true
        //      anchors.centerIn: parent
        //      anchors.verticalCenterOffset: 30
        // }

        // Text {
        //      text: "km/h"
        //      color: "#64748b"
        //      font.pixelSize: 14
        //      font.bold: true
        //      anchors.top: speedText.bottom
        //      anchors.horizontalCenter: parent.horizontalCenter
        // }
    }

    QIndicator {
        id: speedNeedle
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.verticalCenter
        rotation: myController.speedAngle

        Behavior on rotation { NumberAnimation { duration: 200 } }
    }

    // THÊM HÌNH TRÒN TẠI TÂM (ĐUÔI KIM)
    Rectangle {
        width: 20
        height: 20
        radius: 10
        color: "#111111" // Màu tối phù hợp với nền bảng điều khiển
        border.color: "#555555"
        border.width: 2
        anchors.centerIn: parent
    }
}