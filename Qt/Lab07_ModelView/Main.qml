Window {
    width: 1280
    height: 800
    visible: true
    
    // Quản lý trạng thái Theme
    property bool isDark: !themeToggle.statusBtn 

    Image {
        id: background
        anchors.fill: parent
        source: isDark ? "qrc:/Img/darkBg.png" : "qrc:/Img/lightBg.png" //
    }

    // Phần nhập liệu
    Row {
        spacing: 20
        anchors.top: parent.top
        anchors.topMargin: 150
        
        QTextBox { id: txtMac; widthBox: 400; heightBox: 50 }
        QTextBox { id: txtName; widthBox: 400; heightBox: 50 }
        
        Button { 
            text: "ADD"
            onClicked: {
                myModel.addDevice(txtMac.text, txtName.text) // Gọi xuống C++
            }
        }
    }

    // Hiển thị danh sách
    ListView {
        width: 1180
        height: 550
        model: myModel
        delegate: QDelegateBox {
            textIndex: index + 1
            textMacID: model.mac
            textNameDevice: model.name
        }
    }
}