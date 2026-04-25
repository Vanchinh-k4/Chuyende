import QtQuick 2.15

Item {
    id: rootBtn
    width: 60
    height: 50

    signal clicked()

    Rectangle {
        id: bgRect
        anchors.fill: parent
        color: "orange"
        radius: 4

        Text {
            text: "ADD"
            color: "white"
            font.bold: true
            font.pixelSize: 16
            anchors.centerIn: parent
        }

        MouseArea {
            anchors.fill: parent
            onPressed: bgRect.color = "#CC8800"
            onReleased: bgRect.color = "orange"
            onClicked: {
                rootBtn.clicked() // Phát signal ra ngoài cho Main.qml
            }
        }
    }
}
