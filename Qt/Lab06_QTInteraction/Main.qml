import QtQuick
import QtQuick.Window
import "Common"

Window {
    id: root
    width: 1360
    height: 760
    visible: true
    title: qsTr("Lab06 - QT Interaction")
    color: "#050A17"

    readonly property real panelRatio: 4610 / 2026
    property bool blinkState: true
    required property var dashboardController
    property real temperatureLevel: 0.64
    property real fuelLevel: 0.56

    function mapPositionToValue(position, minValue, maxValue, width) {
        const p = Math.max(0, Math.min(position, width))
        return minValue + (p / width) * (maxValue - minValue)
    }

    function mapValueToPosition(value, minValue, maxValue, width) {
        const v = Math.max(minValue, Math.min(value, maxValue))
        return (v - minValue) * width / (maxValue - minValue)
    }

    Timer {
        interval: 420
        repeat: true
        running: root.dashboardController.turnLeftOn || root.dashboardController.turnRightOn
        onTriggered: root.blinkState = !root.blinkState
    }

    Rectangle {
        anchors.fill: parent
        color: "#040915"
    }

    Image {
        anchors.fill: parent
        source: "qrc:/img_Lab05/shade.png"
        fillMode: Image.PreserveAspectCrop
        opacity: 0.95
    }

    Item {
        id: dashboard
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.top: parent.top
        anchors.topMargin: Math.max(8, root.height * 0.01)
        width: Math.min(parent.width * 0.96,
                        (parent.height - controlArea.height - anchors.topMargin - Math.max(10, root.height * 0.015)) * panelRatio)
        height: width / panelRatio

        Image {
            anchors.fill: parent
            source: "qrc:/img_Lab05/Panel.png"
            fillMode: Image.PreserveAspectFit
            smooth: true
            mipmap: true
        }

        Item {
            id: topBarWrap
            width: dashboard.width * 0.56
            height: width * (375 / 2027)
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: parent.top
            anchors.topMargin: parent.height * 0.07

            Image {
                anchors.fill: parent
                source: "qrc:/img_Lab05/Top%20Bar.png"
                fillMode: Image.PreserveAspectFit
                smooth: true
            }

            Row {
                spacing: topBarWrap.width * 0.015
                anchors.left: parent.left
                anchors.leftMargin: topBarWrap.width * 0.14
                anchors.verticalCenter: parent.verticalCenter

                Image {
                    source: "qrc:/img_Lab05/icons/cloud.svg"
                    width: topBarWrap.height * 0.28
                    height: width
                    fillMode: Image.PreserveAspectFit
                }

                Text {
                    text: "12 \u00B0C"
                    color: "#ECF2FF"
                    font.pixelSize: topBarWrap.height * 0.22
                    font.bold: true
                }
            }


            Text {
                text: "12:14 AM"
                anchors.right: parent.right
                anchors.rightMargin: topBarWrap.width * 0.14
                anchors.verticalCenter: parent.verticalCenter
                color: "#ECF2FF"
                font.pixelSize: topBarWrap.height * 0.22
                font.bold: true
            }
        }

        Item {
            id: leftGauge
            width: dashboard.width * 0.35
            height: width
            anchors.left: parent.left
            anchors.leftMargin: dashboard.width * 0.03
            anchors.verticalCenter: parent.verticalCenter
            anchors.verticalCenterOffset: dashboard.height * 0.07

            Image {
                anchors.fill: parent
                source: "qrc:/img_Lab05/Tacometer.png"
                fillMode: Image.PreserveAspectFit
                smooth: true
            }

            QIndicator {
                anchors.centerIn: parent
                width: parent.width
                height: parent.height
                needleLength: parent.height * 0.39
                needleWidth: parent.width * 0.012
                angle: root.dashboardController.tachoAngle
            }

            Text {
                text: "TACHO: " + Number(root.dashboardController.tachoValue).toFixed(1)
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.bottom: parent.bottom
                anchors.bottomMargin: parent.height * 0.24
                color: "#3FD0FF"
                font.bold: true
                font.pixelSize: parent.width * 0.055
            }
        }

        Item {
            id: rightGauge
            width: dashboard.width * 0.35
            height: width
            anchors.right: parent.right
            anchors.rightMargin: dashboard.width * 0.03
            anchors.verticalCenter: parent.verticalCenter
            anchors.verticalCenterOffset: dashboard.height * 0.07

            Image {
                anchors.fill: parent
                source: "qrc:/img_Lab05/Speedometer.png"
                fillMode: Image.PreserveAspectFit
                smooth: true
            }

            QIndicator {
                anchors.centerIn: parent
                width: parent.width
                height: parent.height
                needleLength: parent.height * 0.38
                needleWidth: parent.width * 0.012
                angle: root.dashboardController.speedAngle
            }

            Text {
                text: "SPEED: " + Number(root.dashboardController.speedValue).toFixed(0)
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.bottom: parent.bottom
                anchors.bottomMargin: parent.height * 0.24
                color: "#3FD0FF"
                font.bold: true
                font.pixelSize: parent.width * 0.055
            }
        }

        Item {
            id: roadPanel
            width: dashboard.width * 0.23
            height: dashboard.height * 0.60
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.verticalCenter: parent.verticalCenter
            anchors.verticalCenterOffset: dashboard.height * 0.07
            z: 2

            Image {
                anchors.fill: parent
                source: "qrc:/img_Lab05/icons/Road/road2.png"
                fillMode: Image.PreserveAspectFit
                smooth: true
            }

            Row {
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.top: parent.top
                anchors.topMargin: parent.height * 0.12
                spacing: parent.width * 0.06

                Image {
                    source: "qrc:/img_Lab05/icons/Road/SpeedLimit.svg"
                    width: roadPanel.width * 0.17
                    height: width
                    fillMode: Image.PreserveAspectFit
                }

                Image {
                    source: "qrc:/img_Lab05/icons/Road/mdi_turn-right-bold.svg"
                    width: roadPanel.width * 0.12
                    height: width
                    fillMode: Image.PreserveAspectFit
                }

                Image {
                    source: "qrc:/img_Lab05/icons/Road/mingcute_steering-wheel-fill.svg"
                    width: roadPanel.width * 0.12
                    height: width
                    fillMode: Image.PreserveAspectFit
                }
            }

            Image {
                source: "qrc:/img_Lab05/icons/Road/car.png"
                width: roadPanel.width * 0.14
                height: width
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.horizontalCenterOffset: -roadPanel.width * 0.02
                anchors.bottom: parent.bottom
                anchors.bottomMargin: parent.height * 0.50
                fillMode: Image.PreserveAspectFit
                smooth: true
            }

            Image {
                source: "qrc:/img_Lab05/icons/Road/car.png"
                width: roadPanel.width * 0.26
                height: width
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.horizontalCenterOffset: roadPanel.width * 0.08
                anchors.bottom: parent.bottom
                anchors.bottomMargin: parent.height * 0.08
                fillMode: Image.PreserveAspectFit
                smooth: true
            }

            Row {
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.bottom: parent.bottom
                anchors.bottomMargin: parent.height * 0.03
                spacing: roadPanel.width * 0.10

                Row {
                    spacing: roadPanel.width * 0.012

                    Image {
                        source: "qrc:/img_Lab05/icons/Road/mdi_map-marker-outline.svg"
                        width: roadPanel.width * 0.045
                        height: width
                        fillMode: Image.PreserveAspectFit
                    }

                    Text {
                        text: "26 KM"
                        color: "#ECF2FF"
                        font.pixelSize: roadPanel.width * 0.06
                        font.bold: true
                    }
                }

                Row {
                    spacing: roadPanel.width * 0.012

                    Image {
                        source: "qrc:/img_Lab05/icons/Road/mdi_clock-time-four-outline.svg"
                        width: roadPanel.width * 0.045
                        height: width
                        fillMode: Image.PreserveAspectFit
                    }

                    Text {
                        text: "22 Min"
                        color: "#ECF2FF"
                        font.pixelSize: roadPanel.width * 0.06
                        font.bold: true
                    }
                }
            }
        }

        Canvas {
            id: leftCurveBar
            width: dashboard.width * 0.10
            height: dashboard.height * 0.50
            anchors.left: parent.left
            anchors.leftMargin: dashboard.width * 0.004
            anchors.verticalCenter: leftGauge.verticalCenter
            anchors.verticalCenterOffset: dashboard.height * 0.15
            z: 6

            onPaint: {
                const ctx = getContext("2d")
                ctx.clearRect(0, 0, width, height)

                const cx = width * 0.995
                const cy = height * 0.66
                const radius = height * 0.34
                const startAngle = Math.PI * 0.76
                const endAngle = Math.PI * 1.29
                const level = Math.max(0.0, Math.min(1.0, root.temperatureLevel))
                const levelStart = endAngle - (endAngle - startAngle) * level

                ctx.lineCap = "round"

                ctx.strokeStyle = "#F3F5F8"
                ctx.lineWidth = Math.max(6, width * 0.078)
                ctx.beginPath()
                ctx.arc(cx, cy, radius, startAngle, endAngle, false)
                ctx.stroke()

                ctx.strokeStyle = "#83CC5B"
                ctx.lineWidth = Math.max(5, width * 0.064)
                ctx.beginPath()
                ctx.arc(cx, cy, radius, levelStart, endAngle, false)
                ctx.stroke()
            }

            onWidthChanged: requestPaint()
            onHeightChanged: requestPaint()
        }

        Image {
            id: leftCurveIcon
            width: leftCurveBar.width * 0.32
            height: width
            anchors.horizontalCenter: leftCurveBar.horizontalCenter
            anchors.horizontalCenterOffset: -leftCurveBar.width * 0.16
            anchors.bottom: leftCurveBar.bottom
            anchors.bottomMargin: leftCurveBar.height * 0.01
            source: "qrc:/img_Lab05/icons/feaul.svg"
            fillMode: Image.PreserveAspectFit
            smooth: true
            z: 7
        }

        Canvas {
            id: rightCurveBar
            width: dashboard.width * 0.10
            height: dashboard.height * 0.50
            anchors.right: parent.right
            anchors.rightMargin: dashboard.width * 0.004
            anchors.verticalCenter: rightGauge.verticalCenter
            anchors.verticalCenterOffset: dashboard.height * 0.15
            z: 6

            onPaint: {
                const ctx = getContext("2d")
                ctx.clearRect(0, 0, width, height)

                const cx = width * 0.005
                const cy = height * 0.66
                const radius = height * 0.34
                const startAngle = -Math.PI * 0.29
                const endAngle = Math.PI * 0.29
                const level = Math.max(0.0, Math.min(1.0, root.fuelLevel))
                const levelStart = endAngle - (endAngle - startAngle) * level

                ctx.lineCap = "round"

                ctx.strokeStyle = "#F3F5F8"
                ctx.lineWidth = Math.max(6, width * 0.078)
                ctx.beginPath()
                ctx.arc(cx, cy, radius, startAngle, endAngle, false)
                ctx.stroke()

                ctx.strokeStyle = "#83CC5B"
                ctx.lineWidth = Math.max(5, width * 0.064)
                ctx.beginPath()
                ctx.arc(cx, cy, radius, levelStart, endAngle, false)
                ctx.stroke()
            }

            onWidthChanged: requestPaint()
            onHeightChanged: requestPaint()
        }

        Image {
            id: rightCurveIcon
            width: rightCurveBar.width * 0.32
            height: width
            anchors.horizontalCenter: rightCurveBar.horizontalCenter
            anchors.horizontalCenterOffset: rightCurveBar.width * 0.16
            anchors.bottom: rightCurveBar.bottom
            anchors.bottomMargin: rightCurveBar.height * 0.01
            source: "qrc:/img_Lab05/icons/desal.svg"
            fillMode: Image.PreserveAspectFit
            smooth: true
            z: 7
        }

        Item {
            id: leftWarnings
            width: dashboard.width * 0.22
            height: dashboard.height * 0.35
            anchors.left: parent.left
            anchors.leftMargin: dashboard.width * 0.018
            anchors.top: parent.top
            anchors.topMargin: dashboard.height * 0.09
            z: 5

            Image {
                source: root.dashboardController.turnLeftOn && root.blinkState
                        ? "qrc:/img_Lab05/icons/icons-left-checked/icon-park-solid_right-two.svg"
                        : "qrc:/img_Lab05/icons/icons-left/icon-park-solid_right-two.svg"
                width: leftWarnings.width * 0.12
                height: width
                x: leftWarnings.width * 0.78
                y: leftWarnings.height * 0.02
                fillMode: Image.PreserveAspectFit
            }

            Image {
                source: "qrc:/img_Lab05/icons/icons-left/mdi_car-handbrake.svg"
                width: leftWarnings.width * 0.12
                height: width
                x: leftWarnings.width * 0.62
                y: leftWarnings.height * 0.15
                fillMode: Image.PreserveAspectFit
            }

            Image {
                source: root.dashboardController.batteryOn
                        ? "qrc:/img_Lab05/icons/icons-left-checked/mdi_car-battery.svg"
                        : "qrc:/img_Lab05/icons/icons-left/mdi_car-battery.svg"
                width: leftWarnings.width * 0.12
                height: width
                x: leftWarnings.width * 0.42
                y: leftWarnings.height * 0.28
                fillMode: Image.PreserveAspectFit
            }

            Image {
                source: root.dashboardController.engineOilOn
                        ? "qrc:/img_Lab05/icons/icons-left-checked/mdi_oil.svg"
                        : "qrc:/img_Lab05/icons/icons-left/mdi_oil.svg"
                width: leftWarnings.width * 0.12
                height: width
                x: leftWarnings.width * 0.24
                y: leftWarnings.height * 0.41
                fillMode: Image.PreserveAspectFit
            }

            Image {
                source: "qrc:/img_Lab05/icons/icons-left/mdi_car-tire-alert.svg"
                width: leftWarnings.width * 0.12
                height: width
                x: leftWarnings.width * 0.06
                y: leftWarnings.height * 0.54
                fillMode: Image.PreserveAspectFit
            }
        }

        Item {
            id: rightWarnings
            width: dashboard.width * 0.22
            height: dashboard.height * 0.35
            anchors.right: parent.right
            anchors.rightMargin: dashboard.width * 0.018
            anchors.top: parent.top
            anchors.topMargin: dashboard.height * 0.09
            z: 5

            Image {
                source: root.dashboardController.turnRightOn && root.blinkState
                        ? "qrc:/img_Lab05/icons/icons-right-checked/icon-park-solid_right-two.svg"
                        : "qrc:/img_Lab05/icons/icons-right/icon-park-solid_right-two.svg"
                width: rightWarnings.width * 0.12
                height: width
                x: rightWarnings.width * 0.00
                y: rightWarnings.height * 0.02
                fillMode: Image.PreserveAspectFit
            }

            Image {
                source: "qrc:/img_Lab05/icons/icons-right-checked/mdi_seatbelt.svg"
                width: rightWarnings.width * 0.12
                height: width
                x: rightWarnings.width * 0.16
                y: rightWarnings.height * 0.15
                fillMode: Image.PreserveAspectFit
            }

            Image {
                source: root.dashboardController.highBeamOn
                        ? "qrc:/img_Lab05/icons/icons-right-checked/mdi_car-light-high.svg"
                        : "qrc:/img_Lab05/icons/icons-right/mdi_car-light-high.svg"
                width: rightWarnings.width * 0.12
                height: width
                x: rightWarnings.width * 0.35
                y: rightWarnings.height * 0.28
                fillMode: Image.PreserveAspectFit
            }

            Image {
                source: "qrc:/img_Lab05/icons/icons-right-checked/mdi_car-light-fog.svg"
                width: rightWarnings.width * 0.12
                height: width
                x: rightWarnings.width * 0.54
                y: rightWarnings.height * 0.41
                fillMode: Image.PreserveAspectFit
            }

            Image {
                source: "qrc:/img_Lab05/icons/icons-right/mdi_car-brake-parking.svg"
                width: rightWarnings.width * 0.12
                height: width
                x: rightWarnings.width * 0.72
                y: rightWarnings.height * 0.54
                fillMode: Image.PreserveAspectFit
            }
        }

    }

    Rectangle {
        id: controlArea
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        height: Math.max(158, root.height * 0.23)
        color: "transparent"
        z: 20

        Rectangle {
            id: controlCard
            width: Math.min(controlArea.width * 0.93, 1120)
            height: controlArea.height * 0.92
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottom: parent.bottom
            anchors.bottomMargin: Math.max(8, controlArea.height * 0.06)
            radius: 18
            color: "#121C32"
            border.width: 1
            border.color: "#32486F"

            readonly property real blockGap: Math.max(10, width * 0.012)
            readonly property real cardPadding: Math.max(12, width * 0.018)

            Column {
                anchors.fill: parent
                anchors.margins: controlCard.cardPadding
                spacing: Math.max(10, height * 0.09)

                Row {
                    id: sliderRow
                    width: parent.width
                    spacing: controlCard.blockGap

                    Rectangle {
                        width: (sliderRow.width - sliderRow.spacing) / 2
                        height: 52
                        radius: 10
                        color: "#0D162B"
                        border.width: 1
                        border.color: "#243757"

                        Row {
                            anchors.fill: parent
                            anchors.margins: 10
                            spacing: 10

                            Text {
                                text: "Tacho"
                                color: "#E8F0FF"
                                width: 56
                                anchors.verticalCenter: parent.verticalCenter
                                font.pixelSize: 17
                                font.bold: true
                            }

                            QSlider {
                                id: tachoSlider
                                widthProgressBar: Math.max(180, Math.round(parent.width - 132))
                                heightProgressBar: 10
                                sizePoint: 20
                                colorBackground: "#13223F"
                                colorTimeLine: "#53B4FF"
                                colorPoint: "#F8C71F"
                                anchors.verticalCenter: parent.verticalCenter
                                onPositionChanged: {
                                    const v = root.mapPositionToValue(positionPoint, 0, 8, widthProgressBar)
                                    root.dashboardController.setTachoValue(v)
                                }
                            }

                            Text {
                                text: Number(root.dashboardController.tachoValue).toFixed(1)
                                color: "#8DE3FF"
                                width: 44
                                horizontalAlignment: Text.AlignRight
                                anchors.verticalCenter: parent.verticalCenter
                                font.pixelSize: 16
                                font.bold: true
                            }
                        }
                    }

                    Rectangle {
                        width: (sliderRow.width - sliderRow.spacing) / 2
                        height: 52
                        radius: 10
                        color: "#0D162B"
                        border.width: 1
                        border.color: "#243757"

                        Row {
                            anchors.fill: parent
                            anchors.margins: 10
                            spacing: 10

                            Text {
                                text: "Speed"
                                color: "#E8F0FF"
                                width: 56
                                anchors.verticalCenter: parent.verticalCenter
                                font.pixelSize: 17
                                font.bold: true
                            }

                            QSlider {
                                id: speedSlider
                                widthProgressBar: Math.max(180, Math.round(parent.width - 132))
                                heightProgressBar: 10
                                sizePoint: 20
                                colorBackground: "#13223F"
                                colorTimeLine: "#53B4FF"
                                colorPoint: "#F8C71F"
                                anchors.verticalCenter: parent.verticalCenter
                                onPositionChanged: {
                                    const v = root.mapPositionToValue(positionPoint, 0, 220, widthProgressBar)
                                    root.dashboardController.setSpeedValue(v)
                                }
                            }

                            Text {
                                text: Number(root.dashboardController.speedValue).toFixed(0)
                                color: "#8DE3FF"
                                width: 44
                                horizontalAlignment: Text.AlignRight
                                anchors.verticalCenter: parent.verticalCenter
                                font.pixelSize: 16
                                font.bold: true
                            }
                        }
                    }
                }

                Row {
                    id: buttonRow
                    width: parent.width
                    spacing: controlCard.blockGap

                    QButton {
                        width: (buttonRow.width - buttonRow.spacing * 4) / 5
                        height: 42
                        text: "Turn-Left"
                        checked: root.dashboardController.turnLeftOn
                        onClicked: root.dashboardController.toggleTurnLeft()
                    }

                    QButton {
                        width: (buttonRow.width - buttonRow.spacing * 4) / 5
                        height: 42
                        text: "Turn-Right"
                        checked: root.dashboardController.turnRightOn
                        onClicked: root.dashboardController.toggleTurnRight()
                    }

                    QButton {
                        width: (buttonRow.width - buttonRow.spacing * 4) / 5
                        height: 42
                        text: "Hi-Beam"
                        checked: root.dashboardController.highBeamOn
                        onClicked: root.dashboardController.toggleHighBeam()
                    }

                    QButton {
                        width: (buttonRow.width - buttonRow.spacing * 4) / 5
                        height: 42
                        text: "Engine Oil"
                        checked: root.dashboardController.engineOilOn
                        onClicked: root.dashboardController.toggleEngineOil()
                    }

                    QButton {
                        width: (buttonRow.width - buttonRow.spacing * 4) / 5
                        height: 42
                        text: "Battery"
                        checked: root.dashboardController.batteryOn
                        onClicked: root.dashboardController.toggleBattery()
                    }
                }
            }
        }
    }

    Connections {
        target: root.dashboardController
        function onSpeedValueChanged() {
            speedSlider.positionPoint = root.mapValueToPosition(root.dashboardController.speedValue, 0, 220, speedSlider.widthProgressBar)
        }
        function onTachoValueChanged() {
            tachoSlider.positionPoint = root.mapValueToPosition(root.dashboardController.tachoValue, 0, 8, tachoSlider.widthProgressBar)
        }
    }

    Component.onCompleted: {
        speedSlider.positionPoint = root.mapValueToPosition(root.dashboardController.speedValue, 0, 220, speedSlider.widthProgressBar)
        tachoSlider.positionPoint = root.mapValueToPosition(root.dashboardController.tachoValue, 0, 8, tachoSlider.widthProgressBar)
    }
}
