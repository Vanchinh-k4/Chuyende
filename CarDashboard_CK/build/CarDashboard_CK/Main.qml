import QtQuick 2.15
import QtQuick.Window 2.15
import CarDashboard_CK 1.0
import "Cluster"
import "HMI"

// Main entry point: khởi động Cluster Window và HMI Window
Item {
    id: appRoot
    visible: false

    VehicleController {
        id: backend
    }

    // Cluster window
    ClusterWindow {
        id: clusterWin
        backend: backend
    }

    // HMI window
    HMIWindow {
        id: hmiWin
        backend: backend
        x: clusterWin.x
        y: clusterWin.y + clusterWin.height + 30
    }

    Component.onCompleted: {
        clusterWin.show()
        hmiWin.show()
    }
}
