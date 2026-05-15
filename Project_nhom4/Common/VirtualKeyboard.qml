import QtQuick 2.15

    Rectangle {
    id: keyboardRect
    color: "#1f2937"
    radius: 12
    border.width: 1
    border.color: "#4b5563"

    height: contentColumn.height + 32

    signal keyPressed(string key)
    signal backspacePressed()
    signal clearPressed()
    signal enterPressed()

    property bool isUppercase: false
    property bool isSymbol: false
    property var languages: ["English", "Tiếng Việt"]
    property int currentLangIndex: 0

    property int keyHeight: 48
    property int rowSpacing: 8
    property real calcKeyWidth: (width - 32 - (9 * rowSpacing)) / 10

    Column {
        id: contentColumn
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.margins: 16
        spacing: 12

        // hang so
        Row {
            height: keyboardRect.keyHeight
            spacing: keyboardRect.rowSpacing
            anchors.horizontalCenter: parent.horizontalCenter

            Repeater {
                model: isSymbol ? ["+", "×", "÷", "=", "/", "_", "€", "£", "¥", "₩"] : ["1", "2", "3", "4", "5", "6", "7", "8", "9", "0"]
                delegate: Rectangle {
                    width: keyboardRect.calcKeyWidth
                    height: keyboardRect.keyHeight
                    color: ma.pressed ? "#0ea5e9" : "#334155"
                    border.width: 1
                    border.color: "#475569"
                    radius: 6

                    Text { anchors.centerIn: parent; text: modelData; color: "#f1f5f9"; font.pixelSize: 18; font.bold: true }
                    MouseArea { id: ma; anchors.fill: parent; onClicked: keyboardRect.keyPressed(modelData) }
                }
            }
        }

        // hang chu cai thu 1
        Row {
            height: keyboardRect.keyHeight
            spacing: keyboardRect.rowSpacing
            anchors.horizontalCenter: parent.horizontalCenter

            Repeater {
                model: isSymbol ? ["!", "@", "#", "$", "%", "^", "&", "*", "(", ")"] : ["q", "w", "e", "r", "t", "y", "u", "i", "o", "p"]
                delegate: Rectangle {
                    width: keyboardRect.calcKeyWidth
                    height: keyboardRect.keyHeight
                    color: ma1.pressed ? "#0ea5e9" : "#334155"
                    border.width: 1
                    border.color: "#475569"
                    radius: 6

                    Text { anchors.centerIn: parent; text: isUppercase && !isSymbol ? modelData.toUpperCase() : modelData; color: "#f1f5f9"; font.pixelSize: 18; font.bold: true }
                    MouseArea { id: ma1; anchors.fill: parent; onClicked: keyboardRect.keyPressed(isUppercase && !isSymbol ? modelData.toUpperCase() : modelData) }
                }
            }
        }
        
        // hang chu cai thu 2
        Row {
            height: keyboardRect.keyHeight
            spacing: keyboardRect.rowSpacing
            anchors.horizontalCenter: parent.horizontalCenter

            Repeater {
                model: isSymbol ? ["-", "'", "\"", ":", ";", ",", "?", "~", "|"] : ["a", "s", "d", "f", "g", "h", "j", "k", "l"]
                delegate: Rectangle {
                    width: keyboardRect.calcKeyWidth
                    height: keyboardRect.keyHeight
                    color: ma2.pressed ? "#0ea5e9" : "#334155"
                    border.width: 1
                    border.color: "#475569"
                    radius: 6

                    Text { anchors.centerIn: parent; text: isUppercase && !isSymbol ? modelData.toUpperCase() : modelData; color: "#f1f5f9"; font.pixelSize: 18; font.bold: true }
                    MouseArea { id: ma2; anchors.fill: parent; onClicked: keyboardRect.keyPressed(isUppercase && !isSymbol ? modelData.toUpperCase() : modelData) }
                }
            }
        }
        
        // hang chu cai thu 3
        Row {
            height: keyboardRect.keyHeight
            spacing: keyboardRect.rowSpacing
            anchors.horizontalCenter: parent.horizontalCenter

            property real outerKeyWidth: (keyboardRect.width - 32 - (7 * keyboardRect.calcKeyWidth + 8 * keyboardRect.rowSpacing)) / 2

            Rectangle {
                width: parent.outerKeyWidth
                height: keyboardRect.keyHeight
                color: shiftMa.pressed ? "#0ea5e9" : (isUppercase ? "#0284c7" : "#475569")
                border.width: 1
                border.color: "#64748b"
                radius: 6

                Text { anchors.centerIn: parent; text: isUppercase ? "⬆" : "⇧"; color: "#f1f5f9"; font.pixelSize: 18; font.bold: true }
                MouseArea { id: shiftMa; anchors.fill: parent; onClicked: keyboardRect.isUppercase = !keyboardRect.isUppercase }
            }

            Repeater {
                model: isSymbol ? ["<", ">", "{", "}", "[", "]", "\\"] : ["z", "x", "c", "v", "b", "n", "m"]
                delegate: Rectangle {
                    width: keyboardRect.calcKeyWidth
                    height: keyboardRect.keyHeight
                    color: ma3.pressed ? "#0ea5e9" : "#334155"
                    border.width: 1
                    border.color: "#475569"
                    radius: 6

                    Text { anchors.centerIn: parent; text: isUppercase && !isSymbol ? modelData.toUpperCase() : modelData; color: "#f1f5f9"; font.pixelSize: 18; font.bold: true }
                    MouseArea { id: ma3; anchors.fill: parent; onClicked: keyboardRect.keyPressed(isUppercase && !isSymbol ? modelData.toUpperCase() : modelData) }
                }
            }

            Rectangle {
                width: parent.outerKeyWidth
                height: keyboardRect.keyHeight
                color: backMa.pressed ? "#0ea5e9" : "#475569"
                border.width: 1
                border.color: "#64748b"
                radius: 6

                Text { anchors.centerIn: parent; text: "⌫"; color: "#f1f5f9"; font.pixelSize: 18; font.bold: true }
                MouseArea { id: backMa; anchors.fill: parent; onClicked: keyboardRect.backspacePressed() }
            }
        }

        // hang dieu khien
        Row {
            width: parent.width
            height: keyboardRect.keyHeight
            spacing: keyboardRect.rowSpacing
            anchors.horizontalCenter: parent.horizontalCenter

            Rectangle {
                width: keyboardRect.calcKeyWidth * 1.5
                height: keyboardRect.keyHeight
                color: symMa.pressed ? "#0ea5e9" : (isSymbol ? "#0284c7" : "#475569")
                border.width: 1
                border.color: "#64748b"
                radius: 6
                Text { anchors.centerIn: parent; text: isSymbol ? "ABC" : "?123"; color: "#f1f5f9"; font.pixelSize: 14; font.bold: true }
                MouseArea { id: symMa; anchors.fill: parent; onClicked: keyboardRect.isSymbol = !keyboardRect.isSymbol }
            }

            Rectangle {
                width: keyboardRect.calcKeyWidth
                height: keyboardRect.keyHeight
                color: langMa.pressed ? "#0ea5e9" : "#475569"
                border.width: 1
                border.color: "#64748b"
                radius: 6
                Text { anchors.centerIn: parent; text: "🌐"; color: "#f1f5f9"; font.pixelSize: 18 }
                MouseArea { id: langMa; anchors.fill: parent; onClicked: keyboardRect.currentLangIndex = (keyboardRect.currentLangIndex + 1) % keyboardRect.languages.length }
            }
            

            Rectangle {
                width: parent.width - (keyboardRect.calcKeyWidth * 5.0 + keyboardRect.rowSpacing * 5 + 90)
                height: keyboardRect.keyHeight
                color: spaceMa.pressed ? "#0ea5e9" : "#334155"
                border.width: 1
                border.color: "#475569"
                radius: 6
                Text { anchors.centerIn: parent; text: keyboardRect.languages[keyboardRect.currentLangIndex]; color: "#94a3b8"; font.pixelSize: 16 }
                MouseArea { id: spaceMa; anchors.fill: parent; onClicked: keyboardRect.keyPressed(" ") }
            }

            Rectangle {
                width: keyboardRect.calcKeyWidth
                height: keyboardRect.keyHeight
                color: dotMa.pressed ? "#0ea5e9" : "#334155"
                border.width: 1
                border.color: "#475569"
                radius: 6
                Text { anchors.centerIn: parent; text: "."; color: "#f1f5f9"; font.pixelSize: 18; font.bold: true }
                MouseArea { id: dotMa; anchors.fill: parent; onClicked: keyboardRect.keyPressed(".") }
            }

            Rectangle {
                width: keyboardRect.calcKeyWidth * 1.5
                height: keyboardRect.keyHeight
                color: enterMa.pressed ? "#0ea5e9" : "#475569"
                border.width: 1
                border.color: "#64748b"
                radius: 6
                Text { anchors.centerIn: parent; text: "↵"; color: "#f1f5f9"; font.pixelSize: 22; font.bold: true }
                MouseArea { id: enterMa; anchors.fill: parent; onClicked: keyboardRect.keyPressed("\n") }
            }

            Rectangle {
                width: 90
                height: keyboardRect.keyHeight
                color: searchMa.pressed ? "#c2410c" : "#ea580c"
                border.width: 1
                border.color: "#c2410c"
                radius: 6
                Text { anchors.centerIn: parent; text: "🔍"; color: "#f1f5f9"; font.pixelSize: 18; font.bold: true }
                MouseArea { id: searchMa; anchors.fill: parent; onClicked: keyboardRect.enterPressed() }
            }
        }
    }
}
