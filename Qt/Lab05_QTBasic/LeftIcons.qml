import QtQuick 2.15
Item {
    width: 120
    height: 440
    Image {
        source: "qrc:/icons-left/right-two.svg"
        width: 30; height: 30; fillMode: Image.PreserveAspectFit
        anchors.left: parent.left
        anchors.leftMargin: 330
        anchors.top: parent.top

    }
    Image {
        source: "qrc:/icons-left/handbrake.svg"
        width: 30; height: 30; fillMode: Image.PreserveAspectFit
        anchors.left: parent.left
        anchors.leftMargin: 290
        anchors.top: parent.top
        anchors.topMargin: 20
    }

    // Icon 2 - Giảm đi 20px
    Image {
        source: "qrc:/icons-left/battery.svg"
        width: 30; height: 30; fillMode: Image.PreserveAspectFit
        anchors.left: parent.left
        anchors.leftMargin: 250
        anchors.top: parent.top
        anchors.topMargin: 40
    }
    Image {
        source: "qrc:/icons-left/engine.svg"
        width: 30; height: 30; fillMode: Image.PreserveAspectFit
        anchors.left: parent.left
        anchors.leftMargin: 210
        anchors.top: parent.top
        anchors.topMargin: 60
    }


    // Icon 4 - Giảm tiếp 20px
    Image {
        source: "qrc:/icons-left/oil.svg"
        width: 30; height: 30; fillMode: Image.PreserveAspectFit
        anchors.left: parent.left
        anchors.leftMargin: 170
        anchors.top: parent.top
        anchors.topMargin:80
    }
    // Icon 3 (Giữa) - Giảm tiếp 20px
    Image {
        source: "qrc:/icons-left/tire.svg"
        width: 30; height: 30; fillMode: Image.PreserveAspectFit
        anchors.left: parent.left
        anchors.leftMargin: 130
        anchors.top: parent.top
        anchors.topMargin: 110
    }

}
