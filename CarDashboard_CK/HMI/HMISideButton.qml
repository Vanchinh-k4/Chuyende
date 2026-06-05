import QtQuick 2.15

// HMISideButton: Nút icon trên sidebar HMI
Item {
    id: root
    width: parent ? parent.width : 64
    height: 56

    property string icon:  ""
    property string label: ""
    property bool darkMode: true
    signal btnClicked()

    Rectangle {
        anchors.fill: parent
        color: ma.pressed
               ? Qt.rgba(1,1,1,0.09)
               : ma.containsMouse ? Qt.rgba(1,1,1,0.05) : "transparent"
        Behavior on color { ColorAnimation { duration: 100 } }

        // left accent khi hover
        Rectangle {
            width: 2; height: 20
            anchors.left: parent.left
            anchors.verticalCenter: parent.verticalCenter
            radius: 1
            color: "#5b8dee"
            opacity: ma.containsMouse ? 0.85 : 0
            Behavior on opacity { NumberAnimation { duration: 120 } }
        }
    }

    Column {
        anchors.centerIn: parent
        spacing: 3

        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: root.icon
            font.pixelSize: root.label !== "" ? 18 : 22
            color: ma.containsMouse
                   ? (root.darkMode ? "#ffffff" : "#0d1520")
                   : (root.darkMode ? "#c8d8f0" : "#2a3a50")
            Behavior on color { ColorAnimation { duration: 120 } }
        }

        Text {
            visible: root.label !== ""
            anchors.horizontalCenter: parent.horizontalCenter
            text: root.label
            color: ma.containsMouse
                   ? (root.darkMode ? "#dde8f5" : "#0d1520")
                   : (root.darkMode ? "#8090a8" : "#4a5a70")
            font.pixelSize: 8
            font.letterSpacing: 0.8
            font.family: "Ubuntu"
            Behavior on color { ColorAnimation { duration: 120 } }
        }
    }

    MouseArea {
        id: ma
        anchors.fill: parent
        hoverEnabled: true
        onClicked: root.btnClicked()
    }
}
