import QtQuick
import QtQuick.Effects
import QtQuick.Controls
import Qt5Compat.GraphicalEffects
import QtLocation
import QtPositioning


Item {
    property alias clockText: clockText

    Rectangle {
        id: backgroundImage
        x: 0
        y: 0
        width: 704
        height: 448
        color: "#24262C"
        radius: 32

        Rectangle {
            x: 32
            y: 16
            width: 16
            height: 16
            color: "#00ffffff"

            Rectangle {
                id: maskRect
                anchors.fill: parent
                radius: width / 2
                visible: false
            }

            OpacityMask {
                anchors.fill: parent

                source: Image {
                    anchors.fill: parent
                    source: "qrc:/assets/icons/user.png"

                    fillMode: Image.PreserveAspectCrop
                }

                maskSource: maskRect
            }
        }

        Rectangle {
            x: 64
            y: 16
            width: 256
            height: 32
            radius: height / 2
            color: "transparent"
            border.width: 0
            border.color: "transparent"

            Rectangle {
                anchors.fill: parent
                anchors.margins: 2
                radius: height / 2
                color: "#111111"
                opacity: 0.85
            }

            Image {
                id: loupe
                x: 8
                y: 8
                width: 16
                source: "qrc:/assets/icons/loupe.png"
                fillMode: Image.PreserveAspectFit
            }

            TextField {
                anchors.fill: parent
                anchors.leftMargin: 32
                anchors.rightMargin: 16
                placeholderText: "我爱你"
                color: "white"
                font.pixelSize: 16
                placeholderTextColor: "#ffffff"
                background: null
            }
        }

        Image {
            id: wifi
            x: 512
            y: 16
            width: 16
            height: 16
            source: "qrc:/assets/icons/wifi.png"
            fillMode: Image.PreserveAspectFit
        }

        Text {
            id: temperature
            x: 576
            y: 16
            color: "#ffffff"
            text: "67°C"
            font.pixelSize: 16
        }

        Text {
            id: clockText
            x: 632
            y: 16
            color: "#ffffff"
            text: "--:--"
            font.pixelSize: 16
        }

        Timer {
            interval: 1000
            running: true
            repeat: true

            onTriggered: {
                clockText.text = Qt.formatTime(new Date(), "hh:mm")
            }
        }

        Rectangle {
            id: rectangle
            x: 32
            y: 64
            width: 192
            height: 256
            color: "#24272C"
            radius: 16
            border.color: "transparent"
            border.width: 1

            Plugin {
                id: mapPlugin
                name: "osm"
            }

            Map {
                anchors.fill: parent

                plugin: mapPlugin

                center: QtPositioning.coordinate(16.0471,108.2068)

                zoomLevel: 10
            }
        }

        Rectangle {
            id: rectangle1
            x: 256
            y: 64
            width: 192
            height: 256
            color: "#24272C"
            radius: 16
            border.color: "transparent"
            border.width: 1
        }

        Rectangle {
            id: rectangle2
            x: 480
            y: 64
            width: 192
            height: 128
            color: "#24272C"
            radius: 16
            border.color: "transparent"
            border.width: 1
        }

        Rectangle {
            id: rectangle3
            x: 480
            y: 196
            width: 192
            height: 128
            color: "#24272C"
            radius: 16
            border.width: 1
            border.color: "transparent"
        }

        Rectangle {
            id: rectangle4
            x: 32
            y: 416
            width: 640
            height: 32
            color: "#3A3E45"
            radius: 16
            border.width: 1
            bottomRightRadius: 0
            bottomLeftRadius: 0
            border.color: "transparent"
        }

        Rectangle {
            id: rectangle5
            x: 288
            y: 400
            width: 128
            height: 16
            color: "#3A3E45"
            radius: 16
            border.width: 1
            bottomRightRadius: 0
            bottomLeftRadius: 0
            border.color: "transparent"
        }

        MultiEffect {
            anchors.fill: rectangle
            source: rectangle
            shadowEnabled: true
            shadowColor: "#ffffff"
            shadowOpacity: 0.1
            shadowBlur: 1
            shadowHorizontalOffset: -16
            shadowVerticalOffset: -16
        }

        MultiEffect {
            anchors.fill: rectangle
            source: rectangle
            shadowEnabled: true
            shadowColor: "#000000"
            shadowOpacity: 0.4
            shadowBlur: 1
            shadowHorizontalOffset: 16
            shadowVerticalOffset: 16
        }

        MultiEffect {
            anchors.fill: rectangle1
            source: rectangle1
            shadowEnabled: true
            shadowColor: "#ffffff"
            shadowOpacity: 0.1
            shadowBlur: 1
            shadowHorizontalOffset: -16
            shadowVerticalOffset: -16
        }

        MultiEffect {
            anchors.fill: rectangle1
            source: rectangle1
            shadowEnabled: true
            shadowColor: "#000000"
            shadowOpacity: 0.4
            shadowBlur: 1
            shadowHorizontalOffset: 16
            shadowVerticalOffset: 16
        }

        MultiEffect {
            anchors.fill: rectangle2
            source: rectangle2
            shadowEnabled: true
            shadowColor: "#ffffff"
            shadowOpacity: 0.1
            shadowBlur: 1
            shadowHorizontalOffset: -16
            shadowVerticalOffset: -16
        }

        MultiEffect {
            anchors.fill: rectangle2
            source: rectangle2
            shadowEnabled: true
            shadowColor: "#000000"
            shadowOpacity: 0.4
            shadowBlur: 1
            shadowHorizontalOffset: 16
            shadowVerticalOffset: 16
        }

        MultiEffect {
            anchors.fill: rectangle3
            source: rectangle3
            shadowEnabled: true
            shadowColor: "#ffffff"
            shadowOpacity: 0.1
            shadowBlur: 1
            shadowHorizontalOffset: -16
            shadowVerticalOffset: -16
        }

        MultiEffect {
            anchors.fill: rectangle3
            source: rectangle3
            shadowEnabled: true
            shadowColor: "#000000"
            shadowOpacity: 0.4
            shadowBlur: 1
            shadowHorizontalOffset: 16
            shadowVerticalOffset: 16
        }
    }
}
