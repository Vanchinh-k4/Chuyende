import QtQuick 2.15

// QLedIndicator: Đèn LED trạng thái tự tạo
Item {
    id: root

    property bool  active:       false
    property color activeColor:  "#00ff88"
    property color inactiveColor:"#1a2a1a"
    property int   ledSize:      12
    property bool  pulse:        true

    width:  ledSize
    height: ledSize

    // Lớp glow phía sau
    Rectangle {
        id: glow
        width:  parent.width  * 1.8
        height: parent.height * 1.8
        radius: width / 2
        color:  root.active ? root.activeColor : "transparent"
        opacity: root.active ? 0.3 : 0
        anchors.centerIn: parent

        SequentialAnimation on opacity {
            running: root.active && root.pulse
            loops:   Animation.Infinite
            NumberAnimation { to: 0.1; duration: 800; easing.type: Easing.InOutSine }
            NumberAnimation { to: 0.5; duration: 800; easing.type: Easing.InOutSine }
        }
    }

    // Đèn LED chính
    Rectangle {
        id: led
        anchors.fill: parent
        radius: width / 2
        color: root.active ? root.activeColor : root.inactiveColor

        gradient: root.active ? activeGrad : inactiveGrad

        Gradient {
            id: activeGrad
            GradientStop { position: 0.0; color: Qt.lighter(root.activeColor, 1.5) }
            GradientStop { position: 1.0; color: root.activeColor }
        }
        Gradient {
            id: inactiveGrad
            GradientStop { position: 0.0; color: Qt.lighter(root.inactiveColor, 1.3) }
            GradientStop { position: 1.0; color: root.inactiveColor }
        }

        Behavior on color { ColorAnimation { duration: 200 } }
    }
}
