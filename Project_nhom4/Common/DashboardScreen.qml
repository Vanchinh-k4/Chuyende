import QtQuick 2.15

Item {
    id: dashboardScreen

    property real currentSpeed: 0
    property real currentRpm: 0

    // Indicators positioned in an arc
    IndicatorItem {
        label: "Left"
        iconPath: "qrc:/Img/Indicators/xinhan/A16L_Left_turn_signal.svg"
        active: false
        iconSize: 50
        width: 80
        height: 80
        x: parent.width * 0.18
        y: 120
    }

    IndicatorItem {
        label: "High"
        iconPath: "qrc:/Img/Indicators/CosPha/A01_High_Beam_Indicator.svg"
        active: false
        iconSize: 50
        width: 80
        height: 80
        x: parent.width * 0.32
        y: 40
    }

    IndicatorItem {
        label: "ABS"
        iconPath: "qrc:/Img/Indicators/ABS/Antilock_Braking_System_black.svg"
        active: false
        iconSize: 50
        width: 80
        height: 80
        x: parent.width * 0.5 - 40
        y: 15
    }

    IndicatorItem {
        label: "Low"
        iconPath: "qrc:/Img/Indicators/CosPha/A02_Low_Beam_Indicator.svg"
        active: false
        iconSize: 50
        width: 80
        height: 80
        x: parent.width * 0.68 - 80
        y: 40
    }

    IndicatorItem {
        label: "Right"
        iconPath: "qrc:/Img/Indicators/xinhan/A16R_Right_turn_signal.svg"
        active: false
        iconSize: 50
        width: 80
        height: 80
        x: parent.width * 0.82 - 80
        y: 120
    }

    // Main Dashboard Layout
    Item {
        width: parent.width
        height: 500
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 40
        
        Speedometer {
            id: speed
            width: 310
            height: 310
            anchors.left: parent.left
            anchors.leftMargin: 80
            anchors.verticalCenter: parent.verticalCenter
            value: dashboardScreen.currentSpeed
        }
        
        Item {
            id: centerView
            width: 480
            height: 550
            anchors.centerIn: parent
            anchors.verticalCenterOffset: -20
            
            Image {
                source: "qrc:/Img/road3.svg"
                anchors.fill: parent
                fillMode: Image.PreserveAspectFit
            }

            Image {
                source: "qrc:/Img/car.png"
                width: 160
                height: 160
                fillMode: Image.PreserveAspectFit
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.bottom: parent.bottom
                anchors.bottomMargin: 30
            }
        }

        Tachometer {
            id: tach
            width: 310
            height: 310
            anchors.right: parent.right
            anchors.rightMargin: 80
            anchors.verticalCenter: parent.verticalCenter
            value: dashboardScreen.currentRpm
        }
    }
}
