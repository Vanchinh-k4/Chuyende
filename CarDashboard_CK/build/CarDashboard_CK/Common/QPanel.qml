import QtQuick 2.15

// QPanel: Custom panel với gradient nền và border
Item {
    id: root

    property color gradientStart: "#1a2035"
    property color gradientEnd:   "#0d1420"
    property color borderColor:   "#ffffff"
    property real  borderOpacity: 0.12
    property int   borderWidth:   1
    property int   cornerRadius:  16
    property bool  glowEnabled:   false
    property color glowColor:     "#4488ff"

    Rectangle {
        id: glow
        anchors.fill: parent
        radius: root.cornerRadius + 4
        color: "transparent"
        border.color: root.glowColor
        border.width: root.glowEnabled ? 2 : 0
        opacity: root.glowEnabled ? 0.5 : 0
        visible: root.glowEnabled
    }

    Rectangle {
        id: body
        anchors.fill: parent
        radius: root.cornerRadius

        gradient: Gradient {
            orientation: Gradient.Vertical
            GradientStop { position: 0.0; color: root.gradientStart }
            GradientStop { position: 1.0; color: root.gradientEnd   }
        }

        border.color: root.borderColor
        border.width: root.borderWidth
        opacity: 1.0

        // Inner border opacity trick
        layer.enabled: true
    }

    // Semi-transparent border overlay
    Rectangle {
        anchors.fill: parent
        radius: root.cornerRadius
        color: "transparent"
        border.color: root.borderColor
        border.width: root.borderWidth
        opacity: root.borderOpacity
    }
}
