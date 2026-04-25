import QtQuick 2.15

Item {
    width: 120
    height: 440
    Image {
        source: "qrc:/icons-right/right-two.svg"
        width: 30; height: 30; fillMode: Image.PreserveAspectFit
        anchors.right: parent.right
        anchors.rightMargin: 330
        anchors.top: parent.top

    }
    Image {
        source: "qrc:/icons-right/seatbelt.svg"
        width: 30; height: 30; fillMode: Image.PreserveAspectFit
        anchors.right: parent.right
        anchors.rightMargin: 290
        anchors.top: parent.top
        anchors.topMargin: 20
    }

    // Icon 2 - Giảm đi 20px
    Image {
        source: "qrc:/icons-right/parking.svg"
        width: 30; height: 30; fillMode: Image.PreserveAspectFit
        anchors.right: parent.right
        anchors.rightMargin: 250
        anchors.top: parent.top
        anchors.topMargin: 40
    }
    Image {
        source: "qrc:/icons-right/light-dimmed.svg"
        width: 30; height: 30; fillMode: Image.PreserveAspectFit
        anchors.right: parent.right
        anchors.rightMargin: 210
        anchors.top: parent.top
        anchors.topMargin: 60
    }


    // Icon 4 - Giảm tiếp 20px
    Image {
        source: "qrc:/icons-right/light-high.svg"
        width: 30; height: 30; fillMode: Image.PreserveAspectFit
        anchors.right: parent.right
        anchors.rightMargin: 170
        anchors.top: parent.top
        anchors.topMargin: 80
    }
    // Icon 3 (Giữa) - Giảm tiếp 20px
    Image {
        source: "qrc:/icons-right/light-fog.svg"
        width: 30; height: 30; fillMode: Image.PreserveAspectFit
        anchors.right: parent.right
        anchors.rightMargin: 130
        anchors.top: parent.top
        anchors.topMargin: 110
    }

}