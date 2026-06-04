import QtQuick 2.15

Item {
    Image {
        id: bgClock
        anchors.fill: parent
        source: "qrc:/Tacometer.png"
        fillMode: Image.PreserveAspectFit

        // HIỂN THỊ SỐ VÒNG TUA (RPM) ĐỘNG
        // Text {
        //     id: rpmText
        //     // Tính toán vòng tua dựa trên góc quay của kim (tachoAngle)
        //     // Giả định góc quay từ -135 độ (0) đến +135 độ (8000 RPM)
        //     property int currentRpm: Math.max(0, Math.round((myController.tachoAngle + 135) * (8000 / 270)))

        //     text: currentRpm
        //     color: "white"
        //     font.pixelSize: 45
        //     font.bold: true
        //     anchors.centerIn: parent
        //     anchors.verticalCenterOffset: 30
        // }

        // Text {
        //     text: "RPM"
        //     color: "#64748b"
        //     font.pixelSize: 14
        //     font.bold: true
        //     anchors.top: rpmText.bottom
        //     anchors.horizontalCenter: parent.horizontalCenter
        // }
    }

    QIndicator {
        id: tachoNeedle
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.verticalCenter
        rotation: myController.tachoAngle

        Behavior on rotation { NumberAnimation { duration: 200 } }
    }
}