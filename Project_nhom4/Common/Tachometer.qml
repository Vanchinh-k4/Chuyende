import QtQuick 2.15

CircularGauge {
    minimumValue: 0
    maximumValue: 8
    majorTickCount: 8
    valueDecimals: 1
    title: "TACH"
    unitText: "x1000 rpm"

    accentColor: "#34d399"
    needleColor: "#f59e0b"
}
