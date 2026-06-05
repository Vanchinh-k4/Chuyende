import QtQuick 2.15
import QtQuick.Window 2.15
import "../Common"
import "."

Window {
    id: hmiWindow
    width:  900
    // height: 540
    // minimumWidth:  900
    // minimumHeight: 540
    // maximumWidth:  900
    // maximumHeight: 540

    height: 484
    minimumWidth:  900
    minimumHeight: 484
    maximumWidth:  900
    maximumHeight: 484

    visible: true
    title: "CarDashboard_CK — HMI"

    property var backend: null
    property string leftPanelMode: ""  // "" | "missedCalls" | "messages"

    // ============================================================
    // MỚI SỬA:
    // Màn hình chính của HMI.
    // ""          = màn app grid
    // "driveMode" = màn chọn chế độ lái
    // ============================================================
    property string mainPageMode: ""

    // ── THEME: Tối / Sáng ──────────────────────────────────────────
    property bool darkMode: true
    readonly property var theme: darkMode ? {
        bgTop: "#080c18", bgMid: "#0c1128", bgBot: "#07090f",
        accent: "#5b8dee",
        tile: "#0e1525",  tileHover: "#151e35",
        panel: "#090d1c", sidebar: "#050812",
        tileName: "#8fa4bb",      tileNameHover: "#ffffff",
        separatorColor: Qt.rgba(1,1,1,0.06), sbDivider: Qt.rgba(1,1,1,0.10)
    } : {
        bgTop: "#f0f4fc", bgMid: "#f8faff", bgBot: "#e8eef8",
        accent: "#4a5ae0",
        tile: "#ffffff",  tileHover: "#f0f6ff",
        panel: "#e4ecf8", sidebar: "#eef4ff",
        tileName: "#5a7090",      tileNameHover: "#0d1520",
        separatorColor: Qt.rgba(0,0,0,0.07), sbDivider: Qt.rgba(0,0,0,0.08)
    }

    // ── NỀN ẢNH: GIỮ STYLE DARK CHO CẢ DARK/LIGHT MODE ─────────────
    Item {
        anchors.fill: parent

        Rectangle {
            anchors.fill: parent
            gradient: Gradient {
                orientation: Gradient.Vertical
                GradientStop { position: 0.0; color: "#080c18" }
                GradientStop { position: 0.6; color: "#0c1128" }
                GradientStop { position: 1.0; color: "#07090f" }
            }
        }

        Image {
            anchors.fill: parent
            source: "qrc:/img_Lab05/VN.png"
            fillMode: Image.PreserveAspectCrop
            smooth: true

            // Luôn giữ ảnh nền rõ như dark mode
            opacity: 0.78
        }

        // Luôn phủ tối nhẹ để nền không bị cháy khi đổi sang giao diện trắng
        Rectangle {
            anchors.fill: parent
            color: Qt.rgba(0, 0, 0, 0.22)
        }

        // Vùng dưới giữ tối để control bar và app grid dễ đọc
        Rectangle {
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.bottom: parent.bottom
            height: 96
            gradient: Gradient {
                orientation: Gradient.Vertical
                GradientStop { position: 0.0; color: "transparent" }
                GradientStop { position: 1.0; color: Qt.rgba(0, 0, 0, 0.55) }
            }
        }
    }

    // ── STATUS BAR ─────────────────────────────────────────────────
    Rectangle {
        id: statusBar
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.right: parent.right
        height: 32
        color: "transparent"
        z: 10

        Rectangle {
            anchors.fill: parent
            gradient: Gradient {
                orientation: Gradient.Horizontal
                GradientStop { position: 0.0; color: hmiWindow.darkMode ? "#050812" : "#e4ecf8" }
                GradientStop { position: 1.0; color: hmiWindow.darkMode ? "#080d20" : "#eef4ff" }
            }
            opacity: 0.96
        }

        Rectangle {
            anchors.bottom: parent.bottom
            anchors.left: parent.left
            anchors.right: parent.right
            height: 1
            color: hmiWindow.darkMode ? Qt.rgba(1,1,1,0.10) : Qt.rgba(0,0,0,0.08)
        }

        Row {
            anchors.left: parent.left
            anchors.leftMargin: 14
            anchors.verticalCenter: parent.verticalCenter
            spacing: 5

            Row {
                spacing: 2
                anchors.verticalCenter: parent.verticalCenter

                Repeater {
                    model: 4
                    Rectangle {
                        required property int index
                        width: 3
                        height: 6 + index * 3
                        radius: 1
                        color: index < 3
                               ? (hmiWindow.darkMode ? "#90bce0" : "#4a7aa0")
                               : (hmiWindow.darkMode ? "#2a3a4a" : "#b0c8de")
                        anchors.bottom: parent ? parent.bottom : undefined
                    }
                }
            }

            Text {
                text: "4G"
                color: hmiWindow.darkMode ? "#90bce0" : "#4a7aa0"
                font.pixelSize: 9
                font.bold: true
                font.letterSpacing: 0.5
                font.family: "Ubuntu"
                anchors.verticalCenter: parent.verticalCenter
            }
        }

        Text {
            id: hmiClock
            anchors.centerIn: parent
            color: hmiWindow.darkMode ? "#ffffff" : "#0d1520"
            font.pixelSize: 14
            font.family: "Ubuntu"
            font.weight: Font.Medium
            text: Qt.formatDateTime(new Date(), "hh:mm")

            Timer {
                interval: 1000
                repeat: true
                running: true
                onTriggered: hmiClock.text = Qt.formatDateTime(new Date(), "hh:mm")
            }
        }

        Row {
            anchors.right: parent.right
            anchors.rightMargin: 14
            anchors.verticalCenter: parent.verticalCenter
            spacing: 12

            Row {
                spacing: 5
                anchors.verticalCenter: parent.verticalCenter

                QLedIndicator {
                    ledSize: 8
                    active: backend ? (backend.callLedActive || backend.callActive) : false
                    activeColor: "#48bb78"
                    anchors.verticalCenter: parent.verticalCenter
                }

                Text {
                    text: "CALL"
                    color: hmiWindow.darkMode ? "#c0ccd8" : "#2a3a50"
                    font.pixelSize: 9
                    font.letterSpacing: 0.5
                    font.family: "Ubuntu"
                }
            }

            Row {
                spacing: 5
                anchors.verticalCenter: parent.verticalCenter

                QLedIndicator {
                    ledSize: 8
                    active: backend ? backend.msgLedActive : false
                    activeColor: "#818cf8"
                    anchors.verticalCenter: parent.verticalCenter
                }

                Text {
                    text: "MSG"
                    color: hmiWindow.darkMode ? "#c0ccd8" : "#2a3a50"
                    font.pixelSize: 9
                    font.letterSpacing: 0.5
                    font.family: "Ubuntu"
                }
            }

            Text {
                text: "26°  ☁"
                color: hmiWindow.darkMode ? "#c0ccd8" : "#2a3a50"
                font.pixelSize: 11
                font.family: "Ubuntu"
                anchors.verticalCenter: parent.verticalCenter
            }
        }
    }

    // ── SIDEBAR TRÁI ───────────────────────────────────────────────
    Rectangle {
        id: sidebar
        anchors.top: statusBar.bottom
        anchors.left: parent.left
        anchors.bottom: parent.bottom
        width: 60
        color: hmiWindow.darkMode ? "#050812" : "#eef4ff"
        z: 5

        Rectangle {
            anchors.right: parent.right
            anchors.top: parent.top
            anchors.bottom: parent.bottom
            width: 1
            color: hmiWindow.theme.sbDivider
        }

        Column {
            anchors.fill: parent
            anchors.topMargin: 8
            spacing: 0

            HMISideButton {
                icon: "⌂"
                label: "HOME"
                darkMode: hmiWindow.darkMode
                onBtnClicked: {
                    hmiWindow.leftPanelMode = ""
                    hmiWindow.mainPageMode = ""
                }
            }

            HMISideButton {
                icon: "←"
                label: "BACK"
                darkMode: hmiWindow.darkMode
                onBtnClicked: {
                    hmiWindow.leftPanelMode = ""
                    hmiWindow.mainPageMode = ""
                }
            }

            Rectangle {
                width: parent.width
                height: 1
                color: Qt.rgba(1,1,1,0.05)
            }

            HMISideButton {
                icon: "♪"
                label: "VOL"
                darkMode: hmiWindow.darkMode
            }

            HMISideButton {
                icon: "◑"
                label: "BRT"
                darkMode: hmiWindow.darkMode
                onBtnClicked: hmiWindow.darkMode = !hmiWindow.darkMode
            }

            Rectangle {
                width: parent.width
                height: 1
                color: Qt.rgba(1,1,1,0.05)
            }

            // Phone
            Item {
                width: parent.width
                height: 60

                Rectangle {
                    anchors.fill: parent
                    color: hmiWindow.leftPanelMode === "missedCalls"
                           ? Qt.rgba(0.28, 0.73, 0.47, 0.12)
                           : (phoneMA.containsMouse ? Qt.rgba(1,1,1,0.05) : "transparent")

                    Behavior on color {
                        ColorAnimation { duration: 120 }
                    }

                    Rectangle {
                        width: 2
                        height: 18
                        anchors.left: parent.left
                        anchors.verticalCenter: parent.verticalCenter
                        radius: 1
                        color: "#48bb78"
                        opacity: hmiWindow.leftPanelMode === "missedCalls" ? 1 : 0

                        Behavior on opacity {
                            NumberAnimation { duration: 120 }
                        }
                    }
                }

                Column {
                    anchors.centerIn: parent
                    spacing: 3

                    Item {
                        width: 28
                        height: 28
                        anchors.horizontalCenter: parent.horizontalCenter

                        Text {
                            anchors.centerIn: parent
                            text: "✆"
                            font.pixelSize: 18
                            color: hmiWindow.leftPanelMode === "missedCalls" ? "#68d391" : "#8ca0b8"

                            Behavior on color {
                                ColorAnimation { duration: 120 }
                            }
                        }

                        QBadge {
                            anchors.top: parent.top
                            anchors.right: parent.right
                            anchors.topMargin: -3
                            anchors.rightMargin: -5
                            count: backend ? backend.missedCallCount : 0
                        }
                    }

                    Text {
                        anchors.horizontalCenter: parent.horizontalCenter
                        text: "Phone"
                        color: "#566478"
                        font.pixelSize: 8
                        font.letterSpacing: 0.5
                    }
                }

                MouseArea {
                    id: phoneMA
                    anchors.fill: parent
                    hoverEnabled: true
                    onClicked: {
                        hmiWindow.mainPageMode = ""
                        hmiWindow.leftPanelMode = (hmiWindow.leftPanelMode === "missedCalls" ? "" : "missedCalls")
                    }
                }
            }

            // Messages
            Item {
                width: parent.width
                height: 60

                Rectangle {
                    anchors.fill: parent
                    color: hmiWindow.leftPanelMode === "messages"
                           ? Qt.rgba(0.36, 0.54, 0.93, 0.12)
                           : (msgMA.containsMouse ? Qt.rgba(1,1,1,0.05) : "transparent")

                    Behavior on color {
                        ColorAnimation { duration: 120 }
                    }

                    Rectangle {
                        width: 2
                        height: 18
                        anchors.left: parent.left
                        anchors.verticalCenter: parent.verticalCenter
                        radius: 1
                        color: "#5b8dee"
                        opacity: hmiWindow.leftPanelMode === "messages" ? 1 : 0

                        Behavior on opacity {
                            NumberAnimation { duration: 120 }
                        }
                    }
                }

                Column {
                    anchors.centerIn: parent
                    spacing: 3

                    Item {
                        width: 28
                        height: 28
                        anchors.horizontalCenter: parent.horizontalCenter

                        Text {
                            anchors.centerIn: parent
                            text: "✉"
                            font.pixelSize: 18
                            color: hmiWindow.leftPanelMode === "messages" ? hmiWindow.theme.accent : "#8ca0b8"

                            Behavior on color {
                                ColorAnimation { duration: 120 }
                            }
                        }

                        QBadge {
                            anchors.top: parent.top
                            anchors.right: parent.right
                            anchors.topMargin: -3
                            anchors.rightMargin: -5
                            count: backend ? backend.unreadMsgCount : 0
                        }
                    }

                    Text {
                        anchors.horizontalCenter: parent.horizontalCenter
                        text: "Msgs"
                        color: "#566478"
                        font.pixelSize: 8
                        font.letterSpacing: 0.5
                    }
                }

                MouseArea {
                    id: msgMA
                    anchors.fill: parent
                    hoverEnabled: true
                    onClicked: {
                        hmiWindow.mainPageMode = ""
                        hmiWindow.leftPanelMode = (hmiWindow.leftPanelMode === "messages" ? "" : "messages")
                    }
                }
            }
        }
    }

    // ── LEFT PANEL MỞ RỘNG ─────────────────────────────────────────
    Rectangle {
        id: leftPanel
        anchors.top: statusBar.bottom
        anchors.left: sidebar.right
        anchors.bottom: parent.bottom
        width: hmiWindow.leftPanelMode !== "" ? 270 : 0
        clip: true
        color: hmiWindow.darkMode ? "#090d1c" : "#e4ecf8"
        z: 4

        Behavior on color {
            ColorAnimation { duration: 300 }
        }

        Behavior on width {
            NumberAnimation { duration: 260; easing.type: Easing.OutCubic }
        }

        Rectangle {
            anchors.right: parent.right
            anchors.top: parent.top
            anchors.bottom: parent.bottom
            width: 1
            color: hmiWindow.darkMode ? Qt.rgba(1,1,1,0.07) : Qt.rgba(0,0,0,0.18)
        }

        // ── MISSED CALLS ──────────────────────────────────────────
        // ── PHONE: CONTACTS + CALL HISTORY ─────────────────────────
        Item {
            anchors.fill: parent
            visible: hmiWindow.leftPanelMode === "missedCalls"

            Column {
                anchors.fill: parent

                Rectangle {
                    width: parent.width
                    height: 44
                    color: "transparent"

                    Rectangle {
                        anchors.bottom: parent.bottom
                        width: parent.width
                        height: 1
                        color: hmiWindow.darkMode ? Qt.rgba(1,1,1,0.07) : Qt.rgba(0,0,0,0.18)
                    }

                    Row {
                        anchors.left: parent.left
                        anchors.leftMargin: 14
                        anchors.verticalCenter: parent.verticalCenter
                        spacing: 8

                        Text {
                            text: "✆"
                            font.pixelSize: 14
                            color: "#68d391"
                        }

                        Text {
                            text: "Điện thoại"
                            color: hmiWindow.darkMode ? "#ffffff" : "#0d1520"
                            font.pixelSize: 13
                            font.bold: false
                        }
                    }

                    Item {
                        anchors.right: parent.right
                        anchors.rightMargin: 10
                        anchors.verticalCenter: parent.verticalCenter
                        width: 60
                        height: 24

                        Rectangle {
                            anchors.fill: parent
                            radius: 5
                            color: clearMA.containsMouse
                                   ? (hmiWindow.darkMode ? Qt.rgba(1,1,1,0.07) : Qt.rgba(0,0,0,0.05))
                                   : "transparent"
                            border.color: hmiWindow.darkMode ? Qt.rgba(1,1,1,0.10) : Qt.rgba(0,0,0,0.25)
                            border.width: 1
                        }

                        Text {
                            anchors.centerIn: parent
                            text: "Xóa LS"
                            color: hmiWindow.darkMode ? "#c0d0e0" : "#1a2840"
                            font.pixelSize: 10
                        }

                        MouseArea {
                            id: clearMA
                            anchors.fill: parent
                            hoverEnabled: true
                            onClicked: if (backend) backend.clearCallHistory()
                        }
                    }
                }

                Rectangle {
                    width: parent.width
                    height: 26
                    color: "transparent"

                    Text {
                        anchors.left: parent.left
                        anchors.leftMargin: 14
                        anchors.verticalCenter: parent.verticalCenter
                        text: "DANH BẠ"
                        color: hmiWindow.darkMode ? "#6a8090" : "#4a5a70"
                        font.pixelSize: 10
                        font.bold: true
                        font.letterSpacing: 1.2
                    }
                }

                ListView {
                    width: parent.width
                    height: 138
                    clip: true
                    model: backend ? backend.contactList : []

                    delegate: Item {
                        required property var modelData
                        required property int index

                        width: ListView.view.width
                        height: 46

                        Rectangle {
                            anchors.fill: parent
                            color: contactMA.containsMouse
                                   ? (hmiWindow.darkMode ? Qt.rgba(0.28, 0.73, 0.47, 0.08) : Qt.rgba(0.2,0.6,0.35,0.08))
                                   : "transparent"
                        }

                        Row {
                            anchors.left: parent.left
                            anchors.leftMargin: 14
                            anchors.verticalCenter: parent.verticalCenter
                            spacing: 10

                            Rectangle {
                                width: 32
                                height: 32
                                radius: 16
                                color: hmiWindow.darkMode ? "#0d2218" : "#d4f0e4"
                                border.color: Qt.rgba(0.3,0.7,0.5,0.4)
                                border.width: 1

                                Text {
                                    anchors.centerIn: parent
                                    text: modelData && modelData.name ? modelData.name[0].toUpperCase() : "?"
                                    color: "#68d391"
                                    font.pixelSize: 13
                                    font.bold: true
                                }
                            }

                            Column {
                                anchors.verticalCenter: parent.verticalCenter
                                spacing: 1

                                Text {
                                    text: modelData ? modelData.name : ""
                                    color: hmiWindow.darkMode ? "#d8e8f8" : "#0d1520"
                                    font.pixelSize: 12
                                    font.bold: true
                                    font.family: "Ubuntu"
                                }

                                Text {
                                    text: modelData ? modelData.number : ""
                                    color: hmiWindow.darkMode ? "#6a7d91" : "#5a7090"
                                    font.pixelSize: 10
                                    font.family: "Ubuntu"
                                }
                            }
                        }

                        Text {
                            anchors.right: parent.right
                            anchors.rightMargin: 14
                            anchors.verticalCenter: parent.verticalCenter
                            text: "Gọi"
                            color: contactMA.containsMouse ? "#68d391" : "#4a6a58"
                            font.pixelSize: 10
                            font.bold: true
                        }

                        MouseArea {
                            id: contactMA
                            anchors.fill: parent
                            hoverEnabled: true
                            // onClicked: {
                            //     if (backend && modelData) {
                            //         backend.startOutgoingCall(modelData.name, modelData.number)
                            //     }
                            // }
                        }
                    }
                }

                Rectangle {
                    width: parent.width
                    height: 1
                    color: hmiWindow.darkMode ? Qt.rgba(1,1,1,0.07) : Qt.rgba(0,0,0,0.18)
                }

                Rectangle {
                    width: parent.width
                    height: 32
                    color: "transparent"

                    Text {
                        anchors.left: parent.left
                        anchors.leftMargin: 14
                        anchors.verticalCenter: parent.verticalCenter
                        text: "LỊCH SỬ CUỘC GỌI"
                        color: hmiWindow.darkMode ? "#6a8090" : "#4a5a70"
                        font.pixelSize: 10
                        font.bold: true
                        font.letterSpacing: 1.2
                    }
                }

                ListView {
                    width: parent.width
                    height: parent.height - 44 - 26 - 138 - 1 - 32
                    clip: true
                    model: backend ? backend.callHistoryList : []

                    delegate: Item {
                        required property var modelData
                        required property int index

                        width: ListView.view.width
                        height: 64

                        property bool unreadCall: modelData && !modelData.read
                        property string statusText: modelData ? modelData.status : ""
                        property color statusColor: {
                            if (statusText === "Đã nghe") return "#68d391"
                            if (statusText === "Đã gọi") return "#5b8dee"
                            if (statusText === "Từ chối") return "#f59e0b"
                            return "#e53e3e"
                        }

                        Rectangle {
                            anchors.fill: parent
                            color: callHistoryMA.containsMouse
                                   ? (hmiWindow.darkMode ? Qt.rgba(1,1,1,0.05) : Qt.rgba(0,0,0,0.04))
                                   : "transparent"
                        }

                        Rectangle {
                            anchors.bottom: parent.bottom
                            anchors.left: parent.left
                            anchors.right: parent.right
                            height: 1
                            color: hmiWindow.darkMode ? Qt.rgba(1,1,1,0.08) : Qt.rgba(0,0,0,0.20)
                        }

                        Rectangle {
                            anchors.left: parent.left
                            anchors.top: parent.top
                            anchors.bottom: parent.bottom
                            width: 2
                            radius: 1
                            color: unreadCall ? statusColor : "transparent"
                        }

                        Row {
                            anchors.left: parent.left
                            anchors.leftMargin: 14
                            anchors.verticalCenter: parent.verticalCenter
                            spacing: 10

                            Rectangle {
                                width: 36
                                height: 36
                                radius: 18
                                color: hmiWindow.darkMode ? "#101824" : "#eef4ff"
                                border.color: statusColor
                                border.width: 1

                                Text {
                                    anchors.centerIn: parent
                                    text: modelData && modelData.name ? modelData.name[0].toUpperCase() : "?"
                                    color: unreadCall ? "#ffffff" : statusColor
                                    font.pixelSize: 15
                                    font.bold: true
                                    font.family: "Ubuntu"
                                }
                            }

                            Column {
                                spacing: 2
                                anchors.verticalCenter: parent.verticalCenter

                                Text {
                                    text: modelData ? modelData.name : ""
                                    color: unreadCall
                                           ? (hmiWindow.darkMode ? "#ffffff" : "#0d1520")
                                           : (hmiWindow.darkMode ? "#b0c0d0" : "#2a3a50")
                                    font.pixelSize: 13
                                    font.family: "Ubuntu"
                                    font.bold: unreadCall
                                }

                                Row {
                                    spacing: 5

                                    Text {
                                        text: modelData ? modelData.number : ""
                                        color: hmiWindow.darkMode ? "#6a7d91" : "#5a7090"
                                        font.pixelSize: 10
                                        font.family: "Ubuntu"
                                    }

                                    Text {
                                        text: modelData ? "· " + modelData.time : ""
                                        color: hmiWindow.darkMode ? "#7a8898" : "#5a7090"
                                        font.pixelSize: 10
                                        font.family: "Ubuntu"
                                    }
                                }

                                Row {
                                    spacing: 5

                                    Text {
                                        text: modelData ? modelData.status : ""
                                        color: statusColor
                                        font.pixelSize: 10
                                        font.bold: true
                                        font.family: "Ubuntu"
                                    }

                                    Text {
                                        visible: modelData && modelData.duration !== ""
                                        text: modelData ? "· " + modelData.duration : ""
                                        color: hmiWindow.darkMode ? "#7a8898" : "#5a7090"
                                        font.pixelSize: 10
                                        font.family: "Ubuntu"
                                    }
                                }
                            }
                        }

                        MouseArea {
                            id: delHistoryMA
                            width: 28
                            height: 28
                            anchors.right: parent.right
                            anchors.rightMargin: 10
                            anchors.verticalCenter: parent.verticalCenter
                            hoverEnabled: true
                            onClicked: if (backend) backend.removeCallHistory(index)

                            Text {
                                anchors.centerIn: parent
                                text: "✕"
                                color: delHistoryMA.containsMouse
                                       ? "#e03030"
                                       : (hmiWindow.darkMode ? "#5a6070" : "#9090a0")
                                font.pixelSize: 12
                            }
                        }

                        MouseArea {
                            id: callHistoryMA
                            anchors.fill: parent
                            hoverEnabled: true
                            z: -1
                            onClicked: if (backend) backend.markCallHistoryRead(index)
                        }
                    }

                    Text {
                        visible: (backend ? backend.callHistoryList.length : 0) === 0
                        anchors.centerIn: parent
                        text: "Chưa có lịch sử cuộc gọi"
                        color: hmiWindow.darkMode ? "#6a8090" : "#5a7090"
                        font.pixelSize: 13
                    }
                }
            }
        }

        // ── MESSAGES ──────────────────────────────────────────────
        // ── MESSAGES ──────────────────────────────────────────────
        Item {
            anchors.fill: parent
            visible: hmiWindow.leftPanelMode === "messages"

            Column {
                anchors.fill: parent

                Rectangle {
                    width: parent.width
                    height: 44
                    color: "transparent"

                    Rectangle {
                        anchors.bottom: parent.bottom
                        width: parent.width
                        height: 1
                        color: hmiWindow.darkMode ? Qt.rgba(1,1,1,0.07) : Qt.rgba(0,0,0,0.18)
                    }

                    Row {
                        anchors.left: parent.left
                        anchors.leftMargin: 14
                        anchors.verticalCenter: parent.verticalCenter
                        spacing: 8

                        Text {
                            text: "✉"
                            font.pixelSize: 14
                            color: "#5b8dee"
                        }

                        Text {
                            text: "Tin nhắn"
                            color: hmiWindow.darkMode ? "#ffffff" : "#0d1520"
                            font.pixelSize: 13
                            font.family: "Ubuntu"
                        }
                    }

                    Item {
                        anchors.right: parent.right
                        anchors.rightMargin: 10
                        anchors.verticalCenter: parent.verticalCenter
                        width: 60
                        height: 24

                        Rectangle {
                            anchors.fill: parent
                            radius: 5
                            color: clearMsgMA.containsMouse
                                   ? (hmiWindow.darkMode ? Qt.rgba(1,1,1,0.07) : Qt.rgba(0,0,0,0.05))
                                   : "transparent"
                            border.color: hmiWindow.darkMode ? Qt.rgba(1,1,1,0.10) : Qt.rgba(0,0,0,0.25)
                            border.width: 1
                        }

                        Text {
                            anchors.centerIn: parent
                            text: "Xóa hết"
                            color: hmiWindow.darkMode ? "#c0d0e0" : "#1a2840"
                            font.pixelSize: 10
                        }

                        MouseArea {
                            id: clearMsgMA
                            anchors.fill: parent
                            hoverEnabled: true
                            onClicked: if (backend) backend.markAllMessagesRead()
                        }
                    }
                }

                Rectangle {
                    width: parent.width
                    height: 26
                    color: "transparent"

                    Text {
                        anchors.left: parent.left
                        anchors.leftMargin: 14
                        anchors.verticalCenter: parent.verticalCenter
                        text: "DANH BẠ NHANH"
                        color: hmiWindow.darkMode ? "#6a8090" : "#4a5a70"
                        font.pixelSize: 10
                        font.bold: true
                        font.letterSpacing: 1.2
                    }
                }

                ListView {
                    width: parent.width
                    height: 96
                    clip: true
                    model: backend ? backend.contactList : []

                    delegate: Item {
                        required property var modelData
                        required property int index

                        width: ListView.view.width
                        height: 48

                        Rectangle {
                            anchors.fill: parent
                            color: msgContactMA.containsMouse
                                   ? (hmiWindow.darkMode ? Qt.rgba(0.36,0.54,0.93,0.08) : Qt.rgba(0.2,0.4,0.9,0.08))
                                   : "transparent"
                        }

                        Row {
                            anchors.left: parent.left
                            anchors.leftMargin: 14
                            anchors.verticalCenter: parent.verticalCenter
                            spacing: 10

                            Rectangle {
                                width: 32
                                height: 32
                                radius: 16
                                color: hmiWindow.darkMode ? "#0e1830" : "#e8eeff"
                                border.color: Qt.rgba(0.36,0.54,0.93,0.45)
                                border.width: 1

                                Text {
                                    anchors.centerIn: parent
                                    text: modelData && modelData.name ? modelData.name[0].toUpperCase() : "?"
                                    color: "#90b8f0"
                                    font.pixelSize: 13
                                    font.bold: true
                                }
                            }

                            Column {
                                anchors.verticalCenter: parent.verticalCenter
                                spacing: 1

                                Text {
                                    text: modelData ? modelData.name : ""
                                    color: hmiWindow.darkMode ? "#d8e8f8" : "#0d1520"
                                    font.pixelSize: 12
                                    font.bold: true
                                    font.family: "Ubuntu"
                                }

                                Text {
                                    text: modelData ? modelData.number : ""
                                    color: hmiWindow.darkMode ? "#6a7d91" : "#5a7090"
                                    font.pixelSize: 10
                                    font.family: "Ubuntu"
                                }
                            }
                        }

                        Text {
                            anchors.right: parent.right
                            anchors.rightMargin: 14
                            anchors.verticalCenter: parent.verticalCenter
                            text: "Nhắn"
                            color: msgContactMA.containsMouse ? "#90b8f0" : "#5a7090"
                            font.pixelSize: 10
                            font.bold: true
                        }

                        MouseArea {
                            id: msgContactMA
                            anchors.fill: parent
                            hoverEnabled: true
                            // onClicked: {
                            //     if (backend && modelData) {
                            //         backend.simulateMessage(modelData.name, "Tin nhắn mẫu từ danh bạ")
                            //     }
                            // }
                        }
                    }
                }

                Rectangle {
                    width: parent.width
                    height: 1
                    color: hmiWindow.darkMode ? Qt.rgba(1,1,1,0.07) : Qt.rgba(0,0,0,0.18)
                }

                Rectangle {
                    width: parent.width
                    height: 32
                    color: "transparent"

                    Text {
                        anchors.left: parent.left
                        anchors.leftMargin: 14
                        anchors.verticalCenter: parent.verticalCenter
                        text: "DANH SÁCH TIN NHẮN"
                        color: hmiWindow.darkMode ? "#6a8090" : "#4a5a70"
                        font.pixelSize: 10
                        font.bold: true
                        font.letterSpacing: 1.2
                    }
                }

                ListView {
                    width: parent.width
                    height: parent.height - 44 - 26 - 96 - 1 - 32
                    clip: true
                    model: backend ? backend.allMessages : []

                    delegate: Item {
                        required property var modelData
                        required property int index

                        width: ListView.view.width
                        height: 62

                        Rectangle {
                            anchors.fill: parent
                            color: delegateMsgMA.containsMouse
                                   ? (hmiWindow.darkMode ? Qt.rgba(1,1,1,0.05) : Qt.rgba(0,0,0,0.04))
                                   : "transparent"
                        }

                        Rectangle {
                            anchors.bottom: parent.bottom
                            anchors.left: parent.left
                            anchors.right: parent.right
                            height: 1
                            color: hmiWindow.darkMode ? Qt.rgba(1,1,1,0.08) : Qt.rgba(0,0,0,0.20)
                        }

                        Rectangle {
                            anchors.left: parent.left
                            anchors.top: parent.top
                            anchors.bottom: parent.bottom
                            width: 2
                            radius: 1
                            color: modelData && !modelData.read ? "#5b8dee" : "transparent"
                        }

                        Row {
                            anchors.left: parent.left
                            anchors.leftMargin: 12
                            anchors.right: parent.right
                            anchors.rightMargin: 10
                            anchors.verticalCenter: parent.verticalCenter
                            spacing: 10

                            Rectangle {
                                width: 34
                                height: 34
                                radius: 17
                                color: hmiWindow.darkMode ? "#0e1830" : "#e8eeff"
                                border.color: hmiWindow.darkMode
                                              ? Qt.rgba(0.36,0.54,0.93,0.45)
                                              : Qt.rgba(0.2,0.4,0.9,0.4)
                                border.width: 1

                                Text {
                                    anchors.centerIn: parent
                                    text: modelData && modelData.sender ? modelData.sender[0].toUpperCase() : "?"
                                    color: hmiWindow.darkMode ? "#90b8f0" : "#2040c0"
                                    font.pixelSize: 14
                                    font.bold: true
                                    font.family: "Ubuntu"
                                }
                            }

                            Column {
                                spacing: 3
                                width: parent.width - 56
                                anchors.verticalCenter: parent.verticalCenter

                                Row {
                                    spacing: 6

                                    Text {
                                        text: modelData ? modelData.sender : ""
                                        color: modelData && !modelData.read
                                               ? (hmiWindow.darkMode ? "#ffffff" : "#0d1520")
                                               : (hmiWindow.darkMode ? "#b0c0d0" : "#2a3a50")
                                        font.pixelSize: 12
                                        font.bold: modelData ? !modelData.read : false
                                        font.family: "Ubuntu"
                                    }

                                    Text {
                                        text: modelData ? modelData.time : ""
                                        color: hmiWindow.darkMode ? "#8090a8" : "#5a7090"
                                        font.pixelSize: 10
                                        font.family: "Ubuntu"
                                    }
                                }

                                Text {
                                    text: modelData ? modelData.content : ""
                                    color: modelData && !modelData.read
                                           ? (hmiWindow.darkMode ? "#d0dff0" : "#0d1520")
                                           : (hmiWindow.darkMode ? "#90a0b8" : "#3a4a60")
                                    font.pixelSize: 11
                                    elide: Text.ElideRight
                                    width: parent.width
                                    font.family: "Ubuntu"
                                }
                            }
                        }

                        MouseArea {
                            id: delMsgMA
                            width: 28
                            height: 28
                            anchors.right: parent.right
                            anchors.rightMargin: 8
                            anchors.verticalCenter: parent.verticalCenter
                            hoverEnabled: true
                            onClicked: if (backend) backend.removeMessage(index)

                            Text {
                                anchors.centerIn: parent
                                text: "✕"
                                color: delMsgMA.containsMouse
                                       ? "#e03030"
                                       : (hmiWindow.darkMode ? "#5a6070" : "#9090a0")
                                font.pixelSize: 12
                            }
                        }

                        MouseArea {
                            id: delegateMsgMA
                            anchors.fill: parent
                            hoverEnabled: true
                            z: -1
                            onClicked: if (backend) backend.markMessageRead(index)
                        }
                    }

                    Text {
                        visible: (backend ? backend.allMessages.length : 0) === 0
                        anchors.centerIn: parent
                        text: "Không có tin nhắn"
                        color: hmiWindow.darkMode ? "#6a8090" : "#5a7090"
                        font.pixelSize: 13
                    }
                }
            }
        }
    }

    // ── APP GRID ─────────────────────────────────────────────────
    Item {
        id: mainContent
        anchors.top: statusBar.bottom
        anchors.left: leftPanel.right
        anchors.right: parent.right
        anchors.bottom: controlBar.top

        Grid {
            id: appGrid
            anchors.centerIn: parent
            visible: hmiWindow.mainPageMode === ""
            columns: 4
            spacing: 14
            rowSpacing: 12

            property var apps: [
                { icon: "🗺",  name: "Bản đồ",        accent: "#06b6d4" },
                { icon: "✆",  name: "Điện thoại",    accent: "#22c55e" },
                { icon: "✉",  name: "Tin nhắn",      accent: "#3b82f6" },
                { icon: "♪",  name: "Âm nhạc",       accent: "#f59e0b" },
                { icon: "▦",  name: "Ứng dụng",      accent: "#a855f7" },
                { icon: "⌘",  name: "Apple CarPlay", accent: "#e5e7eb" },
                { icon: "▶",  name: "Android Auto",  accent: "#84cc16" },
                { icon: "⚡",  name: "Chế độ lái",    accent: "#38ffaa" }
            ]

            Repeater {
                model: appGrid.apps

                delegate: Item {
                    required property var modelData
                    width: 108
                    height: 92

                    Rectangle {
                        id: appTile
                        anchors.fill: parent
                        radius: 14

                        // 8 ô chức năng luôn giữ nền đen glass, kể cả light mode
                        color: Qt.rgba(8/255, 13/255, 28/255, 0.66)

                        Behavior on color {
                            ColorAnimation { duration: 300 }
                        }

                        Behavior on scale {
                            NumberAnimation { duration: 110; easing.type: Easing.OutBack }
                        }

                        Rectangle {
                            anchors.fill: parent
                            radius: parent.radius
                            color: modelData.accent
                            opacity: tileMA.containsMouse ? 0.20 : 0.08

                            Behavior on opacity {
                                NumberAnimation { duration: 200 }
                            }
                        }

                        Rectangle {
                            anchors.top: parent.top
                            anchors.left: parent.left
                            anchors.right: parent.right
                            height: parent.height * 0.45
                            radius: parent.radius
                            gradient: Gradient {
                                GradientStop {
                                    position: 0
                                    color: Qt.rgba(1, 1, 1, 0.06)
                                }
                                GradientStop {
                                    position: 1
                                    color: "transparent"
                                }
                            }
                        }

                        Rectangle {
                            anchors.fill: parent
                            radius: parent.radius
                            color: "transparent"
                            border.color: modelData.accent
                            border.width: 1
                            opacity: tileMA.containsMouse ? 0.82 : 0.38

                            Behavior on opacity {
                                NumberAnimation { duration: 200 }
                            }
                        }

                        Column {
                            anchors.centerIn: parent
                            spacing: 9

                            Item {
                                anchors.horizontalCenter: parent.horizontalCenter
                                width: 44
                                height: 44

                                Rectangle {
                                    anchors.fill: parent
                                    radius: 12
                                    color: modelData.accent
                                    opacity: 0.20
                                }

                                Rectangle {
                                    anchors.fill: parent
                                    radius: 12
                                    color: "transparent"
                                    border.color: modelData.accent
                                    border.width: 1
                                    opacity: tileMA.containsMouse ? 0.62 : 0.42
                                }

                                Text {
                                    anchors.centerIn: parent
                                    text: modelData.icon
                                    font.pixelSize: 22
                                    color: tileMA.containsMouse
                                           ? modelData.accent
                                           : Qt.rgba(Qt.color(modelData.accent).r,
                                                     Qt.color(modelData.accent).g,
                                                     Qt.color(modelData.accent).b, 0.88)

                                    Behavior on color {
                                        ColorAnimation { duration: 150 }
                                    }
                                }
                            }

                            Text {
                                anchors.horizontalCenter: parent.horizontalCenter
                                text: modelData.name

                                // Chữ app luôn theo style dark để nổi trên nền ô đen
                                color: tileMA.containsMouse ? "#ffffff" : "#8fa4bb"
                                font.pixelSize: 11
                                font.bold: true
                                font.letterSpacing: 0.4

                                Behavior on color {
                                    ColorAnimation { duration: 150 }
                                }
                            }
                        }

                        Rectangle {
                            anchors.bottom: parent.bottom
                            anchors.horizontalCenter: parent.horizontalCenter
                            width: tileMA.containsMouse ? 34 : 0
                            height: 2
                            radius: 1
                            color: modelData.accent

                            Behavior on width {
                                NumberAnimation { duration: 180; easing.type: Easing.OutCubic }
                            }
                        }
                    }

                    MouseArea {
                        id: tileMA
                        anchors.fill: parent
                        hoverEnabled: true

                        onEntered: appTile.scale = 1.04
                        onExited:  appTile.scale = 1.0
                        onPressed: appTile.scale = 0.96
                        onReleased: appTile.scale = 1.0

                        // ============================================================
                        // MỚI SỬA:
                        // Cho ô Điện thoại và Tin nhắn ở giữa màn hình có chức năng thật.
                        // Điện thoại -> mở panel cuộc gọi nhỡ
                        // Tin nhắn   -> mở panel tin nhắn
                        // Chế độ lái -> mở màn chọn chế độ lái
                        // Các ô khác vẫn chỉ để mô phỏng giao diện.
                        // ============================================================
                        onClicked: {
                            if (modelData.name === "Điện thoại") {
                                hmiWindow.mainPageMode = ""
                                hmiWindow.leftPanelMode =
                                        hmiWindow.leftPanelMode === "missedCalls" ? "" : "missedCalls"
                            } else if (modelData.name === "Tin nhắn") {
                                hmiWindow.mainPageMode = ""
                                hmiWindow.leftPanelMode =
                                        hmiWindow.leftPanelMode === "messages" ? "" : "messages"
                            } else if (modelData.name === "Chế độ lái") {
                                hmiWindow.leftPanelMode = ""
                                hmiWindow.mainPageMode = "driveMode"
                            }
                        }
                    }
                }
            }
        }

        // ============================================================
        // MỚI SỬA:
        // Màn chọn chế độ lái.
        // Mở bằng ô "Chế độ lái" trong app grid.
        // Thoát bằng HOME hoặc BACK ở thanh bên trái.
        // ============================================================
        Item {
            id: driveModePage
            anchors.fill: parent
            visible: hmiWindow.mainPageMode === "driveMode"

            Rectangle {
                anchors.fill: parent
                color: Qt.rgba(0, 0, 0, 0.22)
            }

            Column {
                anchors.centerIn: parent
                spacing: 22

                Text {
                    anchors.horizontalCenter: parent.horizontalCenter
                    text: "CHỌN CHẾ ĐỘ LÁI"
                    color: "#ffffff"
                    font.pixelSize: 24
                    font.bold: true
                    font.letterSpacing: 1.4
                    font.family: "Ubuntu"
                }

                // Text {
                //     anchors.horizontalCenter: parent.horizontalCenter
                //     text: "Chọn một chế độ để đồng bộ sang Cluster"
                //     color: "#8fa4bb"
                //     font.pixelSize: 13
                //     font.family: "Ubuntu"
                // }

                Row {
                    anchors.horizontalCenter: parent.horizontalCenter
                    spacing: 24

                    Repeater {
                        model: [
                            {
                                idx: 0,
                                icon: "N",
                                name: "NORMAL",
                                desc: "Lái tiêu chuẩn",
                                accent: "#3a8fff"
                            },
                            {
                                idx: 1,
                                icon: "A",
                                name: "AUTO",
                                desc: "Tự động hỗ trợ",
                                accent: "#38ffaa"
                            },
                            {
                                idx: 2,
                                icon: "S",
                                name: "SPORT",
                                desc: "Hiệu năng cao",
                                accent: "#ff4444"
                            }
                        ]

                        delegate: Item {
                            required property var modelData

                            width: 150
                            height: 170

                            property bool activeMode: backend && backend.driveMode === modelData.idx

                            Rectangle {
                                id: modeCard
                                anchors.fill: parent
                                radius: 18
                                color: modeMA.containsMouse
                                       ? Qt.rgba(Qt.color(modelData.accent).r,
                                                 Qt.color(modelData.accent).g,
                                                 Qt.color(modelData.accent).b, 0.18)
                                       : Qt.rgba(8/255, 13/255, 28/255, 0.72)

                                border.color: activeMode ? modelData.accent : Qt.rgba(1,1,1,0.18)
                                border.width: activeMode ? 2 : 1

                                Behavior on color {
                                    ColorAnimation { duration: 180 }
                                }

                                Behavior on border.color {
                                    ColorAnimation { duration: 180 }
                                }

                                Rectangle {
                                    anchors.fill: parent
                                    radius: parent.radius
                                    color: modelData.accent
                                    opacity: activeMode ? 0.14 : 0.05
                                }

                                Column {
                                    anchors.centerIn: parent
                                    spacing: 12

                                    Rectangle {
                                        width: 58
                                        height: 58
                                        radius: 18
                                        anchors.horizontalCenter: parent.horizontalCenter
                                        color: Qt.rgba(Qt.color(modelData.accent).r,
                                                       Qt.color(modelData.accent).g,
                                                       Qt.color(modelData.accent).b, 0.20)
                                        border.color: modelData.accent
                                        border.width: 1

                                        Text {
                                            anchors.centerIn: parent
                                            text: modelData.icon
                                            color: modelData.accent
                                            font.pixelSize: 26
                                            font.bold: true
                                            font.family: "Ubuntu"
                                        }
                                    }

                                    Text {
                                        anchors.horizontalCenter: parent.horizontalCenter
                                        text: modelData.name
                                        color: activeMode ? modelData.accent : "#ffffff"
                                        font.pixelSize: 16
                                        font.bold: true
                                        font.letterSpacing: 1.0
                                        font.family: "Ubuntu"
                                    }

                                    Text {
                                        anchors.horizontalCenter: parent.horizontalCenter
                                        text: modelData.desc
                                        color: "#8fa4bb"
                                        font.pixelSize: 11
                                        font.family: "Ubuntu"
                                    }

                                    Text {
                                        anchors.horizontalCenter: parent.horizontalCenter
                                        visible: activeMode
                                        text: "ĐANG CHỌN"
                                        color: modelData.accent
                                        font.pixelSize: 10
                                        font.bold: true
                                        font.letterSpacing: 1.2
                                        font.family: "Ubuntu"
                                    }
                                }
                            }

                            MouseArea {
                                id: modeMA
                                anchors.fill: parent
                                hoverEnabled: true

                                onClicked: {
                                    // ====================================================
                                    // MỚI SỬA:
                                    // Chọn chế độ lái.
                                    // Không tự thoát màn hình, người dùng bấm HOME/BACK để về.
                                    // ====================================================
                                    if (backend) backend.setDriveMode(modelData.idx)
                                }
                            }
                        }
                    }
                }

                // Text {
                //     anchors.horizontalCenter: parent.horizontalCenter
                //     text: "Nhấn HOME hoặc BACK ở thanh bên trái để quay lại"
                //     color: "#6a8090"
                //     font.pixelSize: 12
                //     font.family: "Ubuntu"
                // }
            }
        }
    }

    // ── CONTROL BAR ───────────────────────────────────────────────
    Rectangle {
        id: controlBar
        anchors.left: sidebar.right
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        // height: 56

        // Ẩn toàn bộ thanh mô phỏng dưới HMI
        height: 0
        visible: false
        enabled: false

        Rectangle {
            anchors.fill: parent
            gradient: Gradient {
                orientation: Gradient.Horizontal
                GradientStop {
                    position: 0.0
                    color: hmiWindow.darkMode ? "#050812" : "#e8eef8"
                }
                GradientStop {
                    position: 1.0
                    color: hmiWindow.darkMode ? "#080d20" : "#f0f6ff"
                }
            }
            opacity: 0.96
        }

        Rectangle {
            anchors.top: parent.top
            anchors.left: parent.left
            anchors.right: parent.right
            height: 1
            color: hmiWindow.darkMode ? Qt.rgba(1,1,1,0.07) : Qt.rgba(0,0,0,0.08)
        }

        Row {
            anchors.centerIn: parent
            spacing: 10

            QButton {
                text: "✆  Cuộc gọi đến"
                width: 148
                height: 36
                fontSize: 12
                colorNormal: hmiWindow.darkMode ? "#0d2218" : "#d4f0e4"
                colorPressed: hmiWindow.darkMode ? "#142e22" : "#b8e4d0"
                textColor: hmiWindow.darkMode ? "#48bb78" : "#1a7a44"

                onClicked: {
                    var names   = ["Nguyễn Văn A", "Trần Thị B", "Lê Văn C", "Alice"]
                    var numbers = ["0912 345 678",  "0988 765 432", "0977 111 222", "+1 415 555"]
                    var r = Math.floor(Math.random() * names.length)
                    if (backend) backend.simulateIncomingCall(names[r], numbers[r])
                }
            }

            QButton {
                text: "✉  Tin nhắn đến"
                width: 145
                height: 36
                fontSize: 12
                colorNormal: hmiWindow.darkMode ? "#0d1228" : "#dde4f8"
                colorPressed: hmiWindow.darkMode ? "#141a3a" : "#c8d4f0"
                textColor: hmiWindow.darkMode ? "#818cf8" : "#4a5ae0"

                onClicked: {
                    var senders  = ["Nam",      "Hoa",          "Boss",         "Linh"]
                    var contents = ["Bạn đến chưa?", "Họp lúc 2h nhé!", "Report ngay!", "OK rồi 👍"]
                    var r = Math.floor(Math.random() * senders.length)
                    if (backend) backend.simulateMessage(senders[r], contents[r])
                }
            }

            Rectangle {
                width: 1
                height: 28
                color: Qt.rgba(1,1,1,0.08)
            }

            QButton {
                visible: backend && backend.callActive
                text: "⊘  Kết thúc"
                width: 130
                height: 36
                fontSize: 12
                colorNormal: hmiWindow.darkMode ? "#280d0d" : "#f8d8d8"
                colorPressed: hmiWindow.darkMode ? "#38130d" : "#f0c0c0"
                textColor: hmiWindow.darkMode ? "#e05555" : "#c03030"
                onClicked: if (backend) backend.endCall()
            }
        }
    }

    // ── OVERLAYS ─────────────────────────────────────────────────
    CallPopup {
        backend: hmiWindow.backend
        darkMode: hmiWindow.darkMode
    }

    ActiveCallOverlay {
        backend: hmiWindow.backend
        darkMode: hmiWindow.darkMode
    }

    Item {
        anchors.top: statusBar.bottom
        anchors.left: sidebar.right
        anchors.right: parent.right
        anchors.bottom: controlBar.top
        z: 75

        MessagePopupStack {
            backend: hmiWindow.backend
            darkMode: hmiWindow.darkMode
            anchors.fill: parent
        }
    }
}
