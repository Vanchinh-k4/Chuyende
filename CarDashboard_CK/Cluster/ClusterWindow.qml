import QtQuick 2.15
import QtQuick.Window 2.15
import "../Common"

Window {
    id: clusterWindow
    // width:  1280
    // height: 680
    // minimumWidth:  1280
    // minimumHeight: 680
    // maximumWidth:  1280
    // maximumHeight: 680

    // Kích thước ẩn mô phỏng
    width:  1280
    height: 568
    minimumWidth:  1280
    minimumHeight: 568
    maximumWidth:  1280
    maximumHeight: 568

    visible: true
    title: "CarDashboard_CK — Cluster"

    property var backend: null

    // ============================================================
    // LAYOUT SYSTEM
    // ============================================================
    readonly property int appW: 1280
    readonly property int appH: 680

    readonly property int mainPanelH: 560
    readonly property int controlPanelH: 112
    readonly property int controlPanelY: appH - controlPanelH

    readonly property int topBarWidth: 400
    readonly property int topBarY: 0
    readonly property int topStatusY: 15
    readonly property int weatherX: 350
    readonly property int clockX: 840

    // Vùng đồng hồ trái/phải
    readonly property int gaugeSize: 445
    readonly property int tachoSize: 445
    readonly property int speedoSize: 445
    readonly property int gaugeTopY: 70

    readonly property int leftGaugeX: 72
    readonly property int rightGaugeX: appW - leftGaugeX - speedoSize

    readonly property real leftGaugeCenterX: leftGaugeX + tachoSize / 2
    readonly property real rightGaugeCenterX: rightGaugeX + speedoSize / 2
    readonly property real gaugeCenterY: gaugeTopY + gaugeSize / 2

    readonly property real tachoX: leftGaugeX
    readonly property real tachoY: gaugeTopY
    readonly property real speedoX: rightGaugeX
    readonly property real speedoY: gaugeTopY

    readonly property int tachoNeedleLength: 140
    readonly property int speedNeedleLength: 140

    // 9 icon cảnh báo hàng ngang trên cùng
    readonly property int topWarnIconSize: 30
    readonly property int topWarnY: 15
    readonly property int topWarnSpacing: 18

    // Icon xi nhan trái/phải
    readonly property int warnIconSize: 40

    // Slider + button dưới
    readonly property int sliderWidth: 430
    readonly property int sliderLabelW1: 80
    readonly property int sliderLabelW2: 100
    readonly property int buttonH: 40

    // ============================================================
    // MÀU THEO CHẾ ĐỘ LÁI
    // ============================================================
    readonly property var modeColors: [
        { bg1: "#070d1a", bg2: "#0d1e38", accent: "#3a8fff", modeText: "NORMAL",  modeColor: "#3a8fff" },
        { bg1: "#071a0d", bg2: "#0d3820", accent: "#38ffaa", modeText: "AUTO",    modeColor: "#38ffaa" },
        { bg1: "#1a0707", bg2: "#380d0d", accent: "#ff4444", modeText: "SPORT",   modeColor: "#ff4444" }
    ]

    property int currentMode: (backend && backend.driveMode !== undefined) ? backend.driveMode : 0
    property var colors: modeColors[currentMode]

    Timer {
        id: blinkTimer
        interval: 500
        repeat: true
        running: backend && (backend.leftTurnActive || backend.rightTurnActive || backend.hazardActive)
        property bool blinkState: true
        onTriggered: blinkState = !blinkState
        onRunningChanged: if (!running) blinkState = true
    }

    // ============================================================
    // NỀN CHÍNH
    // ============================================================
    Rectangle {
        id: bgRect
        anchors.fill: parent
        gradient: Gradient {
            orientation: Gradient.Vertical
            GradientStop { position: 0.0; color: clusterWindow.colors.bg1 }
            GradientStop { position: 1.0; color: clusterWindow.colors.bg2 }
        }
    }

    Rectangle {
        anchors.fill: parent
        color: clusterWindow.colors.bg1
        opacity: 0
        Behavior on color { ColorAnimation { duration: 600 } }
    }

    // ============================================================
    // PANEL DASHBOARD CHÍNH
    // ============================================================
    Item {
        id: dashPanel
        anchors.fill: parent

        Image {
            id: mainPanel
            source: "qrc:/img_Lab05/Panel_2.png"
            x: 0
            y: 0
            width: clusterWindow.appW
            height: clusterWindow.mainPanelH
            fillMode: Image.Stretch
            opacity: 0.85
        }

        Rectangle {
            id: panelModeColor
            x: mainPanel.x
            y: mainPanel.y
            width: mainPanel.width
            height: mainPanel.height
            color: clusterWindow.colors.accent
            opacity: 0.11

            Behavior on color {
                ColorAnimation { duration: 600 }
            }

            Behavior on opacity {
                NumberAnimation { duration: 300 }
            }
        }

        // ============================================================
        // THÔNG TIN Ở GIỮA
        // ============================================================
        Item {
            id: centerInfoArea
            x: 0
            y: 0
            width: clusterWindow.appW
            height: clusterWindow.mainPanelH
            z: 18

            Image {
                id: centerTopLine
                source: "qrc:/img_Lab05/center/Polygon 2.png"
                anchors.horizontalCenter: parent.horizontalCenter
                y: 55
                width: 650
                height: 90
                fillMode: Image.PreserveAspectFit
                smooth: true
            }

            Image {
                id: centerBottomLine
                source: "qrc:/img_Lab05/center/Polygon 1.png"
                anchors.horizontalCenter: parent.horizontalCenter
                y: 300
                width: 350
                height: 90
                fillMode: Image.PreserveAspectFit
                smooth: true
            }

            Item {
                id: navigationInfo
                anchors.horizontalCenter: parent.horizontalCenter
                y: 185
                width: 324
                height: 85

                Image {
                    id: navArrow
                    source: "qrc:/img_Lab05/center/Group 1.png"
                    x: 0
                    y: 0
                    width: 40
                    height: 40
                    fillMode: Image.PreserveAspectFit
                    smooth: true
                }

                Image {
                    id: navDistance
                    source: "qrc:/img_Lab05/6.7 Km.png"
                    x: navArrow.x + navArrow.width + 10
                    y: -1
                    width: 95
                    height: 32
                    fillMode: Image.PreserveAspectFit
                    smooth: true
                }

                Image {
                    id: navInstruction
                    source: "qrc:/img_Lab05/center/Take a slight left turn for I-395 North.png"
                    x: navDistance.x
                    y: navDistance.y + navDistance.height
                    width: 205
                    height: 48
                    fillMode: Image.PreserveAspectFit
                    smooth: true
                }

                Image {
                    id: speedLimitSign
                    source: "qrc:/img_Lab05/center/image 4.png"
                    x: navInstruction.x + navInstruction.width + 14
                    y: -3
                    width: 54
                    height: 68
                    fillMode: Image.PreserveAspectFit
                    smooth: true
                }
            }

            Item {
                id: mileageInfo
                anchors.horizontalCenter: parent.horizontalCenter
                y: 388
                width: 350
                height: 62
                z: 20

                Item {
                    id: driveModeInfo
                    x: 0
                    y: 0
                    width: 90
                    height: 58

                    Rectangle {
                        id: modeLabel
                        anchors.horizontalCenter: parent.horizontalCenter
                        y: 0
                        width: 82
                        height: 24
                        radius: 12
                        color: Qt.rgba(0, 0, 0, 0.35)
                        border.color: clusterWindow.colors.accent
                        border.width: 1

                        Text {
                            anchors.centerIn: parent
                            text: clusterWindow.colors.modeText
                            color: clusterWindow.colors.accent
                            font.pixelSize: 10
                            font.bold: true
                            font.letterSpacing: 1.2
                        }

                        Behavior on border.color {
                            ColorAnimation { duration: 600 }
                        }
                    }

                    Image {
                        source: "qrc:/img_Lab05/center/Mode.png"
                        anchors.horizontalCenter: parent.horizontalCenter
                        y: 28
                        width: 52
                        height: 16
                        fillMode: Image.PreserveAspectFit
                        smooth: true
                        opacity: 1.0
                    }
                }

                Item {
                    id: mileageCenterInfo
                    anchors.horizontalCenter: parent.horizontalCenter
                    y: 0
                    width: 120
                    height: 58

                    Image {
                        source: "qrc:/img_Lab05/center/14,175.png"
                        anchors.horizontalCenter: parent.horizontalCenter
                        y: 0
                        width: 78
                        height: 25
                        fillMode: Image.PreserveAspectFit
                        smooth: true
                        opacity: 1.0
                    }

                    Image {
                        source: "qrc:/img_Lab05/Total Kilometer.png"
                        anchors.horizontalCenter: parent.horizontalCenter
                        y: 28
                        width: 96
                        height: 18
                        fillMode: Image.PreserveAspectFit
                        smooth: true
                        opacity: 1.0
                    }
                }

                Item {
                    id: gearInfo
                    x: parent.width - width
                    y: -3
                    width: 90
                    height: 62

                    Image {
                        source: "qrc:/img_Lab05/center/Group 67.png"
                        anchors.centerIn: parent
                        width: 74
                        height: 50
                        fillMode: Image.PreserveAspectFit
                        smooth: true
                        opacity: 1.0
                    }
                }
            }
        }

        // ============================================================
        // ĐỒNG HỒ TRÁI - TACHOMETER
        // ============================================================
        Image {
            id: tachoBg
            source: "qrc:/img_Lab05/Tacometer.png"
            x: clusterWindow.tachoX
            y: clusterWindow.tachoY
            width: clusterWindow.tachoSize
            height: clusterWindow.tachoSize
            fillMode: Image.PreserveAspectFit
            smooth: true
        }

        Item {
            id: tachoNeedle
            x: tachoBg.x + tachoBg.paintedWidth * 0.5
            y: tachoBg.y + tachoBg.paintedHeight * 0.5
            width: 1
            height: 1
            transformOrigin: Item.TopLeft
            rotation: backend ? backend.tachoAngle : 147

            Behavior on rotation {
                NumberAnimation {
                    duration: 150
                    easing.type: Easing.OutQuad
                }
            }

            Rectangle {
                x: 0
                y: -2
                width: clusterWindow.tachoNeedleLength
                height: 4
                color: clusterWindow.colors.accent
                radius: 2

                Behavior on color {
                    ColorAnimation { duration: 600 }
                }

                Rectangle {
                    anchors.right: parent.right
                    anchors.verticalCenter: parent.verticalCenter
                    width: 6
                    height: 6
                    radius: 3
                    color: "#ffffff"
                }
            }

            Rectangle {
                x: -14
                y: -14
                width: 28
                height: 28
                radius: 14
                color: "#222831"
                border.color: clusterWindow.colors.accent
                border.width: 2

                Behavior on border.color {
                    ColorAnimation { duration: 600 }
                }
            }
        }

        Text {
            width: 130
            x: tachoBg.x + tachoBg.paintedWidth * 0.5 - width / 2
            y: tachoBg.y + tachoBg.paintedHeight * 0.62
            text: backend ? Math.round(backend.tachoValue).toString() + "\nRPM" : "0\nRPM"
            color: "#ffffff"
            font.pixelSize: 22
            font.bold: true
            horizontalAlignment: Text.AlignHCenter
        }

        // ============================================================
        // ĐỒNG HỒ PHẢI - SPEEDOMETER
        // ============================================================
        Image {
            id: speedoBg
            source: "qrc:/img_Lab05/Speedometer.png"
            x: clusterWindow.speedoX
            y: clusterWindow.speedoY
            width: clusterWindow.speedoSize
            height: clusterWindow.speedoSize
            fillMode: Image.PreserveAspectFit
            smooth: true
        }

        Item {
            id: speedNeedle
            x: speedoBg.x + speedoBg.paintedWidth * 0.5
            y: speedoBg.y + speedoBg.paintedHeight * 0.5
            width: 1
            height: 1
            transformOrigin: Item.TopLeft
            rotation: backend ? backend.speedAngle : 147

            Behavior on rotation {
                NumberAnimation {
                    duration: 150
                    easing.type: Easing.OutQuad
                }
            }

            Rectangle {
                x: 0
                y: -2
                width: clusterWindow.speedNeedleLength
                height: 4
                color: clusterWindow.colors.accent
                radius: 2

                Behavior on color {
                    ColorAnimation { duration: 600 }
                }

                Rectangle {
                    anchors.right: parent.right
                    anchors.verticalCenter: parent.verticalCenter
                    width: 6
                    height: 6
                    radius: 3
                    color: "#ffffff"
                }
            }

            Rectangle {
                x: -14
                y: -14
                width: 28
                height: 28
                radius: 14
                color: "#222831"
                border.color: clusterWindow.colors.accent
                border.width: 2

                Behavior on border.color {
                    ColorAnimation { duration: 600 }
                }
            }
        }

        Text {
            width: 160
            x: speedoBg.x + speedoBg.paintedWidth * 0.5 - width / 2
            y: speedoBg.y + speedoBg.paintedHeight * 0.62
            text: backend ? Math.round(backend.speedValue).toString() + "\nkm/h" : "0\nKm/h"
            color: "#ffffff"
            font.pixelSize: 22
            font.bold: true
            horizontalAlignment: Text.AlignHCenter
        }

        // ============================================================
        // ICON XI NHAN TRÁI - PHẢI
        // ============================================================
        Image {
            source: "qrc:/img_Lab05/icons/icons-left-checked/icon-park-solid_right-two.svg"
            width: clusterWindow.warnIconSize
            height: clusterWindow.warnIconSize
            x: 320
            y: 35
            fillMode: Image.PreserveAspectFit
            smooth: true
            z: 8
            opacity: {
                if (!backend) return 0.2
                if (backend.hazardActive && blinkTimer.blinkState) return 1.0
                if (backend.leftTurnActive && blinkTimer.blinkState) return 1.0
                return 0.2
            }
        }

        Image {
            source: "qrc:/img_Lab05/icons/icons-right-checked/icon-park-solid_right-two.svg"
            width: clusterWindow.warnIconSize
            height: clusterWindow.warnIconSize
            x: 930
            y: 35
            fillMode: Image.PreserveAspectFit
            smooth: true
            z: 8
            opacity: {
                if (!backend) return 0.2
                if (backend.hazardActive && blinkTimer.blinkState) return 1.0
                if (backend.rightTurnActive && blinkTimer.blinkState) return 1.0
                return 0.2
            }
        }

        // ============================================================
        // 9 ICON CẢNH BÁO TRÊN CÙNG
        // ============================================================
        Row {
            id: topWarningIcons
            anchors.horizontalCenter: parent.horizontalCenter
            y: clusterWindow.topWarnY
            spacing: clusterWindow.topWarnSpacing
            z: 20

            Image {
                source: "qrc:/img_Lab05/icons/icons-left-checked/mdi_car-handbrake.svg"
                width: clusterWindow.topWarnIconSize
                height: clusterWindow.topWarnIconSize
                fillMode: Image.PreserveAspectFit
                smooth: true
                opacity: 0.2
            }

            Image {
                source: "qrc:/img_Lab05/icons/icons-left-checked/mdi_car-battery.svg"
                width: clusterWindow.topWarnIconSize
                height: clusterWindow.topWarnIconSize
                fillMode: Image.PreserveAspectFit
                smooth: true
                opacity: backend && backend.batteryActive ? 1.0 : 0.2
            }

            Image {
                source: "qrc:/img_Lab05/icons/icons-left-checked/ph_engine-bold.svg"
                width: clusterWindow.topWarnIconSize
                height: clusterWindow.topWarnIconSize
                fillMode: Image.PreserveAspectFit
                smooth: true
                opacity: 0.2
            }

            Image {
                source: "qrc:/img_Lab05/icons/icons-left-checked/mdi_oil.svg"
                width: clusterWindow.topWarnIconSize
                height: clusterWindow.topWarnIconSize
                fillMode: Image.PreserveAspectFit
                smooth: true
                opacity: backend && backend.oilActive ? 1.0 : 0.2
            }

            Image {
                source: "qrc:/img_Lab05/icons/icons-left-checked/mdi_car-tire-alert.svg"
                width: clusterWindow.topWarnIconSize
                height: clusterWindow.topWarnIconSize
                fillMode: Image.PreserveAspectFit
                smooth: true
                opacity: 0.2
            }

            Image {
                source: "qrc:/img_Lab05/icons/icons-right-checked/mdi_seatbelt.svg"
                width: clusterWindow.topWarnIconSize
                height: clusterWindow.topWarnIconSize
                fillMode: Image.PreserveAspectFit
                smooth: true
                opacity: 0.2
            }

            // 7. Đèn pha
            Image {
                source: "qrc:/img_Lab05/icons/icons-right-checked/mdi_car-light-high.svg"
                width: clusterWindow.topWarnIconSize
                height: clusterWindow.topWarnIconSize
                fillMode: Image.PreserveAspectFit
                smooth: true
                opacity: backend && backend.hiBeamActive ? 1.0 : 0.2
            }

            // 8. Đèn cos
            Image {
                source: "qrc:/img_Lab05/icons/icons-right-checked/mdi_car-light-dimmed.svg"
                width: clusterWindow.topWarnIconSize
                height: clusterWindow.topWarnIconSize
                fillMode: Image.PreserveAspectFit
                smooth: true
                opacity: backend && backend.lowBeamActive ? 1.0 : 0.2
            }

            // 9. Đèn sương mù
            Image {
                source: "qrc:/img_Lab05/icons/icons-right-checked/mdi_car-light-fog.svg"
                width: clusterWindow.topWarnIconSize
                height: clusterWindow.topWarnIconSize
                fillMode: Image.PreserveAspectFit
                smooth: true
                opacity: backend && backend.fogLightActive ? 1.0 : 0.2
            }
        }

        // ============================================================
        // THANH XĂNG / NHIỆT ĐỘ - CĂN THEO TÂM 2 ĐỒNG HỒ
        // ============================================================
        QtObject {
            id: fuelLayout

            property int gaugeW: 285
            property int gaugeH: 95
            property int offsetY: 138

            property int arcW: 270
            property int arcH: 68
            property int arcY: 10

            property int letterSize: 15
            property int letterY: -14
            property int eX: 8
            property int fX: gaugeW - letterSize - 8

            property int percentW: 52
            property int percentH: 20
            property int percentY: 36
        }

        Item {
            id: leftFuelImageGauge
            x: clusterWindow.leftGaugeCenterX - width / 2
            y: clusterWindow.gaugeCenterY + fuelLayout.offsetY
            width: fuelLayout.gaugeW
            height: fuelLayout.gaugeH
            z: 22

            Image {
                source: "qrc:/img_Lab05/C.png"
                x: fuelLayout.eX
                y: fuelLayout.letterY
                width: fuelLayout.letterSize
                height: fuelLayout.letterSize
                fillMode: Image.PreserveAspectFit
                smooth: true
                z: 5
            }

            Image {
                source: "qrc:/img_Lab05/H.png"
                x: fuelLayout.fX
                y: fuelLayout.letterY
                width: fuelLayout.letterSize
                height: fuelLayout.letterSize
                fillMode: Image.PreserveAspectFit
                smooth: true
                z: 5
            }

            Image {
                source: "qrc:/img_Lab05/Group 50.png"
                anchors.horizontalCenter: parent.horizontalCenter
                y: fuelLayout.arcY
                width: fuelLayout.arcW
                height: fuelLayout.arcH
                fillMode: Image.PreserveAspectFit
                smooth: true
            }

            Image {
                source: "qrc:/img_Lab05/icons/feaul.svg"
                anchors.horizontalCenter: parent.horizontalCenter
                y: fuelLayout.percentY
                width: fuelLayout.percentW
                height: fuelLayout.percentH
                fillMode: Image.PreserveAspectFit
                smooth: true
                z: 5
            }
        }

        Item {
            id: rightFuelImageGauge
            x: clusterWindow.rightGaugeCenterX - width / 2
            y: clusterWindow.gaugeCenterY + fuelLayout.offsetY
            width: fuelLayout.gaugeW
            height: fuelLayout.gaugeH
            z: 22

            Image {
                source: "qrc:/img_Lab05/E.png"
                x: fuelLayout.eX
                y: fuelLayout.letterY
                width: fuelLayout.letterSize
                height: fuelLayout.letterSize
                fillMode: Image.PreserveAspectFit
                smooth: true
                z: 5
            }

            Image {
                source: "qrc:/img_Lab05/F.png"
                x: fuelLayout.fX
                y: fuelLayout.letterY
                width: fuelLayout.letterSize
                height: fuelLayout.letterSize
                fillMode: Image.PreserveAspectFit
                smooth: true
                z: 5
            }

            Image {
                source: "qrc:/img_Lab05/Group 50.png"
                anchors.horizontalCenter: parent.horizontalCenter
                y: fuelLayout.arcY
                width: fuelLayout.arcW
                height: fuelLayout.arcH
                fillMode: Image.PreserveAspectFit
                smooth: true
            }

            Image {
                source: "qrc:/img_Lab05/icons/desal.svg"
                anchors.horizontalCenter: parent.horizontalCenter
                y: fuelLayout.percentY
                width: fuelLayout.percentW
                height: fuelLayout.percentH
                fillMode: Image.PreserveAspectFit
                smooth: true
                z: 5
            }
        }

        // ============================================================
        // KHU VỰC ĐIỀU KHIỂN DƯỚI
        // ============================================================
        Item {
            id: controlsArea
            x: 0
            y: clusterWindow.controlPanelY
            width: clusterWindow.appW
            // height: clusterWindow.controlPanelH
            z: 30
            clip: true

            // Ẩn toàn bộ thanh mô phỏng dưới HMI
            height: 0
            visible: false
            enabled: false

            Rectangle {
                anchors.fill: parent
                color: Qt.rgba(0, 0, 0, 0.30)
                border.width: 0
            }

            Rectangle {
                anchors.top: parent.top
                anchors.left: parent.left
                anchors.right: parent.right
                height: 1
                color: Qt.rgba(1, 1, 1, 0.14)
            }

            Row {
                id: sliderRow
                anchors.top: parent.top
                anchors.topMargin: 7
                anchors.horizontalCenter: parent.horizontalCenter
                spacing: 64

                Column {
                    spacing: 3

                    Text {
                        text: "TACHOMETER"
                        color: "#aaaaaa"
                        font.pixelSize: 11
                        font.bold: true
                        font.letterSpacing: 1.5
                        anchors.horizontalCenter: parent.horizontalCenter
                    }

                    Row {
                        spacing: 12

                        QSlider {
                            id: tachoSlider
                            widthProgressBar: clusterWindow.sliderWidth
                            heightProgressBar: 9
                            sizePoint: 24
                            colorBackground: "#1e2a3a"
                            colorTimeLine: clusterWindow.colors.accent
                            colorPoint: "#ffffff"
                            onPositionChanged: if (backend) backend.setTachoValue(positionPoint, widthProgressBar)
                        }

                        Text {
                            text: backend ? Math.round(backend.tachoValue) + " rpm" : "0 rpm"
                            color: clusterWindow.colors.accent
                            font.pixelSize: 13
                            font.bold: true
                            width: clusterWindow.sliderLabelW1
                            verticalAlignment: Text.AlignVCenter
                        }
                    }
                }

                Column {
                    spacing: 3

                    Text {
                        text: "SPEEDOMETER"
                        color: "#aaaaaa"
                        font.pixelSize: 11
                        font.bold: true
                        font.letterSpacing: 1.5
                        anchors.horizontalCenter: parent.horizontalCenter
                    }

                    Row {
                        spacing: 12

                        QSlider {
                            id: speedSlider
                            widthProgressBar: clusterWindow.sliderWidth
                            heightProgressBar: 9
                            sizePoint: 24
                            colorBackground: "#1e2a3a"
                            colorTimeLine: clusterWindow.colors.accent
                            colorPoint: "#ffffff"
                            onPositionChanged: if (backend) backend.setSpeedValue(positionPoint, widthProgressBar)
                        }

                        Text {
                            text: backend ? Math.round(backend.speedValue) + " / 220 km/h" : "0 / 220 km/h"
                            color: clusterWindow.colors.accent
                            font.pixelSize: 13
                            font.bold: true
                            width: clusterWindow.sliderLabelW2
                            verticalAlignment: Text.AlignVCenter
                        }
                    }
                }
            }

            Row {
                id: buttonRow
                anchors.top: parent.top
                anchors.topMargin: 64
                anchors.horizontalCenter: parent.horizontalCenter
                spacing: 7

                QButton {
                    id: btnLeft
                    text: "◀ LEFT"
                    width: 88
                    height: clusterWindow.buttonH
                    fontSize: 13
                    colorNormal: backend && backend.leftTurnActive ? "#e67e22" : "#1e2a3a"
                    colorPressed: "#c0392b"
                    onClicked: if (backend) backend.toggleLeftTurn()
                }

                QButton {
                    text: "HAZARD"
                    width: 90
                    height: clusterWindow.buttonH
                    fontSize: 13
                    colorNormal: backend && backend.hazardActive ? "#c0392b" : "#1e2a3a"
                    colorPressed: "#922b21"
                    onClicked: if (backend) backend.toggleHazard()
                }

                QButton {
                    text: "RIGHT ▶"
                    width: 88
                    height: clusterWindow.buttonH
                    fontSize: 13
                    colorNormal: backend && backend.rightTurnActive ? "#e67e22" : "#1e2a3a"
                    colorPressed: "#c0392b"
                    onClicked: if (backend) backend.toggleRightTurn()
                }

                Rectangle {
                    width: 1
                    height: clusterWindow.buttonH
                    color: Qt.rgba(1, 1, 1, 0.16)
                }

                QButton {
                    text: "HIGH"
                    width: 72
                    height: clusterWindow.buttonH
                    fontSize: 13
                    colorNormal: backend && backend.hiBeamActive ? "#2980b9" : "#1e2a3a"
                    colorPressed: "#1a5276"
                    onClicked: if (backend) backend.toggleHiBeam()
                }

                QButton {
                    text: "LOW"
                    width: 70
                    height: clusterWindow.buttonH
                    fontSize: 13
                    colorNormal: backend && backend.lowBeamActive ? "#27ae60" : "#1e2a3a"
                    colorPressed: "#1e8449"
                    onClicked: if (backend) backend.toggleLowBeam()
                }

                QButton {
                    text: "FOG"
                    width: 70
                    height: clusterWindow.buttonH
                    fontSize: 13
                    colorNormal: backend && backend.fogLightActive ? "#8e44ad" : "#1e2a3a"
                    colorPressed: "#6c3483"
                    onClicked: if (backend) backend.toggleFogLight()
                }

                Rectangle {
                    width: 1
                    height: clusterWindow.buttonH
                    color: Qt.rgba(1, 1, 1, 0.16)
                }

                Repeater {
                    model: [
                        { label: "NORMAL", idx: 0 },
                        { label: "AUTO",   idx: 1 },
                        { label: "SPORT",  idx: 2 }
                    ]

                    delegate: QButton {
                        required property var modelData

                        text: modelData.label
                        width: 82
                        height: clusterWindow.buttonH
                        fontSize: 12
                        colorNormal: (backend && backend.driveMode === modelData.idx)
                                     ? clusterWindow.modeColors[modelData.idx].accent
                                     : "#1e2a3a"
                        colorPressed: "#333333"
                        onClicked: if (backend) backend.setDriveMode(modelData.idx)
                    }
                }

                Rectangle {
                    width: 1
                    height: clusterWindow.buttonH
                    color: Qt.rgba(1, 1, 1, 0.16)
                }

                QButton {
                    text: "OIL"
                    width: 66
                    height: clusterWindow.buttonH
                    fontSize: 13
                    colorNormal: backend && backend.oilActive ? "#e74c3c" : "#1e2a3a"
                    colorPressed: "#c0392b"
                    onClicked: if (backend) backend.toggleOil()
                }

                QButton {
                    text: "BATT"
                    width: 70
                    height: clusterWindow.buttonH
                    fontSize: 13
                    colorNormal: backend && backend.batteryActive ? "#e74c3c" : "#1e2a3a"
                    colorPressed: "#c0392b"
                    onClicked: if (backend) backend.toggleBattery()
                }
            }
        }
    }
}
