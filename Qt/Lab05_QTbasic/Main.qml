import QtQuick
import QtQuick.Window

Window {
    width: 1000
    height: 500
    visible: true
    title: "Lab05 Dashboard"

    // ===== Background =====
    Image {
        id: myPanel
        anchors.fill: parent
        source: "qrc:/img_Lab05/Panel.png"
        fillMode: Image.PreserveAspectCrop   // đổi để phủ kín nền, không lộ viền
    }
    // ==== Top bar ====
    Image {
        source: "qrc:/img_Lab05/Top_Bar.png"
        anchors.top: myPanel.top
        anchors.horizontalCenter: myPanel.horizontalCenter
        width: myPanel.width * 0.6
        fillMode: Image.PreserveAspectFit
    }

    // ===== Đồng hồ trái =====
    Image {
        id: leftGauge
        source: "qrc:/img_Lab05/Tacometer.png"
        width: 280
        anchors.left: parent.left
        anchors.verticalCenter: parent.verticalCenter
        anchors.leftMargin: 40
        fillMode: Image.PreserveAspectFit
    }

    // ===== dong ho phai =====
    Image {
        id: rightGauge
        source: "qrc:/img_Lab05/Speedometer.png"
        width: 280
        anchors.right: parent.right
        anchors.verticalCenter: parent.verticalCenter
        anchors.rightMargin: 40
        fillMode: Image.PreserveAspectFit
    }

    // ===== Phan panel center
    Rectangle {
        id: sportCar
        anchors.centerIn: myPanel
        width: 280
        height: 300
        color: "#000000"
        opacity: 0.1
    }

    Image {
        id: road
        source: "qrc:/img_Lab05/icons/Road/road2.png"
        anchors.centerIn: sportCar

        width: sportCar.width * 1.5
        height: sportCar.height * 1.5

        anchors.verticalCenterOffset: 35   // ha xuong
        fillMode: Image.PreserveAspectFit
    }

    Image {
        id: car
        source: "qrc:/img_Lab05/icons/Road/car.png"

        anchors.centerIn: road   // 👈 QUAN TRỌNG
        anchors.verticalCenterOffset: 75
        anchors.horizontalCenterOffset: 25

        width: 60
        fillMode: Image.PreserveAspectFit
    }

    Image {
        id: car2
        source: "qrc:/img_Lab05/icons/Road/car.png"

        anchors.centerIn: road
        anchors.verticalCenterOffset: -50
        anchors.horizontalCenterOffset: -15

        width: 30
        fillMode: Image.PreserveAspectFit
    }

    Image {
        id: mapIcon
        source: "qrc:/img_Lab05/icons/Road/mdi_map-marker-outline.svg"

        anchors.centerIn: sportCar
        anchors.verticalCenterOffset: 155
        anchors.horizontalCenterOffset: -120

        width: 30
        fillMode: Image.PreserveAspectFit
        z: 10
    }

    Image {
        id: timeIcon
        source: "qrc:/img_Lab05/icons/Road/mdi_clock-time-four-outline.svg"

        anchors.centerIn: sportCar
        anchors.verticalCenterOffset: 155
        anchors.horizontalCenterOffset: 120

        width: 30
        fillMode: Image.PreserveAspectFit
        z: 10
    }

    Text {
        id: textMap
        text: "200 KM"
        font.family: "Helvetica"
        font.pointSize: 12
        color: "white"

        anchors.centerIn: sportCar
        anchors.verticalCenterOffset: 155
        anchors.horizontalCenterOffset: -80
        z: 10
    }

    Text {
        id: textTime
        text: "50 Min"
        font.family: "Helvetica"
        font.pointSize: 12
        color: "white"

        anchors.centerIn: sportCar
        anchors.verticalCenterOffset: 155
        anchors.horizontalCenterOffset: 80
        z: 10
    }

    Image {
        id: speedLimit
        source: "qrc:/img_Lab05/icons/Road/ss.svg"

        anchors.left: sportCar.left
        anchors.top: sportCar.top

        anchors.leftMargin: 0
        anchors.topMargin: 30

        width: 50
        fillMode: Image.PreserveAspectFit
        z: 10
    }

    Text {
        id: textSpeed
        text: "150"
        font.family: "Helvetica"
        font.pointSize: 12
        color: "red"
        font.bold: true

        anchors.horizontalCenter: speedLimit.horizontalCenter   // 👈 căn giữa ngang
        anchors.verticalCenter: speedLimit.verticalCenter       // 👈 căn giữa dọc
        anchors.verticalCenterOffset: 8                         // 👈 lệch xuống

        z: 11
    }

    Image {
        id: driverCar
        source: "qrc:/img_Lab05/icons/Road/mingcute_steering-wheel-fill.svg"

        anchors.right: sportCar.right
        anchors.top: sportCar.top

        anchors.rightMargin: 0
        anchors.topMargin: 30

        width: 50
        fillMode: Image.PreserveAspectFit
        z: 10
    }

    Image {
        id: turnRightMid
        source: "qrc:/img_Lab05/icons/Road/mdi_turn-right-bold.svg"
        anchors.centerIn: sportCar
        anchors.verticalCenterOffset: -110
        anchors.horizontalCenterOffset: -40

        width: 40
        fillMode: Image.PreserveAspectFit
        z: 10
    }

    Text {
        id: textMidDis
        text: "269 m"
        font.family: "Helvetica"
        font.pointSize: 16
        color: "white"

        anchors.centerIn: sportCar
        anchors.verticalCenterOffset: -130
        anchors.horizontalCenterOffset: 30
        z: 11
    }

    Text {
        id: textMidDecr
        text: "Turn right"
        font.family: "Helvetica"
        font.pointSize: 10
        color: "blue"

        anchors.centerIn: sportCar
        anchors.verticalCenterOffset: -110
        anchors.horizontalCenterOffset: 28
        z: 11
    }

    // ===== right clock
    Item {
        id: fuelBox

        width: 180
        height: 180

        anchors.right: myPanel.right
        anchors.bottom: myPanel.bottom
        anchors.rightMargin: 30
        anchors.bottomMargin: 120

        property real fuelLevel: 0.6

        // ===== KHUNG TRẮNG =====
        Image {
            id: frame
            source: "qrc:/img_Lab05/icons/right.svg"
            anchors.fill: parent
            fillMode: Image.PreserveAspectFit
        }

        // ===== MASK (cắt theo shape) =====
        Item {
            id: maskLayer
            anchors.fill: frame
            clip: true   // 👈 chỉ giữ vùng trong

            // ===== XĂNG (KHÔNG SCALE) =====
            Image {
                id: fuel
                source: "qrc:/img_Lab05/icons/Vector_2.svg"

                anchors.fill: frame   // 👈 GIỮ NGUYÊN SHAPE

                // 👇 QUAN TRỌNG: chỉ di chuyển lên xuống
                y: frame.height * (1 - fuelBox.fuelLevel)

                fillMode: Image.PreserveAspectFit
            }
        }

        // ===== ĐÈ VIỀN LÊN TRÊN =====
        Image {
            source: "qrc:/img_Lab05/icons/right.svg"
            anchors.fill: parent
            fillMode: Image.PreserveAspectFit
        }
    }

   // ===== bottom =====
    Image {
        source: "qrc:/img_Lab05/icons/bottom.png"
        anchors.bottom: myPanel.bottom
        anchors.horizontalCenter: myPanel.horizontalCenter
        width: myPanel.width * 0.6
        fillMode: Image.PreserveAspectFit
    }
}
