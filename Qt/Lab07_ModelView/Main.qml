import QtQuick
import QtQuick.Window
import QtQuick.Controls
import "Common"

Window {
    id: rootWindow
    width: 1280
    height: 800
    visible: true
    title: "Device Management System"

    property bool isDarkMode: false

    Rectangle {
        id: mainBackground
        anchors.fill: parent
        source: isDarkMode ? "qrc:/Img/darkBg.png" : "qrc:/Img/lightBg.png"
        
        Image {
            id: topNavigation
            height: 82
            width: parent.width
            anchors.top: parent.top
            source: isDarkMode ? "qrc:/Img/top_dark.png" : "qrc:/Img/top_light.png"

            Image {
                width: 58
                height: 58
                anchors.centerIn: parent
                source: isDarkMode ? "qrc:/Img/iconBltWhite.png" : "qrc:/Img/iconBltBlack.png"
            }
        }

        Column {
            id: contentArea
            anchors {
                top: topNavigation.bottom
                topMargin: 25
                horizontalCenter: parent.horizontalCenter
            }
            spacing: 20

            Row {
                id: inputSection
                spacing: 12
                
                QTextBox { 
                    id: txtMac
                    widthBox: 340
                    heightBox: 48
                    placeholder: "Device MAC Address..." 
                }
                
                QTextBox { 
                    id: txtName
                    widthBox: 340
                    heightBox: 48
                    placeholder: "Device Name..." 
                }

                Rectangle {
                    width: 90
                    height: 48
                    color: "orange"
                    radius: 6
                    
                    Text {
                        anchors.centerIn: parent
                        text: "REGISTER"
                        font.bold: true
                        color: "white"
                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: {
                            if (txtMac.text !== "" && txtName.text !== "") {
                                deviceModel.insertDevice(txtMac.text, txtName.text)
                                txtMac.text = ""
                                txtName.text = ""
                            }
                        }
                    }
                }
            }

            Rectangle {
                width: 1100
                height: 450
                color: "#1A000000"
                radius: 10
                border.color: "#33AAAAAA"

                ListView {
                    id: deviceListView
                    anchors.fill: parent
                    anchors.margins: 15
                    model: deviceModel
                    spacing: 10
                    clip: true
                    
                    delegate: QDelegateBox {
                        width: deviceListView.width
                        textMacID: model.mac
                        textNameDevice: model.name
                    }
                }
            }
        }
        
        QToggleButton {
            anchors {
                bottom: parent.bottom
                right: parent.right
                margins: 20
            }
            statusBtn: isDarkMode
            onClicked: isDarkMode = statusBtn
        }
    }
}
