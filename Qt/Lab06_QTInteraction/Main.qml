import QtQuick
import QtQuick.Controls 2.15
import "common"

Window {
    id: root
    width: 1100
    height: 570
    visible: true
    title: qsTr("Dashboard Interaction")
    property real uiScale: width / 1100

    Image {
        id: panelImg
        source: "img_Lab06/Panel.png"
        anchors.centerIn: parent
        width: parent.width * 0.75
        fillMode: Image.PreserveAspectFit
    }

    Item {
        anchors.fill: panelImg
        z: 1

        Image {
            id: leftsignalIcon
            x: 160 * uiScale; y: 30
            source: blinkLeft ? "img_Lab06/icons/icons-left-checked/icon-park-solid_right-two.svg" : "img_Lab06/icons/icons-left/icon-park-solid_right-two.svg"
            property bool blinkLeft: false
            Timer {
                interval: 400; repeat: true; running: backend.turnLeft
                onTriggered: leftsignalIcon.blinkLeft = !leftsignalIcon.blinkLeft
                onRunningChanged: if(!running) leftsignalIcon.blinkLeft = false
            }
        }

        Image {
            id: rightsignalIcon
            anchors.right: parent.right; anchors.rightMargin: 160 * uiScale; y: 30
            source: blinkRight ? "img_Lab06/icons/icons-right-checked/icon-park-solid_right-two.svg" : "img_Lab06/icons/icons-right/icon-park-solid_right-two.svg"
            property bool blinkRight: false
            Timer {
                interval: 400; repeat: true; running: backend.turnRight
                onTriggered: rightsignalIcon.blinkRight = !rightsignalIcon.blinkRight
                onRunningChanged: if(!running) rightsignalIcon.blinkRight = false
            }
        }

        Image {
            id: rpmImg
            source: "img_Lab06/Tacometer.png"
            width: parent.width * 0.35
            anchors.verticalCenter: parent.verticalCenter
            anchors.left: parent.left; anchors.leftMargin: parent.width * 0.05
            fillMode: Image.PreserveAspectFit
            
            Rectangle {
                width: 4; height: parent.height * 0.4
                color: "red"; anchors.horizontalCenter: parent.horizontalCenter
                anchors.bottom: parent.verticalCenter
                transformOrigin: Item.Bottom
                rotation: backend.angle
                Behavior on rotation { NumberAnimation { duration: 150 } }
            }
        }

        Image {
            id: speedImg
            source: "img_Lab06/Speedometer.png"
            width: parent.width * 0.35
            anchors.verticalCenter: parent.verticalCenter
            anchors.right: parent.right; anchors.rightMargin: parent.width * 0.05
            fillMode: Image.PreserveAspectFit

            Rectangle {
                width: 4; height: parent.height * 0.4
                color: "red"; anchors.horizontalCenter: parent.horizontalCenter
                anchors.bottom: parent.verticalCenter
                transformOrigin: Item.Bottom
                rotation: backend.speedAngle
                Behavior on rotation { NumberAnimation { duration: 150 } }
            }
        }
        
        Image {
            source: backend.hiBeam ? "img_Lab06/icons/icons-right-checked/mdi_car-light-high.svg" : "img_Lab06/icons/icons-right/mdi_car-light-high.svg"
            width: 25 * uiScale; height: width; x: 800 * uiScale; y: 100
        }
    }

    Column {
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom; anchors.bottomMargin: 10; spacing: 15

        Row {
            spacing: 40
            QSlider { onPositionChanged: backend.tachoValue = positionPoint }
            QSlider { onPositionChanged: backend.speedValue = positionPoint }
        }

        Row {
            spacing: 10
            Button { text: "Left"; onClicked: backend.turnLeft = !backend.turnLeft }
            Button { text: "Right"; onClicked: backend.turnRight = !backend.turnRight }
            Button { text: "Hi-Beam"; onClicked: backend.hiBeam = !backend.hiBeam }
            Button { text: "Oil"; onClicked: backend.engineOil = !backend.engineOil }
            Button { text: "Battery"; onClicked: backend.battery = !backend.battery }
        }
    }
}
