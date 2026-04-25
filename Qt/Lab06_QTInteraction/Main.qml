import QtQuick
import QtQuick.Window
import QtQuick 2.15
import "qrc:/Common"


Window {
    property bool isLeftOn: false
    property bool blinkState: false   // trạng thái nhấp nháy
    width: 1600
    height: 700
    visible: true
    title: "Lab05 Dashboard"

    // ===== Background =====
    Image {
        id: myPanel
        anchors.centerIn: parent
        width: 1400
        height: 600
        source: "qrc:/img_Lab05/Panel.png"
        fillMode: Image.PreserveAspectCrop   // đổi để phủ kín nền, không lộ viền
    }
    // ==== Top bar ====
    Image {
        id: topBar
        source: "qrc:/img_Lab05/Top_Bar.png"
        anchors.top: myPanel.top
        anchors.horizontalCenter: myPanel.horizontalCenter
        width: myPanel.width * 0.6
        fillMode: Image.PreserveAspectFit
    }

    Image {
        id: cloud
        width: 30
        height: 30

        source: "qrc:/img_Lab05/icons/cloud.svg"

        anchors.horizontalCenter: topBar.horizontalCenter
        anchors.verticalCenter: topBar.verticalCenter
        anchors.horizontalCenterOffset: -230

        fillMode: Image.PreserveAspectFit
    }

    Text {
        id: textCloud
        text: "30°C"

        anchors.horizontalCenter: topBar.horizontalCenter
        anchors.verticalCenter: topBar.verticalCenter
        anchors.horizontalCenterOffset: -190

        font.family: "Helvetica"
        font.pointSize: 12
        color: "white"
        font.bold: true
    }

    Text {
        id: textTimeTopBar
        text: "12:00 AM"

        anchors.horizontalCenter: topBar.horizontalCenter
        anchors.verticalCenter: topBar.verticalCenter
        anchors.horizontalCenterOffset: 190

        font.family: "Helvetica"
        font.pointSize: 12
        color: "white"
        font.bold: true
    }

    // ===== Đồng hồ trái =====
    Image {
        id: leftGauge
        source: "qrc:/img_Lab05/Tacometer.png"
        width: 280
        height: 280
        anchors.left: myPanel.left
        anchors.verticalCenter: myPanel.verticalCenter
        anchors.leftMargin: 150
        fillMode: Image.PreserveAspectFit
    }


    QIndicator {
        id: leftSpeedNeedle

        width: 6
        height: 120
        anchors.horizontalCenter: leftGauge.horizontalCenter
        anchors.verticalCenter: leftGauge.verticalCenter

        angle: backend.speedAngle   // 👈 bind trực tiếp
    }

    // ===== dong ho phai =====
    Image {
        id: rightGauge
        source: "qrc:/img_Lab05/Speedometer.png"
        width: 280
        height: 280
        anchors.right: myPanel.right
        anchors.verticalCenter: myPanel.verticalCenter
        anchors.rightMargin: 150
        fillMode: Image.PreserveAspectFit
    }

    QIndicator {
        id: rightSpeedNeedle

        width: 6
        height: 120
        anchors.horizontalCenter: rightGauge.horizontalCenter
        anchors.verticalCenter: rightGauge.verticalCenter

        angle: backend.tachoAngle   // 👈 bind trực tiếp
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

        anchors.centerIn: road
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

    // ===== right clock =====
    Image {
        id: rightIcon

        source: "qrc:/img_Lab05/icons/right.svg"
        width: 180
        height: 180

        anchors.right: myPanel.right
        anchors.bottom: myPanel.bottom
        anchors.rightMargin: 30
        anchors.bottomMargin: 110

        fillMode: Image.PreserveAspectFit
    }

    Image {
        id: desal
        width: 40
        height: 40

        source: "qrc:/img_Lab05/icons/desal.svg"
        anchors.right: myPanel.right
        anchors.bottom: myPanel.bottom
        anchors.rightMargin: 30
        anchors.bottomMargin: 300

        fillMode: Image.PreserveAspectFit
    }

    // ===== left clock =====
    Image {
        id: leftIcon

        source: "qrc:/img_Lab05/icons/left.svg"
        width: 180
        height: 180

        anchors.left: myPanel.left
        anchors.bottom: myPanel.bottom
        anchors.leftMargin: 30
        anchors.bottomMargin: 110

        fillMode: Image.PreserveAspectFit
    }

    Image {
        id: feaul
        width: 40
        height: 40

        source: "qrc:/img_Lab05/icons/feaul.svg"
        anchors.left: myPanel.left
        anchors.bottom: myPanel.bottom
        anchors.leftMargin: 30
        anchors.bottomMargin: 300

        fillMode: Image.PreserveAspectFit
    }

    // ===== right panel ======
    Image{
        id: rightP_turnRight
        source: "qrc:/img_Lab05/icons/icons-right-checked/icon-park-solid_right-two.svg"
        width: 50
        height: 50
        anchors.right: myPanel.right
        anchors.top: myPanel.top
        anchors.topMargin: 40
        anchors.rightMargin: 240
        fillMode: Image.PreserveAspectFit
    }

    Image{
        id: rightP_Parking
        source: "qrc:/img_Lab05/icons/icons-right-checked/mdi_car-brake-parking.svg"
        width: 50
        height: 50
        anchors.right: myPanel.right
        anchors.top: myPanel.top
        anchors.topMargin: 70
        anchors.rightMargin: 190
        fillMode: Image.PreserveAspectFit
    }

    Image{
        id: rightP_lightDimmed
        source: "qrc:/img_Lab05/icons/icons-right-checked/mdi_car-light-dimmed.svg"
        width: 50
        height: 50
        anchors.right: myPanel.right
        anchors.top: myPanel.top
        anchors.topMargin: 100
        anchors.rightMargin: 140
        fillMode: Image.PreserveAspectFit
    }

    Image{
        id: rightP_Fog
        source: "qrc:/img_Lab05/icons/icons-right-checked/mdi_car-light-fog.svg"
        width: 50
        height: 50
        anchors.right: myPanel.right
        anchors.top: myPanel.top
        anchors.topMargin: 130
        anchors.rightMargin: 90
        fillMode: Image.PreserveAspectFit
    }

    Image{
        id: rightP_seatbelt
        source: "qrc:/img_Lab05/icons/icons-right-checked/mdi_seatbelt.svg"
        width: 50
        height: 50
        anchors.right: myPanel.right
        anchors.top: myPanel.top
        anchors.topMargin: 170
        anchors.rightMargin: 50
        fillMode: Image.PreserveAspectFit
    }

    // ===== left panel ======

    Image {
        id: leftP_ledTurnLeft

        source: (isLeftOn && blinkState)
                ? "qrc:/img_Lab05/icons/icons-left-checked/icon-park-solid_right-two.svg"
                : "qrc:/img_Lab05/icons/icons-left/icon-park-solid_right-two.svg"

        width: 50
        height: 50

        anchors.left: myPanel.left
        anchors.top: myPanel.top
        anchors.topMargin: 40
        anchors.leftMargin: 240

        fillMode: Image.PreserveAspectFit
    }

    Timer {
        id: blinkTimer
        interval: 400   // tốc độ nhấp nháy (ms)
        repeat: true
        running: isLeftOn

        onTriggered: {
            blinkState = !blinkState
        }
    }

    Image{
        id: leftP_carTireAlert
        source: "qrc:/img_Lab05/icons/icons-left-checked/mdi_car-tire-alert.svg"
        width: 50
        height: 50
        anchors.left: myPanel.left
        anchors.top: myPanel.top
        anchors.topMargin: 70
        anchors.leftMargin: 190
        fillMode: Image.PreserveAspectFit
    }

    Image{
        id: leftP_oil
        source: "qrc:/img_Lab05/icons/icons-left-checked/mdi_oil.svg"
        width: 50
        height: 50
        anchors.left: myPanel.left
        anchors.top: myPanel.top
        anchors.topMargin: 100
        anchors.leftMargin: 140
        fillMode: Image.PreserveAspectFit
    }


    Image{
        id: leftP_carBattery
        source: "qrc:/img_Lab05/icons/icons-left-checked/mdi_car-battery.svg"
        width: 50
        height: 50
        anchors.left: myPanel.left
        anchors.top: myPanel.top
        anchors.topMargin: 130
        anchors.leftMargin: 90
        fillMode: Image.PreserveAspectFit
    }


    Image{
        id: leftP_carEngine
        source: "qrc:/img_Lab05/icons/icons-left-checked/ph_engine-bold.svg"
        width: 50
        height: 50
        anchors.left: myPanel.left
        anchors.top: myPanel.top
        anchors.topMargin: 170
        anchors.leftMargin: 50
        fillMode: Image.PreserveAspectFit
    }


   // ===== bottom =====
    Image {
        source: "qrc:/img_Lab05/icons/bottom.png"
        anchors.bottom: myPanel.bottom
        anchors.horizontalCenter: myPanel.horizontalCenter
        width: myPanel.width * 0.6
        fillMode: Image.PreserveAspectFit
    }

    Rectangle{
        id: panelControl
        width: 500
        height: 100
        anchors.bottom: parent.bottom
        anchors.horizontalCenter: parent.horizontalCenter
        color: "#7facf5"


        Row {
            spacing: 20   // khoảng cách giữa 2 slider

            anchors.bottom: panelControl.bottom
            anchors.horizontalCenter: panelControl.horizontalCenter
            anchors.bottomMargin: 50
            z: 15

            // 🔵 Slider Speed
            MySlider {
                id: speedSlider

                widthProgressBar: 200
                heightProgressBar: 20
                sizePoint: 20

                colorBackground: "#444"
                colorTimeLine: "blue"
                colorPoint: "white"

                onPositionChanged: {
                    let value = (positionPoint / widthProgressBar) * 200
                    backend.setSpeed(value)
                }
            }

            // 🟢 Slider Tacho
            MySlider {
                id: tachoSlider

                widthProgressBar: 200
                heightProgressBar: 20
                sizePoint: 20

                colorBackground: "#444"
                colorTimeLine: "green"
                colorPoint: "white"

                onPositionChanged: {
                    let value = (positionPoint / widthProgressBar) * 8
                    backend.setTacho(value)
                }
            }
        }

        Row {
            spacing: 20

            anchors.bottom: panelControl.bottom
            anchors.horizontalCenter: panelControl.horizontalCenter
            anchors.bottomMargin: 0   // 👈 đặt thấp hơn slider

            QButton {
                label: "LEFT"

                onClicked: {
                    isLeftOn = !isLeftOn

                    if (!isLeftOn) {
                        blinkState = false   // reset về trạng thái tắt
                    }
                }
            }

            QButton {
                label: "RIGHT"
            }
        }
    }

    // ===== Qslider =====

}

