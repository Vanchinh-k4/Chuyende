import QtQuick 2.15

Item {
    // width: 500; height: 300
    Image {
        id: speedlimit
        source: "qrc:/road/Frame33.png"
        scale: 0.3
        transformOrigin: Item.TopLeft

        anchors.top: parent.top
        anchors.left: parent.left
                               // 3. DÙNG SỐ ÂM ĐỂ ĐẨY LÊN TRÊN VÀ SANG TRÁI
        anchors.topMargin: -10    // Số càng âm thì càng trượt lên trên cao
        anchors.leftMargin: 50  // Đẩy xuống 20px so với viền trên
        Text {
            text: "90"
            color: "black"
            font.pixelSize: 100
            font.bold: true
            anchors.horizontalCenter: parent.horizontalCenter

            // 2. CĂN GIỮA DỌC VÀ NHÍCH XUỐNG DƯỚI 1 CHÚT
            anchors.verticalCenter: parent.verticalCenter

            anchors.verticalCenterOffset: 50
        }

    }
    // Mũi tên điều hướng rẽ phải
        Image {
            id: turnRight
            source: "qrc:/road/turn-right.svg" // Kiểm tra lại đúng tên ảnh trong file .qrc nhé

            // Lần này ta dùng width/height trực tiếp thay vì scale để dễ kiểm soát vị trí
            width: 45
            height: 45
            fillMode: Image.PreserveAspectFit

            // Neo lên trên cùng (có thể cho số âm để nhích lên cao giống speedlimit)
            anchors.top: parent.top
            anchors.topMargin: -5

            // CÁCH 1: Đặt mũi tên ở chính giữa con đường (Giống PDF mẫu nhất)
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.horizontalCenterOffset: -30 // Hơi lệch sang trái một chút để chừa chỗ cho chữ

            // CÁCH 2: Nếu bạn khăng khăng muốn nó đứng sát mép speedlimit, hãy mở comment 2 dòng dưới và xóa CÁCH 1 đi:
            // anchors.left: parent.left
            // anchors.leftMargin: 80 // Tăng giảm số này để đẩy nó ra xa speedlimit
        }

        // ==========================================
        // TẶNG KÈM: Thêm chữ khoảng cách "372 m" kế bên mũi tên cho giống PDF 100%
        // ==========================================
        Text {
            id: distanceText
            text: "372 m"
            color: "white"
            font.pixelSize: 20
            font.bold: true

            // Neo vào bên phải của mũi tên
            anchors.left: turnRight.right
            anchors.leftMargin: 10
            anchors.verticalCenter: turnRight.verticalCenter
        }
        // Biểu tượng Vô lăng (Bên phải ngoài cùng)
            Image {
                id: steeringWheel

                // Lưu ý: Hãy kiểm tra lại tên alias trong file resources.qrc của bạn
                // Dựa vào log cũ của bạn, mình đoán nó tên là steering.svg
                source: "qrc:/road/steering.svg"

                width: 60
                height: 60
                fillMode: Image.PreserveAspectFit

                // 1. Neo lên trên cùng cho bằng hàng với mũi tên và biển báo
                anchors.top: parent.top
                anchors.topMargin: -5

                // 2. Neo sát vào lề phải ngoài cùng
                anchors.right: parent.right

                // Dùng số âm nếu bạn muốn nó hơi lấn ra ngoài rìa một chút,
                // hoặc số dương (ví dụ 10) nếu muốn nó xích vào trong
                anchors.rightMargin: 50
            }
    Image {
        id: road
        anchors.fill: parent
        source: "qrc:/road/road3.svg"
        fillMode: Image.Stretch


    // Xe 1 (Làn phải)
    Image {
        id: car1
        width: parent.width * 0.15
        height: parent.height * 0.20
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 70
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.horizontalCenterOffset: 22
        source: "qrc:/road/car.png"
        fillMode: Image.PreserveAspectFit
    }

    // Xe 2 (Làn trái, ở xa)
    Image {
        id: car2
        width: parent.width * 0.10
        height: parent.height * 0.10
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 200
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.horizontalCenterOffset: -18
        source: "qrc:/road/car.png"
        fillMode: Image.PreserveAspectFit
    }


    Row {
            anchors.bottom: parent.bottom
            anchors.left: parent.left
            anchors.bottomMargin: 50// Nhích lên một chút cho khỏi sát mép
            anchors.leftMargin: 100   // Đẩy vào trong một chút
            spacing: 8 // Khoảng cách giữa icon và chữ

            Image {
                source: "qrc:/road/marker.svg" // Icon bản đồ
                width: 18
                height: 18
                fillMode: Image.PreserveAspectFit
                anchors.verticalCenter: parent.verticalCenter // Căn giữa theo chiều dọc của Row
            }

            Text {
                text: "26 KM"
                color: "white"
                font.pixelSize: 18
                font.bold: true
                anchors.verticalCenter: parent.verticalCenter
            }
        }

        // 2. Cụm Đồng hồ + 22 Min (Góc dưới bên phải)
        Row {
            anchors.bottom: parent.bottom
            anchors.right: parent.right
            anchors.bottomMargin: 50
            anchors.rightMargin: 80
            spacing: 8 // Khoảng cách giữa icon và chữ

            Image {
                source: "qrc:/road/clock.svg" // Icon đồng hồ
                width: 18
                height: 18
                fillMode: Image.PreserveAspectFit
                anchors.verticalCenter: parent.verticalCenter
            }

            Text {
                text: "22 Min"
                color: "white"
                font.pixelSize: 18
                font.bold: true
                anchors.verticalCenter: parent.verticalCenter
            }
        }
    }
}