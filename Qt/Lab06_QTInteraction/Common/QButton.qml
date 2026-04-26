import QtQuick 2.15

Item {
    id: root
    width: 140
    height: 50

    property string text: "Button"

    signal clicked()

    Rectangle {
        id: bg
        anchors.fill: parent
        color: "#2196F3"   // xanh dương
        radius: 8
        border.width: 1
        border.color: "#1565C0"

        Text {
            anchors.centerIn: parent
            text: root.text
            color: "white"
            font.bold: true
            font.pixelSize: 14
        }
    }

    MouseArea {
        anchors.fill: parent

        onPressed: {
            bg.color = "#1976D2"   // đậm hơn khi nhấn
        }

        onReleased: {
            bg.color = "#2196F3"
            root.clicked()
        }
    }
}
