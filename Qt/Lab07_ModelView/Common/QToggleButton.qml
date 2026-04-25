import QtQuick 2.15

Item {
    id: rootItem
    width: widthBtn
    height: heightBtn

    property int widthBtn: 64
    property int heightBtn: 34
    property color colorButton: "#FFFFFF"
    property bool statusBtn: false

    function updatePointPosition() {
        pointBtn.x = rootItem.statusBtn ? (bgBtn.width - pointBtn.width - 2) : 2
    }

    Rectangle{
        id: bgBtn
        anchors.fill: rootItem
        radius: height/2
        color: "transparent"
        border.width: 1
        border.color: rootItem.colorButton

        Rectangle{
            id: pointBtn
            width: 30
            height: 30
            color: rootItem.colorButton
            anchors.verticalCenter: bgBtn.verticalCenter
            radius: height/2
            x: 2

            Behavior on x {
                NumberAnimation {
                    duration: 130
                    easing.type: Easing.OutCubic
                }
            }
        }

        MouseArea{
            anchors.fill: parent
            cursorShape: Qt.PointingHandCursor
            onClicked:{
                rootItem.statusBtn = !rootItem.statusBtn
            }
        }
    }

    onStatusBtnChanged: updatePointPosition()
    onWidthChanged: updatePointPosition()
    Component.onCompleted: updatePointPosition()
}
