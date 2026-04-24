import QtQuick 2.15

Item {
    id: rootItem

    property int minimumValue: 0
    property int maximumValue: 200
    property int sliderValue: 0
    property int sizePoint: 24
    property color colorBackground: "#d7e8f7"
    property color colorTimeLine: "#73a8df"
    property color colorPoint: "#f2b21c"

    signal sliderDragged(int value)

    implicitWidth: 320
    implicitHeight: 28

    readonly property real normalizedValue: maximumValue > minimumValue
                                            ? (sliderValue - minimumValue) / (maximumValue - minimumValue)
                                            : 0
    readonly property real handleX: normalizedValue * width

    onSliderValueChanged: {
        if (sliderValue < minimumValue)
            sliderValue = minimumValue
        else if (sliderValue > maximumValue)
            sliderValue = maximumValue
    }

    Rectangle {
        id: trackBackground
        anchors.fill: parent
        radius: height / 2
        color: rootItem.colorBackground
        border.width: 1
        border.color: rootItem.colorTimeLine

        Rectangle {
            id: trackFill
            width: rootItem.handleX
            height: parent.height
            radius: height / 2
            color: rootItem.colorTimeLine
        }

        Rectangle {
            id: handle
            width: rootItem.sizePoint
            height: rootItem.sizePoint
            radius: width / 2
            color: rootItem.colorPoint
            x: Math.max(0, Math.min(rootItem.width - width, rootItem.handleX - width / 2))
            anchors.verticalCenter: parent.verticalCenter
        }
    }

        MouseArea {
            anchors.fill: parent
            hoverEnabled: true

            function updateSlider(mouseX) {
                var clampedX = Math.max(0, Math.min(rootItem.width, mouseX))
                var ratio = rootItem.width > 0 ? clampedX / rootItem.width : 0
                var value = Math.round(rootItem.minimumValue + ratio * (rootItem.maximumValue - rootItem.minimumValue))
                if (value !== rootItem.sliderValue) {
                    rootItem.sliderValue = value
                    rootItem.sliderDragged(value)
                }
            }

            onPressed: updateSlider(mouse.x)
            onPositionChanged: if (pressed) updateSlider(mouse.x)
        }
}
