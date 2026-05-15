import QtQuick 2.15

Item {
    id: textInputScreen

    MouseArea {
        anchors.fill: parent
        onClicked: textDisplay.forceActiveFocus()
        z: -1
    }

    Column {
        anchors.fill: parent
        anchors.margins: 32
        spacing: 24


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
                color: "#e2e8f0"
                font.pixelSize: 18
                wrapMode: TextEdit.Wrap
                verticalAlignment: TextEdit.AlignVCenter
                cursorVisible: true
                focus: true

                Text {
                    visible: !textDisplay.text
                    text: "Văn bản sẽ hiển thị tại đây..."
                    color: "#64748b"
                    font.pixelSize: 16
                }
            }
        }

        VirtualKeyboard {
            id: keyboard
            width: parent.width

            onKeyPressed: function(key) {
                textDisplay.insert(textDisplay.cursorPosition, key)
            }
            onBackspacePressed: {
                if (textDisplay.cursorPosition > 0) {
                    textDisplay.remove(textDisplay.cursorPosition - 1, textDisplay.cursorPosition)
                }
            }
            onClearPressed: {
                textDisplay.text = ""
            }
            onEnterPressed: {
                textDisplay.insert(textDisplay.cursorPosition, "\n")
            }
        }
    }
}
