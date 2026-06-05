import QtQuick 2.12

Item {
    id: root
    width: 300
    height: 300

    property real angle: 0

   
    Item {
        id: needleGroup

        
        x: root.width / 2
        y: root.height / 2

        transform: Rotation {
            origin.x: 0
            origin.y: 0
            angle: root.angle
        }

        property int needleLength: 85

        // thân kim
        Rectangle {
            width: 6
            height: needleGroup.needleLength
            color: "red"

            radius: 10

            x: -width / 2
            y: -height   
        }
    }

    // tâm (đứng yên)
    Rectangle {
        width: 20
        height: 20
        radius: 10
        color: "red"

        anchors.centerIn: parent
        z: 10
    }
    Behavior on angle {
        NumberAnimation {
            duration: 300   // thời gian (ms) → tăng lên cho mượt hơn
            easing.type: Easing.InOutQuad
        }
    }
}
