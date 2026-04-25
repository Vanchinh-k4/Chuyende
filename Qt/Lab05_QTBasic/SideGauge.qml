import QtQuick 2.15

Item {
    // Tạo một thuộc tính để bên ngoài có thể truyền link ảnh vào
    property alias gaugeSource: img.source

    width: parent.width * 0.12
    height: parent.height * 0.45

    Image {
        id: img
        anchors.fill: parent
        fillMode: Image.PreserveAspectFit
        // Nhớ mở file SVG ra sửa fill="white" như mình hướng dẫn nhé
    }
}