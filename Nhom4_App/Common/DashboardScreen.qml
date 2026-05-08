import QtQuick 2.15
import QtQuick.Layouts 2.15
import "Common"

Item {
    id: dashboardScreen

    property real currentSpeed: 0
    property real currentRpm: 0

    Column {
        anchors.fill: parent
        anchors.margins: 24
        spacing: 20

        Row {
            anchors.horizontalCenter: parent.horizontalCenter
            spacing: 100

            Speedometer {
                id: speed
                width: 380
                height: 380
                value: dashboardScreen.currentSpeed
            }

            Tachometer {
                id: tach
                width: 380
                height: 380
                value: dashboardScreen.currentRpm
            }
        }

        Rectangle {
            id: indicatorZone
            width: parent.width
            height: 140
            radius: 14
            color: "#0b1326"
            border.width: 1
            border.color: "#1e2d4f"

            GridLayout {
                anchors.fill: parent
                anchors.margins: 16
                columns: 8
                rowSpacing: 12
                columnSpacing: 12

                IndicatorItem {
                    label: "Left"
                    iconPath: "file:///home/lannguyen/CuoiKyNhom4/Nhom4_App/Img/Indicators/xinhan/A16L_Left_turn_signal.svg"
                    active: false
                    iconSize: 60
                }

                IndicatorItem {
                    label: "Right"
                    iconPath: "file:///home/lannguyen/CuoiKyNhom4/Nhom4_App/Img/Indicators/xinhan/A16R_Right_turn_signal.svg"
                    active: false
                    iconSize: 60
                }

                IndicatorItem {
                    label: "High"
                    iconPath: "file:///home/lannguyen/CuoiKyNhom4/Nhom4_App/Img/Indicators/CosPha/A01_High_Beam_Indicator.svg"
                    active: false
                    iconSize: 60
                }

                IndicatorItem {
                    label: "Low"
                    iconPath: "file:///home/lannguyen/CuoiKyNhom4/Nhom4_App/Img/Indicators/CosPha/A02_Low_Beam_Indicator.svg"
                    active: false
                    iconSize: 60
                }

                IndicatorItem {
                    label: "ABS"
                    iconPath: "file:///home/lannguyen/CuoiKyNhom4/Nhom4_App/Img/Indicators/ABS/Antilock_Braking_System_black.svg"
                    active: false
                    iconSize: 60
                }

                Item {
                    Layout.fillWidth: true
                    Layout.columnSpan: 3
                }
            }
        }
    }
}
