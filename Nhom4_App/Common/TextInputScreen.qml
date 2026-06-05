import QtQuick 2.15
import QtQuick.Layouts 2.15
import "Common"

Item {
    id: textInputScreen

    Column {
        anchors.fill: parent
        anchors.margins: 32
        spacing: 24

        Rectangle {
            width: parent.width
            height: 70
            radius: 12
            color: "#0b1326"
            border.width: 2
            border.color: "#1e3a8a"

            Text {
                anchors.centerIn: parent
                text: "Text Input Management"
                color: "#60a5fa"
                font.pixelSize: 24
                font.bold: true
            }
        }

        Rectangle {
            width: parent.width
            height: 90
            radius: 12
            color: "#0f172a"
            border.width: 1
            border.color: "#334155"

            TextEdit {
                id: textDisplay
                anchors.fill: parent
                anchors.margins: 16
                readOnly: true
                color: "#e2e8f0"
                font.pixelSize: 18
                wrapMode: TextEdit.Wrap
                verticalAlignment: TextEdit.AlignVCenter

                Text {
                    visible: !textDisplay.text
                    text: "Dữ liệu nhập vào sẽ hiển thị ở đây"
                    color: "#64748b"
                    font.pixelSize: 16
                }
            }
        }

        VirtualKeyboard {
            id: keyboard
            width: parent.width
            onInputTextChanged: textDisplay.text = inputText
        }

        Rectangle {
            width: parent.width
            height: 60
            radius: 12
            color: "#065f46"
            border.width: 1
            border.color: "#10b981"

            Text {
                anchors.centerIn: parent
                text: "Data Entered: " + textDisplay.text
                color: "#ecfdf5"
                font.pixelSize: 16
                font.bold: true
                elide: Text.ElideRight
            }
        }
    }
}
