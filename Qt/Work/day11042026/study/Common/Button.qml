import QtQuick 2.15

Item {
    id: btnRootItem

    property int widthBtn: 0
    property int heightBtn: 0
    property color colorBtn: "#FFFFFF"

    signal clicked()


    Rectangle{
        id: btnRec
        width: btnRootItem.widthBtn
        height: btnRootItem.heightBtn
        color: btnRootItem.colorBtn
        radius: 5
    }

    MouseArea{
        anchors.fill: btnRec

        onClicked:{
            btnRootItem.clicked()

            console.log("BTN CLICKED!")
        }
    }
}
