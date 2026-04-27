import QtQuick 2.15

Item {
    id: rootItem
    width: widthBtn
    height: heightBtn

    property int   widthBtn:    64
    property int   heightBtn:   34
    property color colorButton: "orange"
    property bool  statusBtn:   false

    Behavior on statusBtn {}

    Rectangle {
        id: bgBtn
        anchors.fill: rootItem
        radius: height / 2
        color: "transparent"
        border.width: 2
        border.color: rootItem.colorButton

        Behavior on color { ColorAnimation { duration: 150 } }

        Rectangle {
            id: pointBtn
            width: parent.height - 4
            height: parent.height - 4
            anchors.verticalCenter: parent.verticalCenter
            radius: height / 2
            color: rootItem.colorButton

            x: rootItem.statusBtn ? (parent.width - width - 2) : 2

            Behavior on x { NumberAnimation { duration: 180; easing.type: Easing.InOutQuad } }

            MouseArea {
                anchors.fill: parent
                onClicked: {
                    rootItem.statusBtn = !rootItem.statusBtn
                }
            }
        }
    }
}
