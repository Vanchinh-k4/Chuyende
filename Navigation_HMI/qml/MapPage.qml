import QtQuick
import QtQuick.Effects
import QtQuick.Controls
import Qt5Compat.GraphicalEffects
import QtLocation
import QtPositioning

Item {
    property alias clockText: clockText
    property bool wifiConnected: true

    Rectangle {
        id: backgroundImage
        x: 0
        y: 0
        width: 1080
        height: 448
        color: "#24262C"
        radius: 32

        // ─── Hàm tính khoảng cách Haversine (km) ───
        function haversineDistance(lat1, lon1, lat2, lon2) {
            var R = 6371
            var dLat = (lat2 - lat1) * Math.PI / 180
            var dLon = (lon2 - lon1) * Math.PI / 180
            var a = Math.sin(dLat/2) * Math.sin(dLat/2) +
                    Math.cos(lat1 * Math.PI / 180) * Math.cos(lat2 * Math.PI / 180) *
                    Math.sin(dLon/2) * Math.sin(dLon/2)
            var c = 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1-a))
            return R * c
        }

        function formatDistance(km) {
            if (km < 1)
                return Math.round(km * 1000) + " m"
            else
                return km.toFixed(1) + " km"
        }

        // ─── Chọn gợi ý tìm kiếm ───
        function selectSuggestion(index) {
            var item = suggestionList.get(index)
            var coord = QtPositioning.coordinate(item.lat, item.lng)
            map.center = coord
            map.zoomLevel = 15
            searchResultMarker.coordinate = coord
            searchResultMarker.visible = true
            suggestionsPopup.visible = false
            searchField.text = item.displayName

            // Tính khoảng cách nếu đã có vị trí hiện tại
            if (positionSource.valid) {
                var myLat = positionSource.position.coordinate.latitude
                var myLng = positionSource.position.coordinate.longitude
                var dist = haversineDistance(myLat, myLng, item.lat, item.lng)
                distanceText.text = formatDistance(dist)
                distanceBar.visible = true
            }
        }

        // ─── Plugin OSM ───
        Plugin {
            id: mapPlugin
            name: "osm"
        }

        // ─── GPS ───
        PositionSource {
            id: positionSource
            updateInterval: 2000
            active: true

            onPositionChanged: {
                var coord = position.coordinate
                if (coord.isValid) {
                    myLocationMarker.coordinate = coord
                    myLocationMarker.visible = true

                    // Cập nhật khoảng cách nếu đang có điểm tìm kiếm
                    if (searchResultMarker.visible) {
                        var dist = haversineDistance(
                            coord.latitude, coord.longitude,
                            searchResultMarker.coordinate.latitude,
                            searchResultMarker.coordinate.longitude
                        )
                        distanceText.text = formatDistance(dist)
                    }
                }
            }
        }

        // ─── Geocode ───
        GeocodeModel {
            id: geocodeModel
            plugin: mapPlugin
            autoUpdate: false
            limit: 6

            onLocationsChanged: {
                suggestionList.clear()
                for (var i = 0; i < count; i++) {
                    var loc = get(i)
                    var name = loc.address.text !== "" ? loc.address.text
                             : (loc.address.city !== "" ? loc.address.city : "Không rõ")
                    suggestionList.append({
                        "displayName": name,
                        "lat": loc.coordinate.latitude,
                        "lng": loc.coordinate.longitude
                    })
                }
                suggestionsPopup.visible = suggestionList.count > 0
            }

            onStatusChanged: {
                if (status === GeocodeModel.Error) {
                    suggestionList.clear()
                    suggestionsPopup.visible = false
                }
            }
        }

        ListModel { id: suggestionList }

        // ─── Map ───
        Map {
            id: map
            anchors.fill: parent
            plugin: mapPlugin
            center: QtPositioning.coordinate(16.0471, 108.2068)
            zoomLevel: 14

            // Marker vị trí tìm kiếm (đỏ)
            MapQuickItem {
                id: searchResultMarker
                visible: false
                anchorPoint.x: 18
                anchorPoint.y: 44

                sourceItem: Column {
                    spacing: 2

                    Rectangle {
                        width: 32
                        height: 32
                        radius: 116
                        color: "transparent"
                        border.width: 0

                        Text {
                            anchors.centerIn: parent
                            text: "📍"
                            font.pixelSize: 32
                        }
                    }

                    Rectangle {
                        anchors.horizontalCenter: parent.horizontalCenter
                        width: Math.min(pinLabel.implicitWidth + 12, 160)
                        height: pinLabel.height + 6
                        radius: 6
                        color: "#1a1a2e"
                        border.color: "#FF4757"
                        border.width: 1

                        Text {
                            id: pinLabel
                            anchors.centerIn: parent
                            width: Math.min(implicitWidth, 148)
                            text: searchField.text
                            color: "#ffffff"
                            font.pixelSize: 10
                            elide: Text.ElideRight
                        }
                    }
                }
            }

            // Marker vị trí của tôi (xanh)
            MapQuickItem {
                id: myLocationMarker
                visible: false
                anchorPoint.x: 16
                anchorPoint.y: 16

                sourceItem: Item {
                    width: 32
                    height: 32

                    // Vòng ngoài pulse
                    Rectangle {
                        id: pulseRing
                        anchors.centerIn: parent
                        width: 32
                        height: 32
                        radius: 16
                        color: "#334A90E2"
                        border.color: "#4A90E2"
                        border.width: 1

                        SequentialAnimation on scale {
                            running: true
                            loops: Animation.Infinite
                            NumberAnimation { to: 1.6; duration: 1000; easing.type: Easing.OutQuad }
                            NumberAnimation { to: 1.0; duration: 1000; easing.type: Easing.InQuad }
                        }

                        SequentialAnimation on opacity {
                            running: true
                            loops: Animation.Infinite
                            NumberAnimation { to: 0.0; duration: 1000 }
                            NumberAnimation { to: 1.0; duration: 1000 }
                        }
                    }

                    // Chấm trong
                    Rectangle {
                        anchors.centerIn: parent
                        width: 16
                        height: 16
                        radius: 8
                        color: "#4A90E2"
                        border.color: "#ffffff"
                        border.width: 2
                    }
                }
            }

            // ─── Pan ───
            MouseArea {
                anchors.fill: parent
                acceptedButtons: Qt.LeftButton

                property real lastX: -1
                property real lastY: -1

                onPressed: (mouse) => {
                    lastX = mouse.x
                    lastY = mouse.y
                    suggestionsPopup.visible = false
                }

                onPositionChanged: (mouse) => {
                    if (lastX < 0) return
                    var dx = mouse.x - lastX
                    var dy = mouse.y - lastY
                    map.center = map.toCoordinate(Qt.point(map.width/2 - dx, map.height/2 - dy))
                    lastX = mouse.x
                    lastY = mouse.y
                }

                onReleased: { lastX = -1; lastY = -1 }

                onWheel: (wheel) => {
                    map.zoomLevel = wheel.angleDelta.y > 0
                        ? Math.min(map.zoomLevel + 0.5, 20)
                        : Math.max(map.zoomLevel - 0.5, 1)
                }
            }

            // ─── Pinch zoom ───
            PinchArea {
                anchors.fill: parent
                property real startZoom: map.zoomLevel

                onPinchStarted: startZoom = map.zoomLevel
                onPinchUpdated: (pinch) => {
                    map.zoomLevel = Math.min(Math.max(startZoom + Math.log2(pinch.scale), 1), 20)
                }
            }
        }

        Rectangle {
            x: 32
            y: 16
            width: 16
            height: 16
            color: "#00ffffff"

            Rectangle {
                id: maskRect
                anchors.fill: parent
                radius: width / 2
                visible: false
            }

            OpacityMask {
                anchors.fill: parent
                source: Image {
                    anchors.fill: parent
                    source: "qrc:/assets/icons/user.png"
                    fillMode: Image.PreserveAspectCrop
                }
                maskSource: maskRect
            }
        }

        // ─── Search bar ───
        Item {
            id: searchContainer
            x: 72
            y: 16
            width: 256
            height: 32

            Rectangle {
                anchors.fill: parent
                radius: height / 2
                color: "#111111"
                opacity: 0.9
            }

            Image {
                id: loupe
                x: 8
                anchors.verticalCenter: parent.verticalCenter
                width: 16
                height: 16
                source: "qrc:/assets/icons/loupe.png"
                fillMode: Image.PreserveAspectFit
            }

            TextField {
                id: searchField
                anchors.fill: parent
                anchors.leftMargin: 32
                anchors.rightMargin: searchField.text.length > 0 ? 30 : 8
                placeholderText: "Tìm kiếm địa điểm..."
                color: "white"
                font.pixelSize: 13
                placeholderTextColor: "#888888"
                background: null

                onTextChanged: {
                    searchDebounce.restart()
                    if (text.trim() === "") {
                        suggestionsPopup.visible = false
                        suggestionList.clear()
                        searchResultMarker.visible = false
                        distanceBar.visible = false
                    }
                }

                onAccepted: {
                    if (suggestionList.count > 0)
                        backgroundImage.selectSuggestion(0)
                }
            }

            // Nút xóa
            Rectangle {
                anchors.right: parent.right
                anchors.rightMargin: 8
                anchors.verticalCenter: parent.verticalCenter
                width: 16
                height: 16
                radius: 8
                color: "#666666"
                visible: searchField.text.length > 0

                Text {
                    anchors.centerIn: parent
                    text: "✕"
                    color: "#ffffff"
                    font.pixelSize: 8
                    font.bold: true
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: {
                        searchField.text = ""
                        suggestionsPopup.visible = false
                        searchResultMarker.visible = false
                        distanceBar.visible = false
                        suggestionList.clear()
                    }
                }
            }

            // Debounce
            Timer {
                id: searchDebounce
                interval: 400
                repeat: false
                onTriggered: {
                    if (searchField.text.trim().length >= 2) {
                        geocodeModel.query = searchField.text.trim()
                        geocodeModel.update()
                    }
                }
            }

            // Dropdown gợi ý
            Rectangle {
                id: suggestionsPopup
                x: 0
                y: parent.height + 6
                width: parent.width
                height: Math.min(suggestionList.count * 44, 220)
                color: "#1C1F26"
                radius: 12
                visible: false
                z: 100
                clip: true
                border.color: "#3A3E45"
                border.width: 1

                ListView {
                    id: suggestionListView
                    anchors.fill: parent
                    anchors.margins: 4
                    model: suggestionList
                    clip: true
                    spacing: 2

                    delegate: Rectangle {
                        width: suggestionListView.width
                        height: 40
                        radius: 8
                        color: delegateMouse.containsMouse ? "#2E3240" : "transparent"

                        Row {
                            anchors.fill: parent
                            anchors.leftMargin: 10
                            anchors.rightMargin: 10
                            spacing: 8

                            Text {
                                anchors.verticalCenter: parent.verticalCenter
                                text: "📍"
                                font.pixelSize: 13
                            }

                            Text {
                                anchors.verticalCenter: parent.verticalCenter
                                width: parent.width - 36
                                text: model.displayName
                                color: "#ffffff"
                                font.pixelSize: 12
                                elide: Text.ElideRight
                            }
                        }

                        MouseArea {
                            id: delegateMouse
                            anchors.fill: parent
                            hoverEnabled: true
                            onClicked: backgroundImage.selectSuggestion(index)
                        }
                    }
                }
            }
        }

        // ─── WiFi ───
        Item {
            x: 512
            y: 16
            width: 16
            height: 16

            Image {
                id: wifi
                anchors.fill: parent
                source: "qrc:/assets/icons/wifi.png"
                fillMode: Image.PreserveAspectFit
                opacity: wifiConnected ? 1.0 : 0.3
            }

            MouseArea {
                id: wifiHover
                anchors.fill: parent
                hoverEnabled: true
            }

            ToolTip {
                visible: wifiHover.containsMouse
                text: wifiConnected ? "Đã kết nối" : "Mất kết nối"
            }
        }

        Text {
            id: temperature
            x: 580
            y: 16
            color: "#ffffff"
            text: "67°C"
            font.pixelSize: 16
        }

        Text {
            id: clockText
            x: 644
            y: 16
            color: "#ffffff"
            text: "--:--"
            font.pixelSize: 16
        }

        Timer {
            interval: 1000
            running: true
            repeat: true
            onTriggered: clockText.text = Qt.formatTime(new Date(), "hh:mm")
        }

        // ─── rectangle — Home ───
        Rectangle {
            id: rectangle
            x: 640
            y: 272
            width: 32
            height: 32
            color: "#24272C"
            radius: 8
            border.color: "transparent"

            Image {
                x: 8
                y: 8
                width: 16
                height: 16
                id: center_map
                source: "qrc:/assets/icons/home.png"
                fillMode: Image.PreserveAspectFit
            }

            MouseArea {
                anchors.fill: parent
                onClicked: {
                    map.center = QtPositioning.coordinate(16.0471, 108.2068)
                    map.zoomLevel = 14
                }
            }
        }

        // ─── rectangle2 — Zoom In ───
        Rectangle {
            id: rectangle2
            x: 640
            y: 320
            width: 32
            height: 32
            color: "#24272C"
            radius: 8
            border.color: "transparent"

            Text {
                anchors.centerIn: parent
                text: "+"
                color: "#ffffff"
                font.pixelSize: 16
                font.bold: true
            }

            MouseArea {
                anchors.fill: parent
                onClicked: map.zoomLevel = Math.min(map.zoomLevel + 1, 20)
            }
        }

        // ─── rectangle3 — Zoom Out ───
        Rectangle {
            id: rectangle3
            x: 640
            y: 368
            width: 32
            height: 32
            color: "#24272C"
            radius: 8
            border.color: "transparent"

            Text {
                anchors.centerIn: parent
                text: "−"
                color: "#ffffff"
                font.pixelSize: 16
                font.bold: true
            }

            MouseArea {
                anchors.fill: parent
                onClicked: map.zoomLevel = Math.max(map.zoomLevel - 1, 1)
            }
        }

        // ─── Distance bar ───
        Rectangle {
            id: distanceBar
            x: 32
            y: 380
            width: 200
            height: 36
            radius: 18
            color: "#1C1F26"
            border.color: "#4A90E2"
            border.width: 1
            visible: false
            z: 10

            Row {
                anchors.centerIn: parent
                spacing: 8

                Text {
                    anchors.verticalCenter: parent.verticalCenter
                    text: "Khoảng cách:"
                    color: "#aaaaaa"
                    font.pixelSize: 12
                }

                Text {
                    id: distanceText
                    anchors.verticalCenter: parent.verticalCenter
                    text: "--"
                    color: "#4A90E2"
                    font.pixelSize: 13
                    font.bold: true
                }
            }
        }

        // ─── Bottom bar ───
        Rectangle {
            id: rectangle5
            x: 288
            y: 400
            width: 128
            height: 16
            color: "#3A3E45"
            radius: 16
            bottomRightRadius: 0
            bottomLeftRadius: 0
            border.color: "transparent"
        }

        Rectangle {
            id: rectangle4
            x: 32
            y: 416
            width: 640
            height: 32
            color: "#3A3E45"
            radius: 16
            bottomRightRadius: 0
            bottomLeftRadius: 0
            border.color: "transparent"
        }

        // ─── Shadows ───
        MultiEffect { anchors.fill: rectangle;  source: rectangle;  shadowEnabled: true; shadowColor: "#ffffff"; shadowOpacity: 0.1; shadowBlur: 1; shadowHorizontalOffset: -16; shadowVerticalOffset: -16 }
        MultiEffect { anchors.fill: rectangle;  source: rectangle;  shadowEnabled: true; shadowColor: "#000000"; shadowOpacity: 0.4; shadowBlur: 1; shadowHorizontalOffset: 16;  shadowVerticalOffset: 16  }
        MultiEffect { anchors.fill: rectangle1; source: rectangle1; shadowEnabled: true; shadowColor: "#ffffff"; shadowOpacity: 0.1; shadowBlur: 1; shadowHorizontalOffset: -16; shadowVerticalOffset: -16 }
        MultiEffect { anchors.fill: rectangle1; source: rectangle1; shadowEnabled: true; shadowColor: "#000000"; shadowOpacity: 0.4; shadowBlur: 1; shadowHorizontalOffset: 16;  shadowVerticalOffset: 16  }
        MultiEffect { anchors.fill: rectangle2; source: rectangle2; shadowEnabled: true; shadowColor: "#ffffff"; shadowOpacity: 0.1; shadowBlur: 1; shadowHorizontalOffset: -16; shadowVerticalOffset: -16 }
        MultiEffect { anchors.fill: rectangle2; source: rectangle2; shadowEnabled: true; shadowColor: "#000000"; shadowOpacity: 0.4; shadowBlur: 1; shadowHorizontalOffset: 16;  shadowVerticalOffset: 16  }
        MultiEffect { anchors.fill: rectangle3; source: rectangle3; shadowEnabled: true; shadowColor: "#ffffff"; shadowOpacity: 0.1; shadowBlur: 1; shadowHorizontalOffset: -16; shadowVerticalOffset: -16 }
        MultiEffect { anchors.fill: rectangle3; source: rectangle3; shadowEnabled: true; shadowColor: "#000000"; shadowOpacity: 0.4; shadowBlur: 1; shadowHorizontalOffset: 16;  shadowVerticalOffset: 16  }
    }
}