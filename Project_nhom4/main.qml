import QtQuick 2.15
import QtQuick.Window 2.15
import "Common"

Window {
    id: root

    width: 1600
    height: 9
    minimumWidth: 1400
    minimumHeight: 850
    maximumWidth: 1400
    maximumHeight: 850
    visible: true
    title: qsTr("Nhom4 Dashboard - 2 Screens")
    color: "#020617"

    property real currentSpeed: 45
    property real currentRpm: 1.3
    property int currentScreen: 0  // 0 = Dashboard, 1 = TextInput

    Rectangle {
        anchors.fill: parent
        gradient: Gradient {
            orientation: Gradient.Vertical
            GradientStop { position: 0.0; color: "#0f172a" }
            GradientStop { position: 1.0; color: "#020617" }
        }
    }

    Column {
        anchors.fill: parent
        anchors.margins: 12
        spacing: 12

        Row {
            height: 60
            anchors.horizontalCenter: parent.horizontalCenter
            spacing: 20

            Rectangle {
                width: 180
                height: 60
                radius: 12
                color: root.currentScreen === 0 ? "#0ea5e9" : "#334155"
                border.width: 2
                border.color: root.currentScreen === 0 ? "#06b6d4" : "#4b5563"

                Text {
                    anchors.centerIn: parent
                    text: "Dashboard"
                    color: "#f1f5f9"
                    font.pixelSize: 16
                    font.bold: true
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: root.currentScreen = 0
                }
            }

            Rectangle {
                width: 180
                height: 60
                radius: 12
                color: root.currentScreen === 1 ? "#0ea5e9" : "#334155"
                border.width: 2
                border.color: root.currentScreen === 1 ? "#06b6d4" : "#4b5563"

                Text {
                    anchors.centerIn: parent
                    text: "Text Input"
                    color: "#f1f5f9"
                    font.pixelSize: 16
                    font.bold: true
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: root.currentScreen = 1
                }
            }
        }

        Rectangle {
            width: parent.width
            height: 1
            color: "#1e3a8a"
        }

        Item {
            width: parent.width
            height: parent.height - 72

            DashboardScreen {
                id: dashboardScreen
                anchors.fill: parent
                visible: root.currentScreen === 0
                currentSpeed: root.currentSpeed
                currentRpm: root.currentRpm
            }

            TextInputScreen {
                id: textInputScreen
                anchors.fill: parent
                visible: root.currentScreen === 1
            }
        }
    }
}
