import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Window {
    width: 1280
    height: 480

    visible: true
    title: "Automotive HMI"

    Rectangle {
        id: root
        width: 1280
        height: 480
        color: "#000000"
        border.color: "#ffffff"
        border.width: 1
        clip: true
        radius: 32

        property int currentTab: 2
        property color activeColor: "#00D1FF"
        property color inactiveColor: "#FFFFFF"

        Behavior on currentTab {
            NumberAnimation {
                duration: 250
            }
        }

        Rectangle {
            id: column
            x: 0
            y: 0
            width: 80
            height: 480
            z: 1
            color: "transparent"

            Image {
                id: car

                x: 32
                y: 64
                width: 24
                height: 24

                source: root.currentTab === 0 ? "qrc:/assets/icons/car_active.png" : "qrc:/assets/icons/car.png"

                fillMode: Image.PreserveAspectFit

                opacity: root.currentTab === 0 ? 1.0 : 1.0

                Behavior on opacity {
                    NumberAnimation {
                        duration: 150
                    }
                }

                MouseArea {
                    anchors.fill: parent

                    onClicked: {
                        root.currentTab = 0;
                    }
                }
            }

            Image {
                id: compass

                x: 32
                y: 128
                width: 24
                height: 24

                source: root.currentTab === 1 ? "qrc:/assets/icons/compass_active.png" : "qrc:/assets/icons/compass.png"

                fillMode: Image.PreserveAspectFit

                opacity: root.currentTab === 1 ? 1.0 : 1.0

                Behavior on opacity {
                    NumberAnimation {
                        duration: 150
                    }
                }

                MouseArea {
                    anchors.fill: parent

                    onClicked: {
                        root.currentTab = 1;
                    }
                }
            }

            Image {
                id: menu

                x: 32
                y: 192
                width: 24
                height: 24

                source: root.currentTab === 2 ? "qrc:/assets/icons/menu_active.png" : "qrc:/assets/icons/menu.png"

                fillMode: Image.PreserveAspectFit

                opacity: root.currentTab === 2 ? 1.0 : 1.0

                Behavior on opacity {
                    NumberAnimation {
                        duration: 150
                    }
                }

                MouseArea {
                    anchors.fill: parent

                    onClicked: {
                        root.currentTab = 2;
                    }
                }
            }

            Image {
                id: musicalNote
                x: 32
                y: 256
                width: 24
                height: 24
                source: "qrc:/assets/icons/musical-note.png"
                fillMode: Image.PreserveAspectFit
            }

            Image {
                id: settings
                x: 32
                y: 320
                width: 24
                height: 24
                source: "qrc:/assets/icons/settings.png"
                fillMode: Image.PreserveAspectFit
            }
        }

        StackLayout {
            id: pages

            x: 80
            y: 16
            width: 1080
            height: 448

            currentIndex: root.currentTab

            CarPage {}
            MapPage {}
            MenuPage {}
        }
    }

    Window {
        width: 800
        height: 480
        x: 0
        y: 0
        visible: true
        title: "Automotive HMI"

        ClusterPage {
            anchors.fill: parent
        }
    }
}
