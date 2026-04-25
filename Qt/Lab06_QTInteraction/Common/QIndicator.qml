import QtQuick 2.15

Item {
    id: root
    width: 150
    height: 150

    property real angle: 0

    // 🔴 kim + mũi quay quanh tâm thật
    Item {
        id: needleGroup

        // 👇 đặt đúng tâm thật
        x: root.width / 2
        y: root.height / 2

        transform: Rotation {
            origin.x: 0
            origin.y: 0
            angle: root.angle
        }

        property int needleLength: 60

        // thân kim
        Rectangle {
            width: 4
            height: needleGroup.needleLength
            color: "red"

            x: -width / 2
            y: -height   // 👈 kéo lên từ tâm
        }

        // mũi
        Canvas {
            width: 12
            height: 12

            x: -width / 2
            y: -needleGroup.needleLength - height

            onPaint: {
                var ctx = getContext("2d")
                ctx.clearRect(0,0,width,height)
                ctx.fillStyle = "red"
                ctx.beginPath()
                ctx.moveTo(width/2, 0)
                ctx.lineTo(0, height)
                ctx.lineTo(width, height)
                ctx.closePath()
                ctx.fill()
            }
        }
    }

    // ⚫ tâm (đứng yên)
    Rectangle {
        width: 14
        height: 14
        radius: 7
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
