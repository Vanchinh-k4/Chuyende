import QtQuick 2.15
import QtQuick.Window 2.15
import "Common"

Window {
    width: 1280
    height: 800
    visible: true
    title: qsTr("Bluetooth Devices")

    // Bind this property to toggle switch
    property bool isLightMode: toggleBtn.statusBtn

    // 1. Background
    Image {
        id: bgImg
        anchors.fill: parent
        source: isLightMode ? "Img/lightBg.png" : "Img/darkBg.png"
    }

    // 2. Top Bar
    Image {
        id: topBar
        source: isLightMode ? "Img/top_light.png" : "Img/top_dark.png"
        width: parent.width
        height: 80 // Thay đổi kích thước chiều cao Top Bar
        fillMode: Image.Stretch // Để kéo giãn 2 bên cho chạm mép
        anchors.top: parent.top
        anchors.horizontalCenter: parent.horizontalCenter

        // Bluetooth Icon over top bar
        Image {
            id: btIcon
            source: isLightMode ? "Img/iconBltBlack.png" : "Img/iconBltWhite.png"
            anchors.centerIn: parent
            width: 60
            height: 60
            fillMode: Image.PreserveAspectFit
        }
    }

    Column {
        id: controlsCol
        anchors.top: topBar.bottom
        anchors.topMargin: 30
        anchors.horizontalCenter: parent.horizontalCenter
        spacing: 30

        // Light/Dark Theme Row
        Row {
            spacing: 15
            anchors.horizontalCenter: parent.horizontalCenter

            Text {
                text: "THEME: LIGHT"
                color: "orange"
                font.bold: true
                font.pixelSize: 14
                anchors.verticalCenter: parent.verticalCenter
            }

            QToggleButton {
                id: toggleBtn
                widthBtn: 64
                heightBtn: 34
                colorButton: "orange"
                statusBtn: false // false = Dark Mode
            }

            Text {
                text: "DARK"
                color: "orange"
                font.bold: true
                font.pixelSize: 14
                anchors.verticalCenter: parent.verticalCenter
            }
        }

        // Search/Add Input Row
        Row {
            spacing: 15
            anchors.horizontalCenter: parent.horizontalCenter

            Text {
                text: "MAC:"
                color: "orange"
                font.bold: true
                font.pixelSize: 16
                anchors.verticalCenter: parent.verticalCenter
            }

            QTextBox {
                id: macInput
                widthBox: 400
                heighthBox: 50
                colorBox: "orange"
                colorText: isLightMode ? "black" : "white"
            }

            Text {
                text: "Name:"
                color: "orange"
                font.bold: true
                font.pixelSize: 16
                anchors.verticalCenter: parent.verticalCenter
            }

            QTextBox {
                id: nameInput
                widthBox: 400
                heighthBox: 50
                colorBox: "orange"
                colorText: isLightMode ? "black" : "white"
            }

            // ADD Button requires custom configuration
            QButton {
                widthButton: 60
                heightButton: 50
                textButton: "ADD"
                colorOn: "orange"
                colorOff: "orange" // Always orange
                textColor: "white" // White text per requirement
                stateButton: true
                
                onClicked: {
                    console.log("Add clicked:", macInput.text, nameInput.text)
                    deviceModel.addDevice(macInput.text, nameInput.text)
                }
            }
        }
    }

    // 4. ListView Area
    Rectangle {
        width: 1180
        height: 550
        color: "transparent"
        border.color: isLightMode ? "gray" : "white" 
        border.width: 1
        anchors.top: controlsCol.bottom
        anchors.topMargin: 30
        anchors.horizontalCenter: parent.horizontalCenter
        clip: true

        ListView {
            id: listView
            anchors.fill: parent
            anchors.margins: 20
            model: deviceModel
        
            spacing: 10
            
            delegate: QDelegateBox {
                widthBox: listView.width
                widthBoxItem1: 80
                widthBoxItem2: 300
                widthBoxItem3: 300
                heightBox: 50
              
                colorBorderBox: isLightMode ? "gray" : "white"
                
               
                colorText: "orange"
                fontSize: 30
                
                // Lấy data từ deviceModel
                textIndex: (index + 1).toString()
                textMacID: model.macID
                textNameDevice: model.nameDevice
            }
        }
    }
}
