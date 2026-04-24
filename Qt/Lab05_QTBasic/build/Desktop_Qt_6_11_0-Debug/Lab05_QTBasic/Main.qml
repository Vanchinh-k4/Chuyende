import QtQuick
import QtQuick.Controls
import QtQuick.Window

Window {
    width: 1280
    height: 600
    visible: true

    Image {
        id: background
        anchors.fill: parent
        source: "qrc:/img/img_Lab05/Panel.png"
        fillMode: Image.Stretch
    }

    Row {
        anchors.fill: parent
        spacing: 0

        Item {
            id: leftItem
            width: parent.width * 0.35
            height: parent.height

            Image {
                id: tacometer
                width: parent.width
                height: parent.height
                anchors.bottom: parent.bottom
                anchors.left: parent.left
                anchors.bottomMargin: -parent.height * 0.08
                anchors.leftMargin: parent.width * 0.05
                source: "qrc:/img/img_Lab05/Tacometer.png"
                fillMode: Image.PreserveAspectFit
            }

            property real rpmValue: 0   // RPM hiện tại (0 - 8000)

            Item {
                id: tachNeedle
                width: 6
                height: leftItem.height * 0.28

                x: leftItem.width * 0.54
                y: leftItem.height * 0.27

                transform: Rotation {
                    origin.x: tachNeedle.width / 2
                    origin.y: tachNeedle.height
                    angle: -130 + (leftItem.rpmValue / 8000) * 260
                }

                Rectangle {
                    width: parent.width
                    height: parent.height
                    color: "red"
                    radius: 3
                }

                Rectangle {
                    width: 24
                    height: 24
                    radius: 12
                    color: "cyan"
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.bottom: parent.bottom
                    anchors.bottomMargin: -6
                }
            }
            Image {
                width: parent.width * 0.5
                height: parent.height * 0.5
                anchors.bottom: parent.bottom
                anchors.left: parent.left
                anchors.leftMargin: parent.width * 0.05
                source: "qrc:/img/img_Lab05/icons/left.svg"
                fillMode: Image.PreserveAspectFit
            }

            Item {
                width: parent.width * 0.5
                height: parent.height * 0.25      // ← chỉ hiện nửa dưới
                anchors.bottom: parent.bottom
                anchors.left: parent.left
                anchors.leftMargin: parent.width * 0.05
                clip: true

                Image {
                    width: parent.width
                    height: parent.height * 2     // ← giữ nguyên size gốc (gấp đôi container)
                    anchors.bottom: parent.bottom // ← căn dưới để hiện nửa dưới
                    source: "qrc:/img/img_Lab05/icons/Vector1.svg"
                    fillMode: Image.PreserveAspectFit
                }
            }

            Image {
                width: parent.width * 0.08
                height: parent.height * 0.08
                anchors.bottom: parent.bottom
                anchors.left: parent.left
                anchors.leftMargin: parent.width * 0.05
                anchors.bottomMargin: parent.width * 0.6
                source: "qrc:/img/img_Lab05/icons/feaul.svg"
                fillMode: Image.PreserveAspectFit
            }

            Repeater {
                model: ["qrc:/img/img_Lab05/icons/icons-left/mdi_car-tire-alert.svg", "qrc:/img/img_Lab05/icons/icons-left/mdi_oil.svg", "qrc:/img/img_Lab05/icons/icons-left/ph_engine-bold.svg", "qrc:/img/img_Lab05/icons/icons-left/mdi_car-battery.svg", "qrc:/img/img_Lab05/icons/icons-left/mdi_car-handbrake.svg", "qrc:/img/img_Lab05/icons/icons-left/icon-park-solid_right-two.svg"]
                Image {
                    source: modelData
                    width: leftItem.width * 0.05    // ← đổi thành %
                    height: leftItem.height * 0.05  // ← đổi thành %

                    property real startX: leftItem.width * 0.15
                    property real startY: leftItem.height * 0.3
                    property real stepX: leftItem.width * 0.1    // ← bước nhảy theo %
                    property real stepY: -leftItem.height * 0.05  // ← bước nhảy theo %

                    x: startX + index * stepX
                    y: startY + index * stepY
                }
            }
        }

        Item {
            width: parent.width * 0.3
            height: parent.height

            Image {
                width: parent.width
                height: parent.height * 0.6
                anchors.top: parent.top
                anchors.left: parent.left
                anchors.topMargin: parent.height * 0.3
                source: "qrc:/img/img_Lab05/icons/Road/road.png"
            }

            Row {
                width: parent.width
                height: parent.height * 0.08
                anchors.top: parent.top
                anchors.topMargin: parent.height * 0.2
                anchors.left: parent.left

                Item {
                    width: parent.width * 0.33
                    height: parent.height

                    Image {
                        width: parent.width
                        height: parent.height
                        source: "qrc:/img/img_Lab05/icons/Road/ss.svg"
                        fillMode: Image.PreserveAspectFit
                    }

                    Text {
                        text: "90"
                        color: "black"
                        font.pixelSize: 16
                        font.bold: true
                        font.family: "Arial"
                        anchors.top: parent.top
                        anchors.topMargin: parent.height * 0.5
                        anchors.left: parent.left
                        anchors.leftMargin: parent.width * 0.43
                    }
                }

                Row {
                    width: parent.width * 0.34
                    height: parent.height
                    Image {
                        width: parent.width * 0.5
                        height: parent.height
                        source: "qrc:/img/img_Lab05/icons/Road/mdi_turn-right-bold.svg"
                        fillMode: Image.PreserveAspectFit
                    }

                    Column {
                        width: parent.width * 0.5
                        height: parent.height

                        Text {
                            width: parent.width
                            height: parent.height * 0.5
                            text: "372 m"
                            color: "#fff"
                            font.pixelSize: 16
                            font.bold: true
                            font.family: "Arial"
                            // anchors.top: parent.top
                            // anchors.topMargin: parent.height * 0.5
                            anchors.left: parent.left
                            anchors.leftMargin: parent.width * 0.2
                        }

                        Text {
                            width: parent.width
                            height: parent.height * 0.5
                            text: "Enter St. Street and\ntake first right"
                            color: "cyan"
                            font.pixelSize: 8
                            font.bold: true
                            font.family: "Arial"
                            // anchors.bottom: parent.bottom
                            // anchors.bottomMargin: parent.height * 0.5
                            anchors.left: parent.left
                            anchors.leftMargin: parent.width * 0.2
                        }
                    }
                }

                Image {
                    width: parent.width * 0.33
                    height: parent.height
                    source: "qrc:/img/img_Lab05/icons/Road/mingcute_steering-wheel-fill.svg"
                    fillMode: Image.PreserveAspectFit
                }
            }

            Image {
                width: parent.width * 0.2
                height: parent.height * 0.05
                anchors.left: parent.left
                anchors.top: parent.top
                anchors.leftMargin: parent.width * 0.35
                anchors.topMargin: parent.height * 0.45
                source: "qrc:/img/img_Lab05/icons/Road/car.png"
                fillMode: Image.PreserveAspectFit
            }

            Image {
                width: parent.width * 0.4
                height: parent.height * 0.12
                anchors.right: parent.right
                anchors.bottom: parent.bottom
                anchors.rightMargin: parent.width * 0.22
                anchors.bottomMargin: parent.height * 0.23
                source: "qrc:/img/img_Lab05/icons/Road/car.png"
                fillMode: Image.PreserveAspectFit
            }

            Row {
                width: parent.width
                height: parent.height * 0.03
                anchors.bottom: parent.bottom
                anchors.bottomMargin: parent.height * 0.15
                anchors.left: parent.left

                Item {
                    width: parent.width * 0.5
                    height: parent.height

                    Image {
                        width: parent.width * 0.5
                        height: parent.height
                        source: "qrc:/img/img_Lab05/icons/Road/mdi_map-marker-outline.svg"
                        fillMode: Image.PreserveAspectFit
                    }

                    Text {
                        text: "26 KM"
                        color: "#fff"
                        font.pixelSize: 12
                        font.bold: true
                        font.family: "Arial"
                        width: parent.width * 0.5
                        height: parent.height
                        anchors.leftMargin: parent.width * 0.3
                        anchors.left: parent.left
                        anchors.bottom: parent.bottom
                    }
                }

                Item {
                    width: parent.width * 0.5
                    height: parent.height

                    Image {
                        width: parent.width * 0.5
                        height: parent.height
                        source: "qrc:/img/img_Lab05/icons/Road/mdi_map-marker-outline.svg"
                        fillMode: Image.PreserveAspectFit
                    }

                    Text {
                        text: "22 Min"
                        color: "#fff"
                        font.pixelSize: 12
                        font.bold: true
                        font.family: "Arial"
                        width: parent.width * 0.5
                        height: parent.height
                        anchors.leftMargin: parent.width * 0.3
                        anchors.left: parent.left
                        anchors.bottom: parent.bottom
                    }
                }
            }
        }

        Item {
            id: rightItem
            width: parent.width * 0.35
            height: parent.height

            Image {
                id: speedometer
                width: parent.width
                height: parent.height
                anchors.bottom: parent.bottom
                anchors.right: parent.right
                anchors.bottomMargin: -parent.height * 0.08
                anchors.rightMargin: parent.width * 0.05
                source: "qrc:/img/img_Lab05/Speedometer.png"
                fillMode: Image.PreserveAspectFit
            }

            property real rpmValue: 0   // RPM hiện tại (0 - 8000)

            Item {
                id: tachNeedle2
                width: 6
                height: rightItem.height * 0.28

                x: rightItem.width * 0.45
                y: rightItem.height * 0.27

                transform: Rotation {
                    origin.x: tachNeedle2.width / 2
                    origin.y: tachNeedle2.height
                    angle: -130 + (rightItem.rpmValue / 8000) * 260
                }

                Rectangle {
                    width: parent.width
                    height: parent.height
                    color: "red"
                    radius: 3
                }

                Rectangle {
                    width: 24
                    height: 24
                    radius: 12
                    color: "cyan"
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.bottom: parent.bottom
                    anchors.bottomMargin: -6
                }
            }

            Image {
                width: parent.width * 0.5
                height: parent.height * 0.5
                anchors.bottom: parent.bottom
                anchors.right: parent.right
                anchors.rightMargin: parent.width * 0.05
                source: "qrc:/img/img_Lab05/icons/right.svg"
                fillMode: Image.PreserveAspectFit
            }

            Item {
                width: parent.width * 0.5
                height: parent.height * 0.25      // ← chỉ hiện nửa dưới
                anchors.bottom: parent.bottom
                anchors.right: parent.right
                anchors.rightMargin: parent.width * 0.05
                clip: true

                Image {
                    width: parent.width
                    height: parent.height * 2     // ← giữ nguyên size gốc (gấp đôi container)
                    anchors.bottom: parent.bottom // ← căn dưới để hiện nửa dưới
                    source: "qrc:/img/img_Lab05/icons/Vector2.svg"
                    fillMode: Image.PreserveAspectFit
                }
            }

            Image {
                width: parent.width * 0.08
                height: parent.height * 0.08
                anchors.bottom: parent.bottom
                anchors.right: parent.right
                anchors.rightMargin: parent.width * 0.05
                anchors.bottomMargin: parent.width * 0.6
                source: "qrc:/img/img_Lab05/icons/desal.svg"
                fillMode: Image.PreserveAspectFit
            }

            Repeater {
                model: ["qrc:/img/img_Lab05/icons/icons-right/mdi_car-light-fog.svg", "qrc:/img/img_Lab05/icons/icons-right/mdi_car-light-high.svg", "qrc:/img/img_Lab05/icons/icons-right/mdi_car-light-dimmed.svg", "qrc:/img/img_Lab05/icons/icons-right/mdi_car-brake-parking.svg", "qrc:/img/img_Lab05/icons/icons-right/mdi_seatbelt.svg", "qrc:/img/img_Lab05/icons/icons-right/icon-park-solid_right-two.svg"]
                Image {
                    source: modelData
                    width: rightItem.width * 0.05    // ← đổi thành %
                    height: rightItem.height * 0.05  // ← đổi thành %

                    property real startX: rightItem.width * 0.85
                    property real startY: rightItem.height * 0.3
                    property real stepX: -rightItem.width * 0.1   // ← bước nhảy theo %
                    property real stepY: -rightItem.height * 0.05  // ← bước nhảy theo %

                    x: startX + index * stepX
                    y: startY + index * stepY
                }
            }
        }
    }

    Item {
        width: parent.width * 0.5
        height: parent.height * 0.15
        anchors.top: parent.top
        anchors.horizontalCenter: parent.horizontalCenter

        Image {
            id: top_bar
            width: parent.width
            height: parent.height
            source: "qrc:/img/img_Lab05/Top_Bar.png"
            fillMode: Image.PreserveAspectFit
        }

        Image {
            id: cloud
            width: parent.width * 0.2
            height: parent.height * 0.2
            anchors.verticalCenter: parent.verticalCenter
            anchors.leftMargin: parent.width * 0.1
            anchors.left: parent.left
            source: "qrc:/img/img_Lab05/icons/cloud.svg"
            fillMode: Image.PreserveAspectFit
        }

        Text {
            text: "12 C"
            color: "#fff"
            font.pixelSize: 16
            font.bold: true
            font.family: "Arial"
            width: parent.width * 0.2
            height: parent.height * 0.2
            anchors.verticalCenter: parent.verticalCenter
            anchors.leftMargin: parent.width * 0.25
            anchors.left: parent.left
        }

        Text {
            text: "12:14 AM"
            color: "#fff"
            font.pixelSize: 16
            font.bold: true
            font.family: "Arial"
            width: parent.width * 0.2
            height: parent.height * 0.2
            anchors.verticalCenter: parent.verticalCenter
            anchors.rightMargin: parent.width * 0.1
            anchors.right: parent.right
        }
    }

    Image {
        id: bottom
        width: parent.width
        height: parent.height * 0.12
        anchors.bottom: parent.bottom
        anchors.horizontalCenter: parent.horizontalCenter
        source: "qrc:/img/img_Lab05/icons/bottom.png"
        fillMode: Image.PreserveAspectFit
    }
}
