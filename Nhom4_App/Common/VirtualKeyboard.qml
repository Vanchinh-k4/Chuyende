import QtQuick 2.15
import QtQuick.Layouts 2.15

Rectangle {
    id: keyboardRect
    color: "#1f2937"
    radius: 12
    border.width: 1
    border.color: "#4b5563"

    property alias inputText: inputField.text
    height: 320

    Column {
        anchors.fill: parent
        anchors.margins: 16
        spacing: 12

        TextEdit {
            id: inputField
            width: parent.width
            height: 50
            color: "#f1f5f9"
            font.pixelSize: 16
            padding: 12
            wrapMode: TextEdit.Wrap
            
            background: Rectangle {
                color: "#0f172a"
                border.width: 1
                border.color: "#334155"
                radius: 8
            }
        }

        GridLayout {
            width: parent.width
            columns: 10
            rowSpacing: 6
            columnSpacing: 6

            Repeater {
                model: ["1", "2", "3", "4", "5", "6", "7", "8", "9", "0"]
                delegate: KeyButton {
                    text: modelData
                    onClicked: inputField.text += modelData
                }
            }

            Repeater {
                model: ["Q", "W", "E", "R", "T", "Y", "U", "I", "O", "P"]
                delegate: KeyButton {
                    text: modelData
                    onClicked: inputField.text += modelData
                }
            }

            KeyButton {
                text: " Space"
                Layout.columnSpan: 5
                Layout.fillWidth: true
                onClicked: inputField.text += " "
            }

            KeyButton {
                text: " ← "
                Layout.columnSpan: 3
                Layout.fillWidth: true
                onClicked: inputField.text = inputField.text.slice(0, -1)
            }

            KeyButton {
                text: "CLR"
                Layout.columnSpan: 2
                Layout.fillWidth: true
                onClicked: inputField.text = ""
            }
        }
    }
}

component KeyButton: Rectangle {
    required property string text
    signal clicked()

    color: mouseArea.pressed ? "#0ea5e9" : "#334155"
    border.width: 1
    border.color: "#475569"
    radius: 6
    Layout.fillWidth: true
    Layout.preferredHeight: 36

    Text {
        anchors.centerIn: parent
        text: parent.text
        color: "#f1f5f9"
        font.pixelSize: 12
        font.bold: true
    }

    MouseArea {
        id: mouseArea
        anchors.fill: parent
        onClicked: parent.clicked()
    }
}
