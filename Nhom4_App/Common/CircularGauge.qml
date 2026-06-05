    import QtQuick 2.15

Item {
    id: root

    property real minimumValue: 0
    property real maximumValue: 100
    property real value: 0

    property int majorTickCount: 8
    property color dialColor: "#0f172a"
    property color ringColor: "#334155"
    property color accentColor: "#38bdf8"
    property color needleColor: "#f97316"
    property color textColor: "#e2e8f0"

    property string title: "Gauge"
    property string unitText: ""
    property int valueDecimals: 0

    // Horizontal sweep: 0 at left side, max at right side.
    property real startAngle: -90
    property real endAngle: 90

    readonly property real clampedValue: Math.max(minimumValue, Math.min(maximumValue, value))
    readonly property string displayValueText: clampedValue.toFixed(valueDecimals)
    readonly property real valueRatio: maximumValue > minimumValue
                                     ? (clampedValue - minimumValue) / (maximumValue - minimumValue)
                                     : 0
    readonly property real valueAngle: startAngle + (endAngle - startAngle) * valueRatio

    width: 360
    height: 360

    Rectangle {
        id: dial
        anchors.centerIn: parent
        width: Math.min(parent.width, parent.height)
        height: width
        radius: width / 2
        color: root.dialColor
        border.width: 2
        border.color: root.ringColor
    }

    Canvas {
        id: arcLayer
        anchors.fill: dial
        antialiasing: true

        onPaint: {
            var ctx = getContext("2d")
            ctx.reset()

            var centerX = width / 2
            var centerY = height / 2
            var radius = width * 0.39

            var startRad = (root.startAngle - 90) * Math.PI / 180
            var endRad = (root.endAngle - 90) * Math.PI / 180
            var valueRad = (root.valueAngle - 90) * Math.PI / 180

            ctx.lineWidth = width * 0.04
            ctx.lineCap = "round"

            ctx.beginPath()
            ctx.strokeStyle = "#1e293b"
            ctx.arc(centerX, centerY, radius, startRad, endRad, false)
            ctx.stroke()

            ctx.beginPath()
            ctx.strokeStyle = root.accentColor
            ctx.arc(centerX, centerY, radius, startRad, valueRad, false)
            ctx.stroke()
        }

        Connections {
            target: root
            function onValueChanged() { arcLayer.requestPaint() }
            function onMinimumValueChanged() { arcLayer.requestPaint() }
            function onMaximumValueChanged() { arcLayer.requestPaint() }
            function onStartAngleChanged() { arcLayer.requestPaint() }
            function onEndAngleChanged() { arcLayer.requestPaint() }
            function onAccentColorChanged() { arcLayer.requestPaint() }
        }

        Component.onCompleted: requestPaint()
    }

    Repeater {
        model: root.majorTickCount + 1

        Rectangle {
            required property int index
            width: index % 2 === 0 ? 3 : 2
            height: index % 2 === 0 ? 16 : 10
            color: "#cbd5e1"
            radius: 1

            readonly property real angle: root.startAngle + (root.endAngle - root.startAngle) * (index / root.majorTickCount)
            readonly property real r: dial.width * 0.41

            x: dial.x + dial.width / 2 + Math.cos((angle - 90) * Math.PI / 180) * r - width / 2
            y: dial.y + dial.height / 2 + Math.sin((angle - 90) * Math.PI / 180) * r - height / 2

            transform: Rotation {
                origin.x: width / 2
                origin.y: height / 2
                angle: parent.angle + 90
            }
        }
    }

    Repeater {
        model: root.majorTickCount + 1

        Text {
            required property int index
            readonly property real ratio: index / root.majorTickCount
            readonly property real angle: root.startAngle + (root.endAngle - root.startAngle) * ratio
            readonly property real r: dial.width * 0.30
            readonly property real labelValue: root.minimumValue + (root.maximumValue - root.minimumValue) * ratio

            text: Math.round(labelValue).toString()
            color: root.textColor
            font.pixelSize: 14
            font.bold: true

            x: dial.x + dial.width / 2 + Math.cos((angle - 90) * Math.PI / 180) * r - width / 2
            y: dial.y + dial.height / 2 + Math.sin((angle - 90) * Math.PI / 180) * r - height / 2
        }
    }

    Rectangle {
        id: needle
        width: dial.width * 0.34
        height: 4
        radius: 2
        color: root.needleColor

        x: dial.x + dial.width / 2
        y: dial.y + dial.height / 2 - height / 2

        transform: Rotation {
            origin.x: 0
            origin.y: needle.height / 2
            angle: root.valueAngle - 90
        }
    }

    Rectangle {
        width: 18
        height: 18
        radius: 9
        color: "#111827"
        border.width: 2
        border.color: root.ringColor
        anchors.centerIn: dial
    }

    Text {
        text: root.title
        anchors.horizontalCenter: dial.horizontalCenter
        anchors.top: dial.top
        anchors.topMargin: dial.height * 0.28
        color: root.textColor
        font.pixelSize: 22
        font.bold: true
    }

    Rectangle {
        width: dial.width * 0.42
        height: 46
        radius: 8
        color: "#0b1220"
        border.width: 1
        border.color: "#1f2937"
        anchors.horizontalCenter: dial.horizontalCenter
        anchors.bottom: dial.bottom
        anchors.bottomMargin: dial.height * 0.18

        Text {
            anchors.centerIn: parent
            text: root.displayValueText + (root.unitText.length > 0 ? " " + root.unitText : "")
            color: "#f8fafc"
            font.pixelSize: 20
            font.bold: true
        }
    }
}
