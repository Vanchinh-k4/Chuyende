import QtQuick 2.15

Item {
    id: rootItem
    width:  widthBox
    height: heightBox

    property int    widthBox:      410
    property int    widthBoxItem1: 80
    property int    widthBoxItem2: 160
    property int    widthBoxItem3: 160
    property int    heightBox:     50
    property color  colorBorderBox: "#FFFFFF"
    property color  colorText:      "#FFFFFF"
    property string textIndex:      ""
    property string textMacID:      ""
    property string textNameDevice: ""
    property int    fontSize:       14

    Rectangle {
        anchors.fill: parent
        color: "transparent"

        Row {
            spacing: 5
            anchors.centerIn: parent

            // ── Index ────────────────────────────────────────────
            Rectangle {
                id: recIdx
                width:  rootItem.widthBoxItem1
                height: rootItem.heightBox
                border.width: 2
                border.color: rootItem.colorBorderBox
                color: "transparent"
                radius: 5

                Text {
                    text:   rootItem.textIndex
                    color:  rootItem.colorText
                    anchors.verticalCenter: recIdx.verticalCenter
                    anchors.left:       recIdx.left
                    anchors.leftMargin: 10
                    font.pixelSize:     rootItem.fontSize
                    elide:  Text.ElideRight
                    width:  recIdx.width - 20
                }
            }

            // ── MAC ID ───────────────────────────────────────────
            Rectangle {
                id: recMacID
                width:  rootItem.widthBoxItem2
                height: rootItem.heightBox
                border.width: 2
                border.color: rootItem.colorBorderBox
                color: "transparent"
                radius: 5

                Text {
                    text:   rootItem.textMacID
                    color:  rootItem.colorText
                    anchors.verticalCenter: recMacID.verticalCenter
                    anchors.left:       recMacID.left
                    anchors.leftMargin: 10
                    font.pixelSize:     rootItem.fontSize
                    elide:  Text.ElideRight
                    width:  recMacID.width - 20
                }
            }

            // ── Device Name ──────────────────────────────────────
            Rectangle {
                id: recNameDv
                width:  rootItem.widthBoxItem3
                height: rootItem.heightBox
                border.width: 2
                border.color: rootItem.colorBorderBox
                color: "transparent"
                radius: 5

                Text {
                    text:   rootItem.textNameDevice
                    color:  rootItem.colorText
                    anchors.verticalCenter: recNameDv.verticalCenter
                    anchors.left:       recNameDv.left
                    anchors.leftMargin: 10
                    font.pixelSize:     rootItem.fontSize
                    elide:  Text.ElideRight
                    width:  recNameDv.width - 20
                }
            }
        }
    }
}
