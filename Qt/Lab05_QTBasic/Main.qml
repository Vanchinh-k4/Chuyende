import QtQuick 2.15
import QtQuick.Window 2.15

Window {
    width: 1280
    height: 480          // ← đúng tỉ lệ dashboard ô tô (ngang dài)
    visible: true
    title: "Lab05 Dashboard"
    color: "white"
    // Khai báo 1 lần ở đầu
       readonly property string imgPath: "qrc:/Data_Lab05/Qt/img_Lab05/"

    // Lớp 1: Panel nền - dùng PreserveAspectFit để không bị crop
    Image {
        id: panel
        anchors.fill: parent
        source: imgPath + "Panel.png"
        fillMode: Image.PreserveAspectFit   // ← đổi từ Crop sang Fit
    }

    // Lớp 2: TopBar - căn sát trên, thu nhỏ lại
    Image {
        id: topBar
        anchors.top: parent.top
        anchors.horizontalCenter: parent.horizontalCenter
        width: parent.width * 0.45          // ← chỉ chiếm giữa
        height: parent.height * 0.18
        source: imgPath +"TopBar.png"
        fillMode: Image.PreserveAspectFit
    }

    // Lớp 3: Speedometer - đồng hồ trái
    Image {
        id: speedometer
        width: parent.width * 0.30
        height: parent.height * 0.7
        anchors.left: parent.left
        anchors.leftMargin: parent.width * 0.1
        anchors.verticalCenter: parent.verticalCenter
        source: imgPath +"Speedometer.png"
        fillMode: Image.PreserveAspectFit
    }

    // Lớp 4: Tacometer - đồng hồ phải
    Image {
        id: tacometer
        width: parent.width * 0.30
        height: parent.height * 0.70
        anchors.right: parent.right
        anchors.rightMargin: parent.width * 0.1
        anchors.verticalCenter: parent.verticalCenter
        source: imgPath +"Tacometer.png"
        fillMode: Image.PreserveAspectFit
    }

    // Lớp 5: SportCarFloorShadow - bóng xe giữa
    Image {
        id: carShadow
        width: parent.width * 0.35
        height: parent.height * 0.55
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom
        anchors.bottomMargin: parent.height * 0.02
        source: imgPath +"SportCarFloorShadow.png"
        fillMode: Image.PreserveAspectFit
    }

    // Lớp 6: Shade phủ trên cùng
    // Image {
    //     id: shade
    //     anchors.fill: parent
    //     source: "qrc:/shade.png"
    //     fillMode: Image.PreserveAspectFit
    //     opacity: 0.6                        // ← trong suốt 1 chút
    // }
}