import QtQuick 2.12
import QtQuick.Window 2.12

Window {
    id: infotainmentScreen
    visible: true
    width: 500
    height: 520
    title: "Màn hình Giải trí (Infotainment)"
    color: "#1a1a1a"

    flags: Qt.Window | Qt.WindowMinimizeButtonHint | Qt.WindowCloseButtonHint | Qt.WindowTitleHint | Qt.WindowSystemMenuHint
    x: 1570
    y: 0

    minimumWidth: width
    maximumWidth: width
    minimumHeight: height
    maximumHeight: height

    property string currentScreen: "home"
    // Quản lý trạng thái In hoa (Shift) của bàn phím ảo
    property bool isShifted: false

    MouseArea {
        anchors.fill: parent
        onClicked: searchTextInput.focus = false
    }

    // =========================================================================
    // TOP BAR
    // =========================================================================
    Rectangle {
        id: topBar
        width: parent.width
        height: 40
        color: "#0c0d14"
        anchors.top: parent.top

        Row {
            anchors.left: parent.left
            anchors.leftMargin: 20
            anchors.verticalCenter: parent.verticalCenter
            spacing: 15

            Text { text: "09:54 AM"; color: "white"; font.pixelSize: 14; font.bold: true }
            Text { text: "Wednesday, Jun 3"; color: "#6b7c96"; font.pixelSize: 13 }
        }

        Row {
            anchors.right: parent.right
            anchors.rightMargin: 20
            anchors.verticalCenter: parent.verticalCenter
            spacing: 15

            Text {
                text: "🏠 Home"
                color: currentScreen === "home" ? "#333344" : "#3cff00"
                font.pixelSize: 13
                font.bold: true
                visible: currentScreen !== "home"
                MouseArea {
                    anchors.fill: parent
                    onClicked: currentScreen = "home"
                }
            }

            Text { text: "72°F"; color: "#6b7c96"; font.pixelSize: 14 }
            Text { text: "📶"; color: "#6b7c96"; font.pixelSize: 14 }
            Text { text: "⚡"; color: "#1a66ff"; font.pixelSize: 13 }

            Row {
                spacing: 5
                anchors.verticalCenter: parent.verticalCenter
                Text { text: "🔋"; font.pixelSize: 16 }
                Text { text: "85%"; color: "#00e676"; font.pixelSize: 12; font.bold: true }
            }
        }
    }

    // =========================================================================
    // SEARCH BAR
    // =========================================================================
    Rectangle {
        id: searchBar
        width: parent.width - 30
        height: 48
        color: "#2a2a35"
        radius: 24
        border.color: searchTextInput.activeFocus ? "#3cff00" : "#444454"
        border.width: 2
        anchors.top: topBar.bottom
        anchors.topMargin: 15
        anchors.horizontalCenter: parent.horizontalCenter
        visible: currentScreen === "home"

        Text {
            id: searchIcon
            text: "🔍"
            color: "#888899"
            font.pixelSize: 16
            anchors.left: parent.left
            anchors.leftMargin: 15
            anchors.verticalCenter: parent.verticalCenter
        }

        TextInput {
            id: searchTextInput
            anchors.left: searchIcon.right
            anchors.leftMargin: 10
            anchors.right: parent.right
            anchors.rightMargin: 15
            anchors.verticalCenter: parent.verticalCenter
            color: "white"
            font.pixelSize: 15
            clip: true

            onAccepted: {
                if (searchTextInput.text.trim() !== "") {
                    // Đổi thành esp32Backend
                    esp32Backend.sendCommand("SEARCH:" + searchTextInput.text);
                }
                searchTextInput.focus = false
            }

            Text {
                text: "Search"
                color: "#555565"
                font.pixelSize: 15
                visible: searchTextInput.text === "" && !searchTextInput.activeFocus
            }
        }
    }

    // =========================================================================
    // CENTER COMPONENT
    // =========================================================================
    Rectangle {
        id: centerArea
        anchors.top: currentScreen === "home" ? searchBar.bottom : topBar.bottom
        anchors.bottom: virtualKeyboard.top
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.margins: 15
        color: "#15151a"
        radius: 12
        clip: true

        Loader {
            anchors.fill: parent
            sourceComponent: currentScreen === "home" ? homeGridComponent : phoneDialerComponent
        }
    }

    // [1] COMPONENT MÀN HÌNH CHÍNH
    Component {
        id: homeGridComponent
        Grid {
            columns: 2; spacing: 15; anchors.fill: parent; anchors.margins: 15
            Repeater {
                model: [
                    { name: "Navigation", icon: "📍", color: "#1a66ff" },
                    { name: "Media", icon: "🎵", color: "#a124db" },
                    { name: "Radio", icon: "📻", color: "#d65108" },
                    { name: "Phone", icon: "📞", color: "#009944" },
                    { name: "Climate", icon: "💨", color: "#00a3cc" },
                    { name: "Settings", icon: "⚙️", color: "#444a54" }
                ]
                delegate: Rectangle {
                    width: (parent.width - 15) / 2; height: 85; color: modelData.color; radius: 12
                    opacity: itemMouseArea.pressed ? 0.7 : 1.0
                    Column {
                        anchors.centerIn: parent; spacing: 8
                        Text { text: modelData.icon; font.pixelSize: 32; anchors.horizontalCenter: parent.horizontalCenter }
                        Text { text: modelData.name; color: "white"; font.pixelSize: 13; font.bold: true; anchors.horizontalCenter: parent.horizontalCenter }
                    }
                    MouseArea {
                        id: itemMouseArea; anchors.fill: parent
                        onClicked: {
                            if (modelData.name === "Phone") { searchTextInput.focus = false; currentScreen = "phone" }
                            else { console.log("Mở tính năng: " + modelData.name) }
                        }
                    }
                }
            }
        }
    }

    // [2] COMPONENT MÀN HÌNH PHONE
        Component {
            id: phoneDialerComponent
            Rectangle {
                id: phoneDialerInstance // Đặt ID định danh để các con gọi trực tiếp, loại bỏ parent.parent...
                color: "#141a24"
                anchors.fill: parent
                property string dialNumber: ""

                Column {
                    anchors.fill: parent
                    anchors.margins: 15
                    spacing: 15

                    // Hiển thị số điện thoại đang nhập
                    Text {
                        text: phoneDialerInstance.dialNumber === "" ? "Enter number" : phoneDialerInstance.dialNumber
                        color: phoneDialerInstance.dialNumber === "" ? "#566375" : "white"
                        font.pixelSize: 24
                        font.bold: phoneDialerInstance.dialNumber !== ""
                        anchors.horizontalCenter: parent.horizontalCenter
                        height: 35
                        verticalAlignment: Text.AlignVCenter
                    }

                    // Bàn số từ 0-9, *, #
                    Grid {
                        columns: 3
                        spacing: 12
                        anchors.horizontalCenter: parent.horizontalCenter
                        Repeater {
                            model: ["1", "2", "3", "4", "5", "6", "7", "8", "9", "*", "0", "#"]
                            delegate: Rectangle {
                                width: 135
                                height: 46
                                color: "#212b3b"
                                radius: 8
                                opacity: keyPadMouseArea.pressed ? 0.7 : 1.0

                                Text {
                                    text: modelData
                                    color: "white"
                                    font.pixelSize: 20
                                    font.bold: true
                                    anchors.centerIn: parent
                                }

                                MouseArea {
                                    id: keyPadMouseArea
                                    anchors.fill: parent
                                    onClicked: phoneDialerInstance.dialNumber += modelData
                                }
                            }
                        }
                    }

                    // Hàng nút chức năng đáy (Xóa, Gọi, Hủy)
                    Row {
                        spacing: 12
                        anchors.horizontalCenter: parent.horizontalCenter

                        // Nút Xóa (🗑️)
                        Rectangle {
                            width: 135; height: 42; color: "#2a3649"; radius: 8
                            opacity: btnDeleteMouse.pressed ? 0.7 : 1.0
                            Text { text: "🗑️"; color: "white"; font.pixelSize: 16; anchors.centerIn: parent }
                            MouseArea {
                                id: btnDeleteMouse
                                anchors.fill: parent
                                onClicked: phoneDialerInstance.dialNumber = phoneDialerInstance.dialNumber.slice(0, -1)
                            }
                        }

                        // Nút Gọi (📞) - Gửi số điện thoại sang C++ xuống ESP32
                        Rectangle {
                            width: 135; height: 42; color: "#0f7d4b"; radius: 8
                            opacity: btnCallMouse.pressed ? 0.7 : 1.0
                            Text { text: "📞"; color: "white"; font.pixelSize: 16; anchors.centerIn: parent }
                            MouseArea {
                                id: btnCallMouse
                                anchors.fill: parent
                                onClicked: {
                                    var phoneNumber = phoneDialerInstance.dialNumber.trim();
                                    if (phoneNumber !== "") {
                                        // Bắn lệnh qua đối tượng esp32Backend đã được đăng ký ở main.cpp
                                        esp32Backend.sendCommand("CALL:" + phoneNumber);
                                    }
                                }
                            }
                        }

                        // Nút Tắt/Thoát (📴)
                        Rectangle {
                            width: 135; height: 42; color: "#da0f22"; radius: 8
                            opacity: btnHangupMouse.pressed ? 0.7 : 1.0
                            Text { text: "📴"; color: "white"; font.pixelSize: 16; anchors.centerIn: parent }
                            MouseArea {
                                id: btnHangupMouse
                                anchors.fill: parent
                                onClicked: {
                                    phoneDialerInstance.dialNumber = "";
                                    currentScreen = "home";
                                }
                            }
                        }
                    }
                }
            }
        }

    // =========================================================================
    // VIRTUAL KEYBOARD
    // =========================================================================
    Rectangle {
        id: virtualKeyboard
        width: parent.width
        height: 295
        color: "#e2e6eb"
        y: (searchTextInput.activeFocus && currentScreen === "home") ? (parent.height - height) : parent.height

        Behavior on y { NumberAnimation { duration: 220; easing.type: Easing.OutQuad } }

        Rectangle {
            id: keyboardHeader
            width: parent.width; height: 32; color: "transparent"; anchors.top: parent.top
            Rectangle { width: 35; height: 3; color: "#85898d"; radius: 1.5; anchors.centerIn: parent }
            Text {
                text: "✕"; color: "#5f6368"; font.pixelSize: 14; anchors.right: parent.right; anchors.rightMargin: 15; anchors.verticalCenter: parent.verticalCenter
                MouseArea { anchors.fill: parent; onClicked: searchTextInput.focus = false }
            }
        }

        Column {
            anchors.top: keyboardHeader.bottom
            anchors.left: parent.left
            anchors.leftMargin: 10
            spacing: 5

            // Hàng phím số trên cùng
            Row {
                spacing: 5
                Repeater {
                    model: ["1", "2", "3", "4", "5", "6", "7", "8", "9", "0", "-", "="]
                    delegate: windowsKeyboardButton
                }
            }

            // Hàng chữ 1
            Row {
                spacing: 5
                Repeater {
                    model: ["Esc", "q", "w", "e", "r", "t", "y", "u", "i", "o", "p", "⌫"]
                    delegate: windowsKeyboardButton
                }
            }

            // Hàng chữ 2 - SO LE dịch chuyển vào 15px
            Row {
                spacing: 5
                leftPadding: 15
                Repeater {
                    model: ["Tab", "a", "s", "d", "f", "g", "h", "j", "k", "l", ";", "↵"]
                    delegate: windowsKeyboardButton
                }
            }

            // Hàng chữ 3 - SO LE dịch chuyển vào 8px
            Row {
                spacing: 5
                leftPadding: 8
                Repeater {
                    model: ["⇧ ", "z", "x", "c", "v", "b", "n", "m", ",", ".", "?", " ⇧"]
                    delegate: windowsKeyboardButton
                }
            }

            // 🔥 HÀNG ĐÁY: Đã sửa chỉ để duy nhất thanh Space dài trơn toàn dải
            Row {
                leftPadding: 2
                Rectangle {
                    width: 463 // Độ rộng hoàn hảo trải dài khớp tổng thể lề phím số hàng 1
                    height: 44
                    color: "#ffffff"
                    radius: 5
                    border.color: "#d0d4d9"
                    border.width: 1
                    opacity: spaceMouseArea.pressed ? 0.6 : 1.0

                    Text {
                        text: "Dấu Cách (Space)"
                        color: "#85898d" // Màu chữ xám nhạt tinh tế không bị thô
                        font.pixelSize: 13
                        anchors.centerIn: parent
                    }

                    MouseArea {
                        id: spaceMouseArea
                        anchors.fill: parent
                        onClicked: {
                            searchTextInput.text += " "
                        }
                    }
                }
            }
        }
    }

    // Component nút bấm (Dành cho các hàng phím trên)
    Component {
        id: windowsKeyboardButton
        Rectangle {
            width: {
                if (modelData === "Space") return 160
                if (modelData === "Esc" || modelData === "Tab" || modelData === "⌫" || modelData === "↵") return 46
                if (modelData === "⇧ " || modelData === " ⇧") return 44
                if (modelData === "&123" || modelData === "ENG") return 42
                return 34
            }
            height: 44

            color: {
                if ((modelData === "⇧ " || modelData === " ⇧") && infotainmentScreen.isShifted) return "#cce4ff"
                if (modelData === "Esc" || modelData === "Tab" || modelData === "⌫" || modelData === "↵" ||
                    modelData === "⇧ " || modelData === " ⇧" || modelData === "&123" || modelData === "ENG" ||
                    modelData === "Ctrl" || modelData === "❖" || modelData === "Alt" || modelData === "🎙️" ||
                    modelData === "＜" || modelData === "＞") return "#f0f2f5"
                return "#ffffff"
            }

            radius: 5
            border.color: ((modelData === "⇧ " || modelData === " ⇧") && infotainmentScreen.isShifted) ? "#99c8ff" : "#d0d4d9"
            border.width: 1

            opacity: keyMouseArea.pressed ? 0.6 : 1.0

            Text {
                text: {
                    if (modelData === "Space") return ""
                    if (infotainmentScreen.isShifted && modelData.length === 1 && modelData >= 'a' && modelData <= 'z') {
                        return modelData.toUpperCase()
                    }
                    return modelData
                }
                color: "#1c1d1f"
                font.pixelSize: (modelData === "Esc" || modelData === "Tab" || modelData === "&123" || modelData === "ENG") ? 11 : 14
                font.bold: (modelData === "⌫" || modelData === "↵" || modelData === "Esc" || modelData === "⇧ " || modelData === " ⇧")
                anchors.centerIn: parent
            }

            MouseArea {
                id: keyMouseArea
                anchors.fill: parent
                onClicked: {
                    if (modelData === "⌫") {
                        searchTextInput.text = searchTextInput.text.slice(0, -1)
                    } else if (modelData === "↵") {
                        searchTextInput.focus = false
                    } else if (modelData === "Space") {
                        searchTextInput.text += " "
                    } else if (modelData === "↵") {
                        if (searchTextInput.text.trim() !== "") {
                            // Đổi thành esp32Backend
                            esp32Backend.sendCommand("SEARCH:" + searchTextInput.text);
                        }
                        searchTextInput.focus = false
                    }else if (modelData === "⇧ " || modelData === " ⇧") {
                                infotainmentScreen.isShifted = !infotainmentScreen.isShifted
                    } else if (modelData === "Esc" || modelData === "Tab" || modelData === "&123" ||
                               modelData === "Ctrl" || modelData === "❖" || modelData === "Alt" ||
                               modelData === "🎙️" || modelData === "＜" || modelData === "＞" || modelData === "ENG") {
                        console.log("Bấm phím hệ thống: " + modelData)
                    } else {
                        if (infotainmentScreen.isShifted && modelData.length === 1 && modelData >= 'a' && modelData <= 'z') {
                            searchTextInput.text += modelData.toUpperCase()
                            infotainmentScreen.isShifted = false
                        } else {
                            searchTextInput.text += modelData
                        }
                    }
                }
            }
        }
    }
}
