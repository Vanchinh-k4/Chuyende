import QtQuick 2.15
import QtQuick.Window 2.15

Window {
    id: root
    width: 1300
    height: 700
    visible: true
    color: "#ffffff"
    title: "Lab5_QTbasic"

    readonly property real panelBaseWidth: 4610
    readonly property real panelBaseHeight: 2026

    Item {
        id: board
        anchors.fill: parent

        Item {
            id: cluster
            readonly property real panelScale: Math.min(
                                                board.width * 0.96 / root.panelBaseWidth,
                                                board.height * 0.96 / root.panelBaseHeight)

            width: root.panelBaseWidth * panelScale
            height: root.panelBaseHeight * panelScale
            anchors.centerIn: parent

            Image {
                id: panel
                anchors.fill: parent
                source: "qrc:/img_Lab05/Panel.png"
                fillMode: Image.PreserveAspectFit
                smooth: true
                antialiasing: true
            }

            Image {
                id: topBar
                width: parent.width * 0.56
                height: parent.height * 0.19
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.top: parent.top
                anchors.topMargin: parent.height * 0.015
                source: "qrc:/img_Lab05/Top Bar.png"
                fillMode: Image.PreserveAspectFit
                smooth: true
                antialiasing: true
                z: 4
            }

            Image {
                id: weatherIcon
                width: topBar.width * 0.055
                height: width
                anchors.left: topBar.left
                anchors.leftMargin: topBar.width * 0.18
                anchors.verticalCenter: topBar.verticalCenter
                anchors.verticalCenterOffset: -topBar.height * 0.22
                source: "qrc:/img_Lab05/icons/cloud.svg"
                fillMode: Image.PreserveAspectFit
                smooth: true
                antialiasing: true
                z: 5
            }

            Text {
                id: temperatureText
                anchors.left: weatherIcon.right
                anchors.leftMargin: topBar.width * 0.08
                anchors.verticalCenter: weatherIcon.verticalCenter
                text: "12 °C"
                color: "#E8F3FF"
                font.pixelSize: 40 * cluster.panelScale
                font.bold: true
                z: 5
            }

            Text {
                id: timeText
                anchors.right: topBar.right
                anchors.rightMargin: topBar.width * 0.27
                anchors.verticalCenter: weatherIcon.verticalCenter
                text: "12:14 AM"
                color: "#E8F3FF"
                font.pixelSize: 40 * cluster.panelScale
                font.bold: true
                z: 5
            }

            Item {
                id: leftWarningStack
                width: parent.width * 0.10
                height: parent.height * 0.40
                anchors.left: parent.left
                anchors.leftMargin: parent.width * 0.018
                anchors.top: parent.top
                anchors.topMargin: parent.height * 0.14
                z: 6

                property var warningIcons: [
                    { src: "qrc:/img_Lab05/icons/icons-left-checked/icon-park-solid_right-two.svg", x: 2.3, y: -0.14 },
                    { src: "qrc:/img_Lab05/icons/icons-left-checked/mdi_car-tire-alert.svg", x: 1.42, y: 0.01 },
                    { src: "qrc:/img_Lab05/icons/icons-left-checked/ph_engine-bold.svg", x: 0.95, y: 0.15 },
                    { src: "qrc:/img_Lab05/icons/icons-left-checked/mdi_car-battery.svg", x: 0.62, y: 0.30 },
                    { src: "qrc:/img_Lab05/icons/icons-left-checked/mdi_oil.svg", x: 0.25, y: 0.40 }
                ]

                Repeater {
                    model: leftWarningStack.warningIcons
                    delegate: Image {
                        width: leftWarningStack.width * 0.3
                        height: width
                        x: leftWarningStack.width * modelData.x
                        y: leftWarningStack.height * modelData.y
                        source: modelData.src
                        fillMode: Image.PreserveAspectFit
                        smooth: true
                        antialiasing: true
                    }
                }
            }

            Item {
                id: rightWarningStack
                width: parent.width * 0.10
                height: parent.height * 0.40
                anchors.right: parent.right
                anchors.rightMargin: parent.width * 0.018
                anchors.top: parent.top
                anchors.topMargin: parent.height * 0.14
                z: 6

                property var warningIcons: [
                    { src: "qrc:/img_Lab05/icons/icons-right-checked/icon-park-solid_right-two.svg", x: -1.5, y: -0.14 },
                    { src: "qrc:/img_Lab05/icons/icons-right-checked/mdi_seatbelt.svg", x: -0.82, y: 0.01 },
                    { src: "qrc:/img_Lab05/icons/icons-right-checked/mdi_car-light-high.svg", x: -0.3, y: 0.15 },
                    { src: "qrc:/img_Lab05/icons/icons-right-checked/mdi_car-light-fog.svg", x: 0.12, y: 0.30 },
                    { src: "qrc:/img_Lab05/icons/icons-right-checked/mdi_car-brake-parking.svg", x: 0.50, y: 0.40 }
                ]

                Repeater {
                    model: rightWarningStack.warningIcons
                    delegate: Image {
                        width: rightWarningStack.width * 0.3
                        height: width
                        x: rightWarningStack.width * modelData.x
                        y: rightWarningStack.height * modelData.y
                        source: modelData.src
                        fillMode: Image.PreserveAspectFit
                        smooth: true
                        antialiasing: true
                    }
                }
            }

Item {
    id: leftCurveBar
    width: parent.width * 0.18
    height: parent.height * 0.46

    anchors.left: parent.left
    anchors.leftMargin: parent.width * 0.03   // xích vào trong
    anchors.bottom: parent.bottom
    anchors.bottomMargin: parent.height * 0.08
    z: 6

    Image {
        anchors.fill: parent
        anchors.margins: -12    // phóng to vector
        anchors.leftMargin: 12  // giữ cân đối khi kéo vào

        source: "qrc:/img_Lab05/icons/Vector 1.png"
        fillMode: Image.PreserveAspectFit
        smooth: true
        antialiasing: true
    }

   Image {
    width: parent.width * 0.18
    height: width

    anchors.top: parent.top
    anchors.topMargin: -height * 0.6

    anchors.left: parent.left
    anchors.leftMargin: 5   // chỉnh số này để đi trái/phải

    source: "qrc:/img_Lab05/icons/desal.svg"
    fillMode: Image.PreserveAspectFit
}
}

Item {
    id: rightCurveBar
    width: parent.width * 0.18
    height: parent.height * 0.46

    anchors.right: parent.right
    anchors.rightMargin: parent.width * 0.03
    anchors.bottom: parent.bottom
    anchors.bottomMargin: parent.height * 0.08
    z: 6

    Image {
        anchors.fill: parent
        anchors.margins: -12
        anchors.rightMargin: 12

        source: "qrc:/img_Lab05/icons/Vector 2.png"
        fillMode: Image.PreserveAspectFit
        smooth: true
        antialiasing: true
    }

  Image {
    width: parent.width * 0.18
    height: width

    anchors.top: parent.top
    anchors.topMargin: -height * 0.6

    anchors.right: parent.right
    anchors.rightMargin: 5   // chỉnh số này để dịch trái/phải

    source: "qrc:/img_Lab05/icons/feaul.svg"
    fillMode: Image.PreserveAspectFit
}
}

            Image {
                id: centerRoad
                width: parent.width * 0.30
                height: parent.height * 0.60
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.verticalCenter: parent.verticalCenter
                anchors.verticalCenterOffset: parent.height * 0.09
                source: "qrc:/img_Lab05/icons/Road/road2.png"
                fillMode: Image.PreserveAspectFit
                smooth: true
                antialiasing: true
            }

            Image {
                id: speedLimitIcon
                width: centerRoad.width * 0.14
                height: width
                anchors.left: centerRoad.left
                anchors.leftMargin: centerRoad.width * 0.12
                anchors.top: centerRoad.top
                anchors.topMargin: centerRoad.height * 0.06
                source: "qrc:/img_Lab05/icons/Road/ss.svg"
                fillMode: Image.PreserveAspectFit
                smooth: true
                antialiasing: true
                z: 3
            }

            Text {
                id: speedLimitValue
                anchors.horizontalCenter: speedLimitIcon.horizontalCenter
                anchors.verticalCenter: speedLimitIcon.verticalCenter
                anchors.verticalCenterOffset: speedLimitIcon.height * 0.18
                text: "69"
                color: "#0B1020"
                font.pixelSize: 28 * cluster.panelScale
                font.bold: true
                z: 4
            }
            

            Image {
                id: turnIcon
                width: centerRoad.width * 0.12
                height: width
                anchors.horizontalCenter: centerRoad.horizontalCenter
                anchors.horizontalCenterOffset: -centerRoad.width * 0.08
                anchors.top: centerRoad.top
                anchors.topMargin: centerRoad.height * 0.04
                source: "qrc:/img_Lab05/icons/Road/mdi_turn-right-bold.svg"
                fillMode: Image.PreserveAspectFit
                smooth: true
                antialiasing: true
                z: 3
            }

            Text {
                id: routeDistance
                anchors.left: turnIcon.right
                anchors.leftMargin: centerRoad.width * 0.015
                anchors.top: centerRoad.top
                anchors.topMargin: centerRoad.height * 0.045
                text: "372 m"
                color: "#E8F3FF"
                font.pixelSize: 66 * cluster.panelScale
                font.bold: true
                z: 3
            }

            Text {
                anchors.left: routeDistance.left
                anchors.top: routeDistance.bottom
                anchors.topMargin: centerRoad.height * 0.004
                text: "Re Phai"
                color: "#4FB7FF"
                font.pixelSize: 26 * cluster.panelScale
                z: 3
            }

            Image {
                id: steeringIcon
                width: centerRoad.width * 0.12
                height: width
                anchors.left: routeDistance.right
                anchors.leftMargin: centerRoad.width * 0.09
                anchors.top: centerRoad.top
                anchors.topMargin: centerRoad.height * 0.04
                source: "qrc:/img_Lab05/icons/Road/mingcute_steering-wheel-fill.svg"
                fillMode: Image.PreserveAspectFit
                smooth: true
                antialiasing: true
                z: 3
            }

            Image {
                id: roadCar
                width: centerRoad.width * 0.15
                height: width

                anchors.horizontalCenter: centerRoad.horizontalCenter
                anchors.bottom: centerRoad.bottom

                anchors.horizontalCenterOffset: 20   // sang phải
                anchors.bottomMargin: centerRoad.height * 0.25  // lên trên

                source: "qrc:/img_Lab05/icons/Road/car.png"
                fillMode: Image.PreserveAspectFit
                smooth: true
                antialiasing: true
                z: 2
            }

            Image {
                id: roadCar2
                width: centerRoad.width * 0.08
                height: width

                anchors.horizontalCenter: centerRoad.horizontalCenter
                anchors.bottom: centerRoad.bottom

                anchors.horizontalCenterOffset: -15  // sang phải
                anchors.bottomMargin: centerRoad.height * 0.65  // lên trên

                source: "qrc:/img_Lab05/icons/Road/car.png"
                fillMode: Image.PreserveAspectFit
                smooth: true
                antialiasing: true
                z: 2
            }

            Image {
                id: mapPinIcon
                width: centerRoad.width * 0.06
                height: width
                anchors.left: centerRoad.left
                anchors.leftMargin: centerRoad.width * 0.16
                anchors.bottom: centerRoad.bottom
                anchors.bottomMargin: centerRoad.height * 0.02
                source: "qrc:/img_Lab05/icons/Road/mdi_map-marker-outline.svg"
                fillMode: Image.PreserveAspectFit
                smooth: true
                antialiasing: true
                z: 3
            }

            Text {
                anchors.left: mapPinIcon.right
                anchors.leftMargin: centerRoad.width * 0.01
                anchors.verticalCenter: mapPinIcon.verticalCenter
                text: "26 KM"
                color: "#E8F3FF"
                font.pixelSize: 34 * cluster.panelScale
                z: 3
            }

            Image {
                id: clockIcon
                width: centerRoad.width * 0.06
                height: width
                anchors.right: centerRoad.right
                anchors.rightMargin: centerRoad.width * 0.22
                anchors.bottom: centerRoad.bottom
                anchors.bottomMargin: centerRoad.height * 0.02
                source: "qrc:/img_Lab05/icons/Road/mdi_clock-time-four-outline.svg"
                fillMode: Image.PreserveAspectFit
                smooth: true
                antialiasing: true
                z: 3
            }

            Text {
                anchors.left: clockIcon.right
                anchors.leftMargin: centerRoad.width * 0.01
                anchors.verticalCenter: clockIcon.verticalCenter
                text: "22 Min"
                color: "#E8F3FF"
                font.pixelSize: 34 * cluster.panelScale
                z: 3
            }


            Image {
                id: leftGauge
                width: parent.width * 0.32
                height: width
                anchors.left: parent.left
                anchors.leftMargin: parent.width * 0.055
                anchors.bottom: parent.bottom
                anchors.bottomMargin: parent.height * 0.07
                source: "qrc:/img_Lab05/Speedometer.png"
                fillMode: Image.PreserveAspectFit
                smooth: true
                antialiasing: true
            }

            Image {
                id: rightGauge
                width: parent.width * 0.32
                height: width
                anchors.right: parent.right
                anchors.rightMargin: parent.width * 0.055
                anchors.bottom: parent.bottom
                anchors.bottomMargin: parent.height * 0.07
                source: "qrc:/img_Lab05/Tacometer.png"
                fillMode: Image.PreserveAspectFit
                smooth: true
                antialiasing: true
            }
        }
    }
}
