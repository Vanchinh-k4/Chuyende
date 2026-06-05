import QtQuick 2.15
import QtQuick.Window 2.15
import "../Common"
import "."

Window {
    id: hmiWindow
    width:  900
    height: 540
    minimumWidth:  900
    minimumHeight: 540
    visible: true
    title: "CarDashboard_CK — HMI"

    property var backend: null

    // ── State quản lý panel trái ─────────────────────────────────────────────
    property string leftPanelMode: ""  // "" | "missedCalls" | "messages"

    // ── Nền toàn màn hình ────────────────────────────────────────────────────
    Rectangle {
        anchors.fill: parent
        gradient: Gradient {
            orientation: Gradient.Vertical
            GradientStop { position: 0.0; color: "#060b14" }
            GradientStop { position: 1.0; color: "#0a1020" }
        }
    }

    // ═══════════════════════════════════════════════════════════════════════
    //  STATUS BAR TRÊN CÙNG
    // ═══════════════════════════════════════════════════════════════════════
    Rectangle {
        id: statusBar
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.right: parent.right
        height: 36
        color: Qt.rgba(0, 0, 0, 0.6)
        z: 10

        // Thời gian
        Text {
            id: hmiClock
            anchors.centerIn: parent
            color: "#ffffff"
            font.pixelSize: 16
            font.bold: true
            text: Qt.formatDateTime(new Date(), "hh:mm")

            Timer {
                interval: 1000; repeat: true; running: true
                onTriggered: hmiClock.text = Qt.formatDateTime(new Date(), "hh:mm")
            }
        }

        // Signal dots
        Row {
            anchors.left: parent.left; anchors.leftMargin: 16
            anchors.verticalCenter: parent.verticalCenter
            spacing: 3
            Repeater {
                model: 5
                Rectangle {
                    required property int index
                    width: 5; height: 10 + index * 3
                    radius: 1
                    color: index < 4 ? "#ffffff" : "#444455"
                    anchors.bottom: parent ? parent.bottom : undefined
                }
            }
        }
        Text {
            x: 50
            anchors.verticalCenter: parent.verticalCenter
            text: "LTE"
            color: "#ffffff"
            font.pixelSize: 11
            font.bold: true
        }

        // LED indicators + temp (góc phải)
        Row {
            anchors.right: parent.right; anchors.rightMargin: 16
            anchors.verticalCenter: parent.verticalCenter
            spacing: 10

            // LED cuộc gọi
            Row {
                spacing: 4
                anchors.verticalCenter: parent.verticalCenter
                QLedIndicator {
                    ledSize: 10
                    active: backend ? (backend.callLedActive || backend.callActive) : false
                    activeColor: "#2ecc71"
                    anchors.verticalCenter: parent.verticalCenter
                }
                Text { text: "CALL"; color: "#8888aa"; font.pixelSize: 10 }
            }

            // LED tin nhắn
            Row {
                spacing: 4
                anchors.verticalCenter: parent.verticalCenter
                QLedIndicator {
                    ledSize: 10
                    active: backend ? backend.msgLedActive : false
                    activeColor: "#4488ff"
                    anchors.verticalCenter: parent.verticalCenter
                }
                Text { text: "MSG"; color: "#8888aa"; font.pixelSize: 10 }
            }

            Text {
                text: "26°C  ☁"
                color: "#aaaacc"
                font.pixelSize: 12
                anchors.verticalCenter: parent.verticalCenter
            }
        }
    }

    // ═══════════════════════════════════════════════════════════════════════
    //  SIDEBAR TRÁI (App Navigation)
    // ═══════════════════════════════════════════════════════════════════════
    Rectangle {
        id: sidebar
        anchors.top: statusBar.bottom
        anchors.left: parent.left
        anchors.bottom: parent.bottom
        width: 72
        color: Qt.rgba(0, 0, 0, 0.5)
        z: 5

        Rectangle {
            anchors.right: parent.right
            anchors.top: parent.top; anchors.bottom: parent.bottom
            width: 1
            color: Qt.rgba(1,1,1,0.08)
        }

        Column {
            anchors.fill: parent
            anchors.topMargin: 12
            spacing: 0

            // HOME
            HMISideButton {
                icon: "🏠"; label: "HOME"
                onBtnClicked: hmiWindow.leftPanelMode = ""
            }
            // BACK
            HMISideButton {
                icon: "←"; label: "BACK"
                onBtnClicked: hmiWindow.leftPanelMode = ""
            }

            Rectangle { width: parent.width; height: 1; color: Qt.rgba(1,1,1,0.08) }

            // VOL
            HMISideButton { icon: "🔊"; label: "VOL" }
            HMISideButton { icon: "☀"; label: "BRT" }
            HMISideButton { icon: "🌙"; label: "DIM" }

            Rectangle { width: parent.width; height: 1; color: Qt.rgba(1,1,1,0.08) }

            // ── NÚT PHONE với badge cuộc gọi nhỡ ───────────────────────────
            Item {
                width: parent.width; height: 70

                Rectangle {
                    anchors.fill: parent
                    color: hmiWindow.leftPanelMode === "missedCalls"
                           ? Qt.rgba(0.1, 0.9, 0.5, 0.15)
                           : (phoneMA.containsMouse ? Qt.rgba(1,1,1,0.07) : "transparent")
                    Behavior on color { ColorAnimation { duration: 150 } }
                }

                Column {
                    anchors.centerIn: parent
                    spacing: 2

                    Item {
                        width: 36; height: 36
                        anchors.horizontalCenter: parent.horizontalCenter

                        Text {
                            anchors.centerIn: parent
                            text: "📞"
                            font.pixelSize: 22
                        }

                        // Badge cuộc gọi nhỡ
                        QBadge {
                            anchors.top: parent.top; anchors.right: parent.right
                            anchors.topMargin: -4; anchors.rightMargin: -6
                            count: backend ? backend.missedCallCount : 0
                        }
                    }
                    Text {
                        anchors.horizontalCenter: parent.horizontalCenter
                        text: "Phone"
                        color: "#aaaacc"
                        font.pixelSize: 10
                    }
                }

                MouseArea {
                    id: phoneMA
                    anchors.fill: parent
                    hoverEnabled: true
                    onClicked: hmiWindow.leftPanelMode = (hmiWindow.leftPanelMode === "missedCalls" ? "" : "missedCalls")
                }
            }

            // ── NÚT MESSAGES với badge ────────────────────────────────────
            Item {
                width: parent.width; height: 70

                Rectangle {
                    anchors.fill: parent
                    color: hmiWindow.leftPanelMode === "messages"
                           ? Qt.rgba(0.1, 0.5, 1, 0.15)
                           : (msgMA.containsMouse ? Qt.rgba(1,1,1,0.07) : "transparent")
                    Behavior on color { ColorAnimation { duration: 150 } }
                }

                Column {
                    anchors.centerIn: parent
                    spacing: 2

                    Item {
                        width: 36; height: 36
                        anchors.horizontalCenter: parent.horizontalCenter

                        Text {
                            anchors.centerIn: parent
                            text: "💬"
                            font.pixelSize: 22
                        }

                        // Badge tin nhắn chưa đọc
                        QBadge {
                            anchors.top: parent.top; anchors.right: parent.right
                            anchors.topMargin: -4; anchors.rightMargin: -6
                            count: backend ? backend.unreadMsgCount : 0
                        }
                    }
                    Text {
                        anchors.horizontalCenter: parent.horizontalCenter
                        text: "Msgs"
                        color: "#aaaacc"
                        font.pixelSize: 10
                    }
                }

                MouseArea {
                    id: msgMA
                    anchors.fill: parent
                    hoverEnabled: true
                    onClicked: {
                        hmiWindow.leftPanelMode = (hmiWindow.leftPanelMode === "messages" ? "" : "messages")
                    }
                }
            }
        }
    }

    // ═══════════════════════════════════════════════════════════════════════
    //  PANEL TRÁI MỞ RỘNG: Danh sách cuộc gọi nhỡ / tin nhắn
    // ═══════════════════════════════════════════════════════════════════════
    Rectangle {
        id: leftPanel
        anchors.top: statusBar.bottom
        anchors.left: sidebar.right
        anchors.bottom: parent.bottom
        width: hmiWindow.leftPanelMode !== "" ? 280 : 0
        clip: true
        color: "#08111e"
        z: 4

        Behavior on width { NumberAnimation { duration: 280; easing.type: Easing.OutCubic } }

        Rectangle {
            anchors.right: parent.right
            anchors.top: parent.top; anchors.bottom: parent.bottom
            width: 1
            color: Qt.rgba(1,1,1,0.1)
        }

        // ── MISSED CALLS LIST ────────────────────────────────────────────────
        Item {
            anchors.fill: parent
            visible: hmiWindow.leftPanelMode === "missedCalls"

            Column {
                anchors.fill: parent

                // Header
                Rectangle {
                    width: parent.width; height: 48
                    color: Qt.rgba(0.1, 0.9, 0.5, 0.08)
                    border.color: Qt.rgba(0.1, 0.9, 0.5, 0.2)
                    border.width: 0

                    Row {
                        anchors { left: parent.left; leftMargin: 16; verticalCenter: parent.verticalCenter }
                        spacing: 8
                        Text { text: "📞"; font.pixelSize: 18 }
                        Text {
                            text: "Cuộc gọi nhỡ"
                            color: "#2ecc71"; font.pixelSize: 14; font.bold: true
                        }
                    }

                    // Clear all button
                    Item {
                        anchors.right: parent.right; anchors.rightMargin: 12
                        anchors.verticalCenter: parent.verticalCenter
                        width: 75; height: 28

                        Rectangle {
                            anchors.fill: parent; radius: 6
                            color: clearMA.pressed ? "#1e5c3a" : "#0d3a22"
                            border.color: "#2ecc71"; border.width: 1
                        }
                        Text {
                            anchors.centerIn: parent
                            text: "Xóa tất cả"
                            color: "#2ecc71"; font.pixelSize: 11
                        }
                        MouseArea {
                            id: clearMA
                            anchors.fill: parent
                            onClicked: if (backend) backend.clearMissedCalls()
                        }
                    }
                }

                // Danh sách
                ListView {
                    width: parent.width
                    height: parent.height - 48
                    clip: true
                    model: backend ? backend.missedCallList : []

                    delegate: Rectangle {
                        required property var modelData
                        required property int index
                        width: ListView.view.width; height: 64
                        color: delegateMA.containsMouse ? Qt.rgba(1,1,1,0.05) : "transparent"

                        Rectangle {
                            anchors.left: parent.left; anchors.right: parent.right
                            anchors.bottom: parent.bottom; height: 1
                            color: Qt.rgba(1,1,1,0.07)
                        }

                        Row {
                            anchors { left: parent.left; leftMargin: 16; verticalCenter: parent.verticalCenter }
                            spacing: 12

                            Rectangle {
                                width: 40; height: 40; radius: 20
                                color: "#1a2a1a"
                                border.color: "#e74c3c"; border.width: 1.5

                                Text {
                                    anchors.centerIn: parent
                                    text: modelData && modelData.name ? modelData.name[0].toUpperCase() : "?"
                                    color: "#ffffff"; font.pixelSize: 18; font.bold: true
                                }
                            }

                            Column {
                                spacing: 2; anchors.verticalCenter: parent.verticalCenter
                                Text {
                                    text: modelData ? modelData.name : ""
                                    color: "#ffffff"; font.pixelSize: 14; font.bold: true
                                }
                                Row {
                                    spacing: 6
                                    Text { text: "📵"; font.pixelSize: 11 }
                                    Text {
                                        text: modelData ? modelData.number : ""
                                        color: "#888899"; font.pixelSize: 12
                                    }
                                    Text {
                                        text: modelData ? modelData.time : ""
                                        color: "#555566"; font.pixelSize: 11
                                    }
                                }
                            }
                        }

                        // Xóa lẻ
                        MouseArea {
                            id: delCallMA
                            width: 32; height: 32
                            anchors.right: parent.right; anchors.rightMargin: 12
                            anchors.verticalCenter: parent.verticalCenter
                            hoverEnabled: true
                            onClicked: if (backend) backend.removeMissedCall(index)
                            
                            Rectangle {
                                anchors.fill: parent; radius: 16
                                color: delCallMA.containsMouse ? "#3a0d0d" : "transparent"
                                Text {
                                    anchors.centerIn: parent
                                    text: "✕"; color: delCallMA.containsMouse ? "#ff4444" : "#555566"
                                }
                            }
                        }

                        MouseArea { id: delegateMA; anchors.fill: parent; hoverEnabled: true; z: -1 }
                    }

                    // Empty state
                    Text {
                        visible: (backend ? backend.missedCallList.length : 0) === 0
                        anchors.centerIn: parent
                        text: "Không có cuộc gọi nhỡ"
                        color: "#444455"; font.pixelSize: 14
                    }
                }
            }
        }

        // ── MESSAGES LIST ────────────────────────────────────────────────────
        Item {
            anchors.fill: parent
            visible: hmiWindow.leftPanelMode === "messages"

            Column {
                anchors.fill: parent

                // Header
                Rectangle {
                    width: parent.width; height: 48
                    color: Qt.rgba(0.1, 0.5, 1, 0.08)

                    Row {
                        anchors { left: parent.left; leftMargin: 16; verticalCenter: parent.verticalCenter }
                        spacing: 8
                        Text { text: "💬"; font.pixelSize: 18 }
                        Text {
                            text: "Tin nhắn chưa đọc"
                            color: "#4488ff"; font.pixelSize: 14; font.bold: true
                        }
                    }

                    // Clear all button
                    Item {
                        anchors.right: parent.right; anchors.rightMargin: 12
                        anchors.verticalCenter: parent.verticalCenter
                        width: 75; height: 28

                        Rectangle {
                            anchors.fill: parent; radius: 6
                            color: clearMsgMA.pressed ? "#1a3a6c" : "#0d1a3a"
                            border.color: "#4488ff"; border.width: 1
                        }
                        Text {
                            anchors.centerIn: parent
                            text: "Xóa tất cả"
                            color: "#4488ff"; font.pixelSize: 11
                        }
                        MouseArea {
                            id: clearMsgMA
                            anchors.fill: parent
                            onClicked: if (backend) backend.markAllMessagesRead()
                        }
                    }
                }

                ListView {
                    width: parent.width
                    height: parent.height - 48
                    clip: true
                    model: backend ? backend.allMessages : []

                    delegate: Rectangle {
                        required property var modelData
                        required property int index
                        width: ListView.view.width; height: 68
                        color: delegateMsgMA.containsMouse ? Qt.rgba(1,1,1,0.05) : "transparent"

                        // Unread indicator
                        Rectangle {
                            anchors.left: parent.left
                            anchors.top: parent.top; anchors.bottom: parent.bottom
                            width: 3
                            color: modelData && !modelData.read ? "#4488ff" : "transparent"
                            radius: 1.5
                        }

                        Rectangle {
                            anchors.left: parent.left; anchors.right: parent.right
                            anchors.bottom: parent.bottom; height: 1
                            color: Qt.rgba(1,1,1,0.07)
                        }

                        Row {
                            anchors { left: parent.left; leftMargin: 14; right: parent.right; rightMargin: 12; verticalCenter: parent.verticalCenter }
                            spacing: 10

                            Rectangle {
                                width: 38; height: 38; radius: 19
                                color: "#0d1a2e"
                                border.color: "#4488ff"; border.width: 1

                                Text {
                                    anchors.centerIn: parent
                                    text: modelData && modelData.sender ? modelData.sender[0].toUpperCase() : "?"
                                    color: "#ffffff"; font.pixelSize: 16; font.bold: true
                                }
                            }

                            Column {
                                spacing: 3
                                width: parent.width - 60
                                anchors.verticalCenter: parent.verticalCenter

                                Row {
                                    spacing: 6
                                    Text {
                                        text: modelData ? modelData.sender : ""
                                        color: modelData && !modelData.read ? "#88aaff" : "#7788aa"
                                        font.pixelSize: 13; font.bold: !modelData.read
                                    }
                                    Text {
                                        text: modelData ? modelData.time : ""
                                        color: "#445566"; font.pixelSize: 11
                                        anchors.bottom: parent.bottom
                                    }
                                }
                                Text {
                                    text: modelData ? modelData.content : ""
                                    color: modelData && !modelData.read ? "#ccccdd" : "#666677"
                                    font.pixelSize: 12
                                    elide: Text.ElideRight
                                    width: parent.width
                                }
                            }
                        }

                        // Xóa lẻ
                        MouseArea {
                            id: delMsgMA
                            width: 32; height: 32
                            anchors.right: parent.right; anchors.rightMargin: 12
                            anchors.verticalCenter: parent.verticalCenter
                            hoverEnabled: true
                            onClicked: if (backend) backend.removeMessage(index)
                            
                            Rectangle {
                                anchors.fill: parent; radius: 16
                                color: delMsgMA.containsMouse ? "#3a0d0d" : "transparent"
                                Text {
                                    anchors.centerIn: parent
                                    text: "✕"; color: delMsgMA.containsMouse ? "#ff4444" : "#555566"
                                }
                            }
                        }

                        MouseArea { id: delegateMsgMA; anchors.fill: parent; hoverEnabled: true; z: -1 }
                    }

                    Text {
                        visible: (backend ? backend.allMessages.length : 0) === 0
                        anchors.centerIn: parent
                        text: "Không có tin nhắn"
                        color: "#444455"; font.pixelSize: 14
                    }
                }
            }
        }
    }

    // ═══════════════════════════════════════════════════════════════════════
    //  NỘI DUNG CHÍNH: App Grid
    // ═══════════════════════════════════════════════════════════════════════
    Item {
        id: mainContent
        anchors.top: statusBar.bottom
        anchors.left: leftPanel.right
        anchors.right: parent.right
        anchors.bottom: controlBar.top

        // App grid
        Grid {
            id: appGrid
            anchors.centerIn: parent
            columns: 4
            spacing: 16
            rowSpacing: 16

            property var apps: [
                { icon: "🗺",   name: "Maps"        },
                { icon: "📞",   name: "Phone"       },
                { icon: "📻",   name: "FM Radio"    },
                { icon: "💬",   name: "Messages"    },
                { icon: "🎵",   name: "Music"       },
                { icon: "⚙",   name: "Settings"    },
                { icon: "🚗",   name: "CarPlay"     },
                { icon: "🤖",   name: "Android Auto"}
            ]

            Repeater {
                model: appGrid.apps

                delegate: Item {
                    required property var modelData
                    width: 110; height: 100

                    Rectangle {
                        id: appTile
                        anchors.fill: parent
                        radius: 16
                        color: "#0d1a2e"
                        border.color: Qt.rgba(1,1,1,0.1)
                        border.width: 1

                        gradient: Gradient {
                            orientation: Gradient.Vertical
                            GradientStop { position: 0.0; color: "#111f33" }
                            GradientStop { position: 1.0; color: "#0a1420" }
                        }

                        Behavior on scale { NumberAnimation { duration: 120; easing.type: Easing.OutBack } }

                        Column {
                            anchors.centerIn: parent
                            spacing: 8

                            Text {
                                anchors.horizontalCenter: parent.horizontalCenter
                                text: modelData.icon
                                font.pixelSize: 32
                            }
                            Text {
                                anchors.horizontalCenter: parent.horizontalCenter
                                text: modelData.name
                                color: "#ccddee"
                                font.pixelSize: 11
                                font.bold: true
                            }
                        }
                    }

                    MouseArea {
                        anchors.fill: parent
                        hoverEnabled: true
                        onEntered: appTile.scale = 1.05
                        onExited:  appTile.scale = 1.0
                        onPressed: appTile.scale = 0.95
                        onReleased: appTile.scale = 1.0
                    }
                }
            }
        }
    }

    // ═══════════════════════════════════════════════════════════════════════
    //  CONTROL BAR: Nút giả lập Call và Message
    // ═══════════════════════════════════════════════════════════════════════
    Rectangle {
        id: controlBar
        anchors.left: sidebar.right
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        height: 70
        color: Qt.rgba(0,0,0,0.6)
        z: 10

        Rectangle {
            anchors.top: parent.top
            anchors.left: parent.left; anchors.right: parent.right
            height: 1; color: Qt.rgba(1,1,1,0.08)
        }

        Text {
            anchors.left: parent.left; anchors.leftMargin: 16
            anchors.verticalCenter: parent.verticalCenter
            text: "Giả lập:"
            color: "#888899"; font.pixelSize: 12
        }

        Row {
            anchors.centerIn: parent
            spacing: 12

            // Simulate incoming call
            QButton {
                text: "📞 Cuộc gọi đến"
                width: 160; height: 44; fontSize: 13
                colorNormal: "#0d3a22"
                colorPressed: "#1e5c3a"
                onClicked: {
                    var names   = ["Nguyễn Văn A", "Trần Thị B", "Lê Văn C", "Alice"]
                    var numbers = ["0912 345 678",  "0988 765 432", "0977 111 222", "+1 415 555"]
                    var r = Math.floor(Math.random() * names.length)
                    if (backend) backend.simulateIncomingCall(names[r], numbers[r])
                }
            }

            // Simulate message
            QButton {
                text: "💬 Tin nhắn đến"
                width: 155; height: 44; fontSize: 13
                colorNormal: "#0d1e3a"
                colorPressed: "#1a3060"
                onClicked: {
                    var senders  = ["Nam",      "Hoa",          "Boss",         "Linh"]
                    var contents = ["Bạn đến chưa?", "Họp lúc 2h nhé!", "Report ngay!", "OK rồi 👍"]
                    var r = Math.floor(Math.random() * senders.length)
                    if (backend) backend.simulateMessage(senders[r], contents[r])
                }
            }

            Rectangle { width: 1; height: 44; color: Qt.rgba(1,1,1,0.15) }

            // End call (nếu đang trong cuộc gọi)
            QButton {
                visible: backend && backend.callActive
                text: "📵 Kết thúc call"
                width: 155; height: 44; fontSize: 13
                colorNormal: "#3a0d0d"
                colorPressed: "#5c1e1e"
                onClicked: if (backend) backend.endCall()
            }
        }
    }

    // ═══════════════════════════════════════════════════════════════════════
    //  OVERLAY LAYERS
    // ═══════════════════════════════════════════════════════════════════════

    // Popup cuộc gọi đến
    CallPopup {
        backend: hmiWindow.backend
    }

    // Màn hình đang trong cuộc gọi
    ActiveCallOverlay {
        backend: hmiWindow.backend
    }

    // Stack popup tin nhắn (góc phải dưới, trên control bar)
    Item {
        anchors.top: statusBar.bottom
        anchors.left: sidebar.right
        anchors.right: parent.right
        anchors.bottom: controlBar.top
        z: 75

        MessagePopupStack {
            backend: hmiWindow.backend
            anchors.fill: parent
        }
    }
}
