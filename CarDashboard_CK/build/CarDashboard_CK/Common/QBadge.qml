import QtQuick 2.15

// QBadge: Badge số lượng thông báo tự tạo
Item {
    id: root

    property int count: 0
    property color badgeColor: "#e74c3c"
    property color textColor:  "#ffffff"
    property int   fontSize:   10

    visible: count > 0
    width:   count > 9 ? 22 : 18
    height:  18

    Rectangle {
        anchors.fill: parent
        radius: height / 2
        color:  root.badgeColor

        gradient: Gradient {
            GradientStop { position: 0.0; color: Qt.lighter(root.badgeColor, 1.3) }
            GradientStop { position: 1.0; color: root.badgeColor }
        }

        Text {
            anchors.centerIn: parent
            text:  root.count > 99 ? "99+" : root.count.toString()
            color: root.textColor
            font.pixelSize:  root.fontSize
            font.bold:       true
        }
    }

    // Scale animation khi count thay đổi
    ScaleAnimator on scale {
        id: popAnim
        running: false
        from: 1.4
        to:   1.0
        duration: 250
        easing.type: Easing.OutBack
    }

    onCountChanged: {
        if (count > 0) popAnim.running = true
    }
}
