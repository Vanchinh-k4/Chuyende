import QtQuick 2.15

Item {
    id: rootItem
    width: widthBtn
    height: heightBtn

    property int widthBtn: 64
    property int heightBtn: 34
    property color colorButton: "#FFAA00"
    // true = light, false = dark
    property bool statusBtn: true

    Rectangle {
        id: bgBtn
        anchors.fill: rootItem
        radius: height/2
        color: "transparent"
        border.width: 1
        border.color: rootItem.colorButton

        Rectangle {
            id: pointBtn
            width: 30
            height: 30
            color: rootItem.colorButton
            anchors.verticalCenter: bgBtn.verticalCenter
            radius: height/2

            // vị trí nút:
            x: rootItem.statusBtn ? 2 : rootItem.width - width - 2

            Behavior on x {
                NumberAnimation { duration: 250; easing.type: Easing.InOutQuad }
            }
        }

        MouseArea {
            anchors.fill: parent
            onClicked: {
                rootItem.statusBtn = !rootItem.statusBtn
                console.log("CLICK Toggle - Trạng thái Light Mode:", rootItem.statusBtn)
            }
        }
    }
}
