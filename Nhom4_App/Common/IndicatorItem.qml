import QtQuick 2.15
import QtQuick.Layouts 2.15

Item {
    id: root

    property string iconPath: ""
    property string label: "Indicator"
    property bool active: false
    property real iconSize: 80

    width: 100
    height: 100

    Column {
        anchors.centerIn: parent
        spacing: 8
        width: parent.width

        Rectangle {
            width: root.iconSize
            height: root.iconSize
            radius: 8
            color: root.active ? "#1f2937" : "#374151"
            border.width: 2
            border.color: root.active ? "#f97316" : "#6b7280"
            anchors.horizontalCenter: parent.horizontalCenter

            Image {
                anchors.centerIn: parent
                width: parent.width - 12
                height: parent.height - 12
                source: root.iconPath
                opacity: root.active ? 1.0 : 0.4
                smooth: true
                mipmap: true
            }
        }

        Text {
            text: root.label
            color: root.active ? "#fbbf24" : "#9ca3af"
            font.pixelSize: 12
            font.bold: true
            anchors.horizontalCenter: parent.horizontalCenter
            horizontalAlignment: Text.AlignHCenter
            width: parent.width
            elide: Text.ElideRight
        }
    }

    MouseArea {
        anchors.fill: parent
        onClicked: root.active = !root.active
    }
}
