import QtQuick 2.15

// HMISideButton: Nút icon trên sidebar HMI — tự tạo, không dùng thư viện
Item {
    id: root
    width: parent ? parent.width : 72
    height: 60

    property string icon:  ""
    property string label: ""
    signal btnClicked()

    Rectangle {
        anchors.fill: parent
        color: ma.pressed       ? Qt.rgba(1,1,1,0.12)
             : ma.containsMouse ? Qt.rgba(1,1,1,0.07)
             : "transparent"
        Behavior on color { ColorAnimation { duration: 120 } }
    }

    Column {
        anchors.centerIn: parent
        spacing: 2

        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text:  root.icon
            font.pixelSize: label !== "" ? 20 : 24
            color: "#ccddee"
        }

        Text {
            visible: root.label !== ""
            anchors.horizontalCenter: parent.horizontalCenter
            text:  root.label
            color: "#7788aa"
            font.pixelSize: 9
            font.letterSpacing: 0.5
        }
    }

    MouseArea {
        id: ma
        anchors.fill: parent
        hoverEnabled: true
        onClicked: root.btnClicked()
    }
}
