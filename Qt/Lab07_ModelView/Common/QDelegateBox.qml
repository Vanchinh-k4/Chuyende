import QtQuick 2.15

Item {
    id: rootItem
    width: widthBox
    height: heightBox

    property int widthBox: 1180
    property int widthBoxItem1: 80
    property int widthBoxItem2: 300
    property int widthBoxItem3: 300
    property int heightBox: 50
    property color colorBorderBox: "#888888"
    property color colorText: "orange"
    property string textIndex: ""
    property string textMacID: ""
    property string textNameDevice: ""
    property int fontSize: 20

    Rectangle {
        id: bgRoot
        anchors.fill: parent
        color: "transparent"

        Row {
            spacing: 5
            anchors.centerIn: parent

            Rectangle {
                id: recIdx
                width: rootItem.widthBoxItem1
                height: rootItem.heightBox
                border.width: 1
                border.color: rootItem.colorBorderBox
                color: "transparent"
                radius: 5

                Text {
                    text: rootItem.textIndex
                    color: rootItem.colorText
                    anchors.centerIn: parent
                    font.pixelSize: rootItem.fontSize
                    elide: Text.ElideRight
                    width: recIdx.width - 20
                    horizontalAlignment: Text.AlignHCenter
                }
            }

            Rectangle {
                id: recMacID
                width: rootItem.widthBoxItem2
                height: rootItem.heightBox
                border.width: 1
                border.color: rootItem.colorBorderBox
                color: "transparent"
                radius: 5

                Text {
                    text: rootItem.textMacID
                    color: rootItem.colorText
                    anchors.verticalCenter: recMacID.verticalCenter
                    anchors.left: recMacID.left
                    anchors.leftMargin: 15
                    font.pixelSize: rootItem.fontSize
                    elide: Text.ElideRight
                    width: recMacID.width - 20
                }
            }

            Rectangle {
                id: recNameDv
                width: rootItem.widthBoxItem3
                height: rootItem.heightBox
                border.width: 1
                border.color: rootItem.colorBorderBox
                color: "transparent"
                radius: 5

                Text {
                    text: rootItem.textNameDevice
                    color: rootItem.colorText
                    anchors.verticalCenter: recNameDv.verticalCenter
                    anchors.left: recNameDv.left
                    anchors.leftMargin: 15
                    font.pixelSize: rootItem.fontSize
                    elide: Text.ElideRight
                    width: recNameDv.width - 20
                }
            }
        }
    }
}
