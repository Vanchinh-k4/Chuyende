import QtQuick 2.15

Item {
    Image {
        id: bgClock
        anchors.fill: parent
        source: "qrc:/Tacometer.png"
        fillMode: Image.PreserveAspectFit
    }

    // Tích hợp Kim đồng hồ (Dùng Rectangle xoay)
    Rectangle {
        id: needle
        width: 4
        height: parent.height * 0.35 // Độ dài kim
        color: "red"

        // Đặt gốc kim ở giữa đồng hồ
        anchors.bottom: parent.verticalCenter
        anchors.horizontalCenter: parent.horizontalCenter

        // Tâm xoay của kim nằm ở cạnh dưới cùng
        transformOrigin: Item.Bottom
        rotation: -120 // Góc bắt đầu (Thay đổi số này để kim chạy)

        // Hiệu ứng chạy kim mượt mà
        Behavior on rotation { NumberAnimation { duration: 300 } }
    }
}