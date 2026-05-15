import QtQuick 2.15

CircularGauge {
    minimumValue: 0
    maximumValue: 240
    majorTickCount: 12
    title: "Speed"
    unitText: "km/h"

    accentColor: "#22d3ee"
    needleColor: "#fb7185"
}
