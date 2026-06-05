import QtQuick 2.15
import QtQuick.Window 2.15
import "../Common"

Window {
    id: clusterWindow
    width:  1280
    height: 680
    minimumWidth:  1280
    minimumHeight: 680
    visible: true
    title: "CarDashboard_CK — Cluster"

    // Nhận VehicleController từ ngoài
    property var backend: null

    // Màu nền theo chế độ lái
    readonly property var modeColors: [
        { bg1: "#070d1a", bg2: "#0d1e38", accent: "#3a8fff", modeText: "NORMAL",  modeColor: "#3a8fff" },
        { bg1: "#071a0d", bg2: "#0d3820", accent: "#38ffaa", modeText: "AUTO",    modeColor: "#38ffaa" },
        { bg1: "#1a0707", bg2: "#380d0d", accent: "#ff4444", modeText: "SPORT",   modeColor: "#ff4444" }
    ]

    property int currentMode: (backend && backend.driveMode !== undefined) ? backend.driveMode : 0
    property var colors: modeColors[currentMode]

    // Blink timer cho xi nhan
    Timer {
        id: blinkTimer
        interval: 500
        repeat: true
        running: backend && (backend.leftTurnActive || backend.rightTurnActive || backend.hazardActive)
        property bool blinkState: true
        onTriggered: blinkState = !blinkState
        onRunningChanged: if (!running) blinkState = true
    }

    // Nền chính
    Rectangle {
        id: bgRect
        anchors.fill: parent
        gradient: Gradient {
            orientation: Gradient.Vertical
            GradientStop { position: 0.0; color: clusterWindow.colors.bg1 }
            GradientStop { position: 1.0; color: clusterWindow.colors.bg2 }
        }

        Behavior on gradient { }  // gradient không animate được trực tiếp, dùng ColorAnimation cho từng stop
    }

    // Animate bg bằng overlay rectangle
    Rectangle {
        anchors.fill: parent
        color: clusterWindow.colors.bg1
        opacity: 0
        Behavior on color { ColorAnimation { duration: 600 } }
    }

    // Panel dashboard chính
    Item {
        id: dashPanel
        anchors.fill: parent

        // HÌNH NỀN CLUSTER
        Image {
            id: mainPanel
            source: "qrc:/img_Lab05/Panel.png"
            width:  parent.width
            height: parent.height - 120
            anchors.top: parent.top
            fillMode: Image.Stretch
            opacity: 0.85
        }

        Image {
            id: topBar
            source: "qrc:/img_Lab05/Top Bar.png"
            anchors.top: parent.top
            anchors.horizontalCenter: parent.horizontalCenter
            width: implicitWidth * 0.3
            fillMode: Image.PreserveAspectFit
        }

        // THÔNG TIN TRÊN CÙNG
        // Đồng hồ
        Text {
            id: clockLabel
            text: Qt.formatDateTime(new Date(), "hh:mm")
            color: "#ffffff"
            font.pixelSize: 18
            font.bold: true
            x: 840; y: 14

            Timer {
                interval: 1000; repeat: true; running: true
                onTriggered: clockLabel.text = Qt.formatDateTime(new Date(), "hh:mm")
            }
        }

        // Nhiệt độ / thời tiết
        Image {
            source: "qrc:/img_Lab05/icons/cloud.svg"
            x: 391; y: 14
            width: 28
            fillMode: Image.PreserveAspectFit
        }
        Text {
            text: "26 °C"
            color: "#ffffff"
            font.pixelSize: 16
            font.bold: true
            x: 425; y: 16
        }

        // CHỈNH MODE LABEL
        Rectangle {
            id: modeLabel
            width: 160; height: 28
            radius: 14
            color: Qt.rgba(0,0,0,0.4)
            border.color: clusterWindow.colors.accent
            border.width: 1
            z: 10
            
            anchors.horizontalCenter: parent.horizontalCenter
            y: 105

            Text {
                anchors.centerIn: parent
                text: clusterWindow.colors.modeText
                color: clusterWindow.colors.accent
                font.pixelSize: 13
                font.bold: true
                font.letterSpacing: 2
            }

            Behavior on border.color { ColorAnimation { duration: 600 } }
        }

        // HỆ THỐNG HIỂN THỊ ĐƯỜNG ĐI
        Item {
            id: navigationArea
            width: 1280; height: 560
            anchors.centerIn: parent
            
            transform: Scale { 
                xScale: 0.65; yScale: 0.65; 
                origin.x: 640; origin.y: 280 
            }

            Image {
                id: roadImg
                source: "qrc:/img_Lab05/icons/Road/road3.svg"
                anchors.top: topBar.bottom
                anchors.bottom: mainPanel.bottom
                anchors.horizontalCenter: parent.horizontalCenter
                fillMode: Image.PreserveAspectFit
                anchors.bottomMargin: -50
            }

            Image {
                id: car1
                source: "qrc:/img_Lab05/icons/Road/car.png"
                x: 596.9; y: 231.9
                width: 45
                fillMode: Image.PreserveAspectFit
            }

            Image {
                id: myCar
                source: "qrc:/img_Lab05/icons/Road/car.png"
                x: 622.3; y: 349.1
                width: 90
                fillMode: Image.PreserveAspectFit
            }

            Image {
                source: "qrc:/img_Lab05/icons/Road/ss.svg"
                x: 465.6; y: 26.3
                width: 58
                fillMode: Image.PreserveAspectFit
            }

            Text {
                text: "90"
                color: "black"
                font.pixelSize: 30
                font.bold: true
                x: 476.9; y: 55.7
            }

            Image {
                source: "qrc:/img_Lab05/icons/Road/mdi_turn-right-bold.svg"
                x: 573.6; y: 24.6
                width: 58
                fillMode: Image.PreserveAspectFit
            }

            Text {
                text: "372 m"
                color: "white"
                font.pixelSize: 25
                font.bold: true
                x: 641.9; y: 21.8
            }

            Text {
                text: "Enter St. Street and\ntake first right"
                color: "#00CCFF"
                font.pixelSize: 10
                font.bold: true
                lineHeight: 1.2
                x: 643.1; y: 56.1
            }

            Image {
                source: "qrc:/img_Lab05/icons/Road/mingcute_steering-wheel-fill.svg"
                x: 765.2; y: 18.9
                width: 80
                fillMode: Image.PreserveAspectFit
            }



            Image {
                source: "qrc:/img_Lab05/icons/Road/mdi_map-marker-outline.svg"
                x: 420.1; y: 508.5
                width: 26
                fillMode: Image.PreserveAspectFit
            }

            Text {
                text: "26 KM"
                color: "white"
                font.pixelSize: 20
                font.bold: true
                x: 449.5; y: 509.9
            }

            Image {
                source: "qrc:/img_Lab05/icons/Road/mdi_clock-time-four-outline.svg"
                x: 780.7; y: 512.6
                width: 26
                fillMode: Image.PreserveAspectFit
            }

            Text {
                text: "26 Min"
                color: "white"
                font.pixelSize: 20
                font.bold: true
                x: 809.3; y: 514.2
            }
        }

        // TACHOMETER (trái)
        Image {
            id: tachoBg
            source: "qrc:/img_Lab05/Tacometer.png"
            x: 18; y: 78
            width: 494
            fillMode: Image.PreserveAspectFit
        }

        // Kim tachometer
        Item {
            id: tachoNeedle
            x: tachoBg.x + tachoBg.paintedWidth * 0.5
            y: tachoBg.y + tachoBg.paintedHeight * 0.5
            width: 1; height: 1
            transformOrigin: Item.TopLeft

            rotation: backend ? backend.tachoAngle : 147

            Behavior on rotation { NumberAnimation { duration: 150; easing.type: Easing.OutQuad } }

            Rectangle {
                x: 0; y: -2
                width: 155; height: 4
                color: clusterWindow.colors.accent
                radius: 2

                Behavior on color { ColorAnimation { duration: 600 } }

                Rectangle {
                    anchors.right: parent.right
                    anchors.verticalCenter: parent.verticalCenter
                    width: 6; height: 6; radius: 3
                    color: "#ffffff"
                }
            }

            // Trục xoay
            Rectangle {
                x: -14; y: -14
                width: 28; height: 28; radius: 14
                color: "#222831"
                border.color: clusterWindow.colors.accent
                border.width: 2
            }
        }

        // Giá trị RPM
        Text {
            x: tachoBg.x + tachoBg.paintedWidth * 0.5 - 35
            y: tachoBg.y + tachoBg.paintedHeight * 0.62
            text: backend ? Math.round(backend.tachoValue).toString() + "\nRPM" : "0\nRPM"
            color: "#ffffff"
            font.pixelSize: 22
            font.bold: true
            horizontalAlignment: Text.AlignHCenter
        }

        // SPEEDOMETER (phải)
        Image {
            id: speedoBg
            source: "qrc:/img_Lab05/Speedometer.png"
            x: 768; y: 98
            width: 460
            fillMode: Image.PreserveAspectFit
        }

        // Kim speedometer
        Item {
            id: speedNeedle
            x: speedoBg.x + speedoBg.paintedWidth * 0.5
            y: speedoBg.y + speedoBg.paintedHeight * 0.5
            width: 1; height: 1
            transformOrigin: Item.TopLeft

            rotation: backend ? backend.speedAngle : 147

            Behavior on rotation { NumberAnimation { duration: 150; easing.type: Easing.OutQuad } }

            Rectangle {
                x: 0; y: -2
                width: 140; height: 4
                color: clusterWindow.colors.accent
                radius: 2
                Behavior on color { ColorAnimation { duration: 600 } }

                Rectangle {
                    anchors.right: parent.right
                    anchors.verticalCenter: parent.verticalCenter
                    width: 6; height: 6; radius: 3
                    color: "#ffffff"
                }
            }
            Rectangle {
                x: -14; y: -14
                width: 28; height: 28; radius: 14
                color: "#222831"
                border.color: clusterWindow.colors.accent
                border.width: 2
            }
        }

        // Giá trị tốc độ
        Text {
            x: speedoBg.x + speedoBg.paintedWidth * 0.5 - 45
            y: speedoBg.y + speedoBg.paintedHeight * 0.6
            text: backend ? Math.round(backend.speedValue).toString() + "\nkm/h" : "0\nkm/h"
            color: "#ffffff"
            font.pixelSize: 22
            font.bold: true
            horizontalAlignment: Text.AlignHCenter
        }

        // DẢI ICON CẢNH BÁO TRÁI

        // Xi nhan trái
        Image {
            source: "qrc:/img_Lab05/icons/icons-left-checked/icon-park-solid_right-two.svg"
            x: 285; y: 51; width: 36
            fillMode: Image.PreserveAspectFit
            opacity: {
                if (!backend) return 0.2
                if (backend.hazardActive && blinkTimer.blinkState) return 1.0
                if (backend.leftTurnActive && blinkTimer.blinkState) return 1.0
                return 0.2
            }
        }

        Image {
            source: "qrc:/img_Lab05/icons/icons-left-checked/mdi_car-handbrake.svg"
            x: 239; y: 70; width: 36
            fillMode: Image.PreserveAspectFit
            opacity: 0.2
        }
        Image {
            source: "qrc:/img_Lab05/icons/icons-left-checked/mdi_car-battery.svg"
            x: 197; y: 93; width: 36
            fillMode: Image.PreserveAspectFit
            opacity: backend && backend.batteryActive ? 1.0 : 0.2
        }
        Image {
            source: "qrc:/img_Lab05/icons/icons-left-checked/ph_engine-bold.svg"
            x: 155; y: 116; width: 36
            fillMode: Image.PreserveAspectFit
            opacity: 0.2
        }
        Image {
            source: "qrc:/img_Lab05/icons/icons-left-checked/mdi_oil.svg"
            x: 115; y: 141; width: 36
            fillMode: Image.PreserveAspectFit
            opacity: backend && backend.oilActive ? 1.0 : 0.2
        }
        Image {
            source: "qrc:/img_Lab05/icons/icons-left-checked/mdi_car-tire-alert.svg"
            x: 73; y: 164; width: 36
            fillMode: Image.PreserveAspectFit
            opacity: 0.2
        }

        // DẢI ICON CẢNH BÁO PHẢI

        // Xi nhan phải
        Image {
            source: "qrc:/img_Lab05/icons/icons-right-checked/icon-park-solid_right-two.svg"
            x: 961; y: 51; width: 36
            fillMode: Image.PreserveAspectFit
            opacity: {
                if (!backend) return 0.2
                if (backend.hazardActive && blinkTimer.blinkState) return 1.0
                if (backend.rightTurnActive && blinkTimer.blinkState) return 1.0
                return 0.2
            }
        }
        Image {
            source: "qrc:/img_Lab05/icons/icons-right-checked/mdi_seatbelt.svg"
            x: 1007; y: 70; width: 36
            fillMode: Image.PreserveAspectFit
            opacity: 0.2
        }
        Image {
            source: "qrc:/img_Lab05/icons/icons-right-checked/mdi_car-brake-parking.svg"
            x: 1049; y: 93; width: 36
            fillMode: Image.PreserveAspectFit
            opacity: 0.2
        }
        // Đèn cos (dimmed)
        Image {
            source: "qrc:/img_Lab05/icons/icons-right-checked/mdi_car-light-dimmed.svg"
            x: 1091; y: 116; width: 36
            fillMode: Image.PreserveAspectFit
            opacity: backend && backend.lowBeamActive ? 1.0 : 0.2
        }
        // Đèn pha (high beam)
        Image {
            source: "qrc:/img_Lab05/icons/icons-right-checked/mdi_car-light-high.svg"
            x: 1131; y: 141; width: 36
            fillMode: Image.PreserveAspectFit
            opacity: backend && backend.hiBeamActive ? 1.0 : 0.2
        }
        // Đèn sương mù
        Image {
            source: "qrc:/img_Lab05/icons/icons-right-checked/mdi_car-light-fog.svg"
            x: 1173; y: 164; width: 36
            fillMode: Image.PreserveAspectFit
            opacity: backend && backend.fogLightActive ? 1.0 : 0.2
        }

        // THANH NHIÊN LIỆU VÀ NƯỚC LÀM MÁT
        Item {
            id: fuelGauge
            x: 5; y: 302
            width: 250; height: 225
            property real fuelLevel: 0.5

            Rectangle {
                anchors.fill: parent
                color: "transparent"
            }

            // 1. Ảnh nền (Trắng)
            Canvas {
                id: fuelBgCanvas
                anchors.fill: parent
                onPaint: {
                    var ctx = getContext("2d");
                    ctx.reset();
                    ctx.fillStyle = "#ffffff";
                    ctx.fillRect(0, 0, width, height);
                    ctx.globalCompositeOperation = "destination-in";
                    ctx.drawImage("qrc:/img_Lab05/icons/Vector 1.png", 0, 0, width, height);
                }
                Component.onCompleted: loadImage("qrc:/img_Lab05/icons/Vector 1.png")
                onImageLoaded: requestPaint()
            }

            // 2. Phần điền đầy (Xanh lá) có Clip
            Item {
                id: fuelClip
                width: parent.width
                height: parent.height * fuelGauge.fuelLevel
                anchors.bottom: parent.bottom
                clip: true

                Canvas {
                    id: fuelFillCanvas
                    width: fuelGauge.width
                    height: fuelGauge.height
                    anchors.bottom: parent.bottom
                    onPaint: {
                        var ctx = getContext("2d");
                        ctx.reset();
                        ctx.fillStyle = "#00ff00";
                        ctx.fillRect(0, 0, width, height);
                        ctx.globalCompositeOperation = "destination-in";
                        ctx.drawImage("qrc:/img_Lab05/icons/Vector 1.png", 0, 0, width, height);
                    }
                    Component.onCompleted: loadImage("qrc:/img_Lab05/icons/Vector 1.png")
                    onImageLoaded: requestPaint()
                }
            }

        }

        Item {
            id: coolantGauge
            x: 1020; y: 302
            width: 250; height: 225
            property real coolantLevel: 0.5

            Rectangle {
                anchors.fill: parent
                color: "transparent"
            }

            // 1. Ảnh nền (Trắng)
            Canvas {
                id: coolantBgCanvas
                anchors.fill: parent
                onPaint: {
                    var ctx = getContext("2d");
                    ctx.reset();
                    ctx.fillStyle = "#ffffff";
                    ctx.fillRect(0, 0, width, height);
                    ctx.globalCompositeOperation = "destination-in";
                    ctx.drawImage("qrc:/img_Lab05/icons/Vector 2.png", 0, 0, width, height);
                }
                Component.onCompleted: loadImage("qrc:/img_Lab05/icons/Vector 2.png")
                onImageLoaded: requestPaint()
            }

            // 2. Phần điền đầy (Xanh lá) có Clip
            Item {
                id: coolantClip
                width: parent.width
                height: parent.height * coolantGauge.coolantLevel
                anchors.bottom: parent.bottom
                clip: true

                Canvas {
                    id: coolantFillCanvas
                    width: coolantGauge.width
                    height: coolantGauge.height
                    anchors.bottom: parent.bottom
                    onPaint: {
                        var ctx = getContext("2d");
                        ctx.reset();
                        ctx.fillStyle = "#00ff00";
                        ctx.fillRect(0, 0, width, height);
                        ctx.globalCompositeOperation = "destination-in";
                        ctx.drawImage("qrc:/img_Lab05/icons/Vector 2.png", 0, 0, width, height);
                    }
                    Component.onCompleted: loadImage("qrc:/img_Lab05/icons/Vector 2.png")
                    onImageLoaded: requestPaint()
                }
            }

        }



        // Gauge icons
        Image {
            source: "qrc:/img_Lab05/icons/feaul.svg"
            x: 15; y: 259; width: 32
            fillMode: Image.PreserveAspectFit
        }
        Image {
            source: "qrc:/img_Lab05/icons/desal.svg"
            x: 1225; y: 259; width: 32
            fillMode: Image.PreserveAspectFit
        }

        // PHẦN ĐIỀU KHIỂN DƯỚI CLUSTER
        Item {
            id: controlsArea
            anchors.top: mainPanel.bottom
            anchors.topMargin: 12
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.bottom: parent.bottom
            anchors.bottomMargin: 8

            // Nền mờ cho khu điều khiển
            Rectangle {
                anchors.fill: parent
                anchors.margins: 8
                color: Qt.rgba(0,0,0,0.35)
                radius: 12
                border.color: Qt.rgba(1,1,1,0.08)
                border.width: 1
            }

            // Hàng 1: 2 Slider Tacho + Speed
            Row {
                id: sliderRow
                anchors.top: parent.top
                anchors.topMargin: 10
                anchors.horizontalCenter: parent.horizontalCenter
                spacing: 60

                // Cụm Tacho
                Column {
                    spacing: 4
                    anchors.verticalCenter: parent.verticalCenter

                    Text {
                        text: "TACHOMETER"
                        color: "#aaaaaa"
                        font.pixelSize: 11
                        font.letterSpacing: 1.5
                        anchors.horizontalCenter: parent.horizontalCenter
                    }
                    Row {
                        spacing: 10
                        QSlider {
                            id: tachoSlider
                            widthProgressBar: 450
                            heightProgressBar: 10
                            sizePoint: 24
                            colorBackground: "#1e2a3a"
                            colorTimeLine: clusterWindow.colors.accent
                            colorPoint: "#ffffff"
                            anchors.verticalCenter: parent.verticalCenter
                            onPositionChanged: if (backend) backend.setTachoValue(positionPoint, widthProgressBar)
                        }
                        Text {
                            text: backend ? Math.round(backend.tachoValue) + " rpm" : "0 rpm"
                            color: clusterWindow.colors.accent
                            font.pixelSize: 13
                            font.bold: true
                            anchors.verticalCenter: parent.verticalCenter
                            width: 75
                        }
                    }
                }

                // Cụm Speed
                Column {
                    spacing: 4
                    anchors.verticalCenter: parent.verticalCenter

                    Text {
                        text: "SPEEDOMETER"
                        color: "#aaaaaa"
                        font.pixelSize: 11
                        font.letterSpacing: 1.5
                        anchors.horizontalCenter: parent.horizontalCenter
                    }
                    Row {
                        spacing: 10
                        QSlider {
                            id: speedSlider
                            widthProgressBar: 450
                            heightProgressBar: 10
                            sizePoint: 24
                            colorBackground: "#1e2a3a"
                            colorTimeLine: clusterWindow.colors.accent
                            colorPoint: "#ffffff"
                            anchors.verticalCenter: parent.verticalCenter
                            onPositionChanged: if (backend) backend.setSpeedValue(positionPoint, widthProgressBar)
                        }
                        Text {
                            text: backend ? Math.round(backend.speedValue) + " / 220 km/h" : "0 / 220 km/h"
                            color: clusterWindow.colors.accent
                            font.pixelSize: 13
                            font.bold: true
                            anchors.verticalCenter: parent.verticalCenter
                            width: 80
                        }
                    }
                }
            }

            // Hàng 2: Nút điều khiển
            Row {
                id: buttonRow
                anchors.bottom: parent.bottom
                anchors.bottomMargin: 10
                anchors.horizontalCenter: parent.horizontalCenter
                spacing: 12

                // Xi nhan trái
                QButton {
                    id: btnLeft
                    text: "◀ LEFT"
                    width: 110; height: 44
                    fontSize: 14
                    colorNormal:   backend && backend.leftTurnActive ? "#e67e22" : "#1e2a3a"
                    colorPressed:  "#c0392b"
                    onClicked: if (backend) backend.toggleLeftTurn()
                }

                // Xi nhan phải
                QButton {
                    text: "RIGHT ▶"
                    width: 110; height: 44
                    fontSize: 14
                    colorNormal:   backend && backend.rightTurnActive ? "#e67e22" : "#1e2a3a"
                    colorPressed:  "#c0392b"
                    onClicked: if (backend) backend.toggleRightTurn()
                }

                // Hazard
                QButton {
                    text: "⚠ HAZARD"
                    width: 120; height: 44
                    fontSize: 14
                    colorNormal:   backend && backend.hazardActive ? "#c0392b" : "#1e2a3a"
                    colorPressed:  "#922b21"
                    onClicked: if (backend) backend.toggleHazard()
                }

                // Đèn pha
                QButton {
                    text: "💡 HI-BEAM"
                    width: 120; height: 44
                    fontSize: 13
                    colorNormal:   backend && backend.hiBeamActive ? "#2980b9" : "#1e2a3a"
                    colorPressed:  "#1a5276"
                    onClicked: if (backend) backend.toggleHiBeam()
                }

                // Đèn cos
                QButton {
                    text: "🔅 LO-BEAM"
                    width: 120; height: 44
                    fontSize: 13
                    colorNormal:   backend && backend.lowBeamActive ? "#27ae60" : "#1e2a3a"
                    colorPressed:  "#1e8449"
                    onClicked: if (backend) backend.toggleLowBeam()
                }

                // Đèn sương mù
                QButton {
                    text: "🌫 FOG"
                    width: 100; height: 44
                    fontSize: 14
                    colorNormal:   backend && backend.fogLightActive ? "#8e44ad" : "#1e2a3a"
                    colorPressed:  "#6c3483"
                    onClicked: if (backend) backend.toggleFogLight()
                }

                // Separator
                Rectangle { width: 1; height: 44; color: Qt.rgba(1,1,1,0.15); anchors.verticalCenter: parent.verticalCenter }

                // Drive Mode Buttons
                Repeater {
                    model: [
                        { label: "NORMAL", idx: 0 },
                        { label: "AUTO",   idx: 1 },
                        { label: "SPORT",  idx: 2 }
                    ]
                    delegate: QButton {
                        required property var modelData
                        text: modelData.label
                        width: 90; height: 44
                        fontSize: 13
                        colorNormal: (backend && backend.driveMode === modelData.idx)
                                     ? clusterWindow.modeColors[modelData.idx].accent
                                     : "#1e2a3a"
                        colorPressed: "#333"
                        onClicked: if (backend) backend.setDriveMode(modelData.idx)
                    }
                }

                // Separator
                Rectangle { width: 1; height: 44; color: Qt.rgba(1,1,1,0.15); anchors.verticalCenter: parent.verticalCenter }

                // Warning toggles
                QButton {
                    text: "🔧 OIL"
                    width: 90; height: 44
                    fontSize: 14
                    colorNormal:   backend && backend.oilActive ? "#e74c3c" : "#1e2a3a"
                    colorPressed:  "#c0392b"
                    onClicked: if (backend) backend.toggleOil()
                }
                QButton {
                    text: "🔋 BATT"
                    width: 90; height: 44
                    fontSize: 14
                    colorNormal:   backend && backend.batteryActive ? "#e74c3c" : "#1e2a3a"
                    colorPressed:  "#c0392b"
                    onClicked: if (backend) backend.toggleBattery()
                }
            }
        } // controlsArea

    } // dashPanel
} // Window
