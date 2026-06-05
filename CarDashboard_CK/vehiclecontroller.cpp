#include "vehiclecontroller.h"
#include <QDateTime>

// ============================================================
// MỚI SỬA:
// Các thư viện phục vụ đọc/ghi Serial từ ESP32 và debug ra Application Output.
// ============================================================
#include <QSerialPortInfo>
#include <QDebug>
#include <QStringList>
#include <QIODevice>

VehicleController::VehicleController(QObject *parent) : QObject(parent)
{
    m_tachoValue = 0;
    m_speedValue = 0;
    m_tachoAngle = 147.0;
    m_speedAngle = 147.0;

    m_callCountdownTimer = new QTimer(this);
    m_callCountdownTimer->setInterval(1000);
    connect(m_callCountdownTimer, &QTimer::timeout, this, &VehicleController::onCallCountdownTick);

    m_callDurationTimer = new QTimer(this);
    m_callDurationTimer->setInterval(1000);
    connect(m_callDurationTimer, &QTimer::timeout, this, &VehicleController::onCallDurationTick);

    // ============================================================
    // MỚI SỬA:
    // Tạo danh bạ mặc định cho Phone và Messages.
    // ============================================================
    setupDefaultContacts();

    // ============================================================
    // MỚI SỬA:
    // Khi chương trình Qt chạy, tự mở cổng Serial để nhận/gửi dữ liệu ESP32.
    // ESP32 gửi dữ liệu qua USB Serial với baudrate 115200.
    // ============================================================
    setupEspSerial();
}

VehicleController::~VehicleController() {}

// ============================================================
// Cluster
// ============================================================

void VehicleController::setTachoValue(int value, int maxValue)
{
    if (maxValue <= 0)
        return;

    // ============================================================
    // MỚI SỬA NHẸ:
    // Giới hạn value trong khoảng 0 -> maxValue để ADC từ ESP32 an toàn hơn.
    // Không làm thay đổi cách hoạt động cũ của đồng hồ.
    // ============================================================
    if (value < 0)
        value = 0;

    if (value > maxValue)
        value = maxValue;

    double ratio = static_cast<double>(value) / static_cast<double>(maxValue);

    m_tachoValue = ratio * 8000.0;

    // Kim tachometer: 147° (0 RPM) → 392° (8000 RPM), tổng 245°
    m_tachoAngle = 147.0 + (ratio * 245.0);

    emit tachoValueChanged();
    emit tachoAngleChanged();
}

void VehicleController::setSpeedValue(int value, int maxValue)
{
    if (maxValue <= 0)
        return;

    // ============================================================
    // MỚI SỬA NHẸ:
    // Giới hạn value trong khoảng 0 -> maxValue để ADC từ ESP32 an toàn hơn.
    // Không làm thay đổi cách hoạt động cũ của đồng hồ.
    // ============================================================
    if (value < 0)
        value = 0;

    if (value > maxValue)
        value = maxValue;

    double ratio = static_cast<double>(value) / static_cast<double>(maxValue);

    m_speedValue = ratio * 220.0;

    // Kim speedometer: 147° (0 km/h) → 392° (220 km/h), tổng 245°
    m_speedAngle = 147.0 + (ratio * 245.0);

    emit speedValueChanged();
    emit speedAngleChanged();
}

void VehicleController::toggleLeftTurn()
{
    if (m_hazardActive)
        return;

    m_leftTurnActive = !m_leftTurnActive;

    if (m_leftTurnActive)
        m_rightTurnActive = false;

    emit leftTurnActiveChanged();
    emit rightTurnActiveChanged();

    // ============================================================
    // MỚI SỬA:
    // Gửi trạng thái xi nhan từ Qt về ESP32 để LED phần cứng nháy theo.
    // ============================================================
    sendEspOutputState();
}

void VehicleController::toggleRightTurn()
{
    if (m_hazardActive)
        return;

    m_rightTurnActive = !m_rightTurnActive;

    if (m_rightTurnActive)
        m_leftTurnActive = false;

    emit rightTurnActiveChanged();
    emit leftTurnActiveChanged();

    // ============================================================
    // MỚI SỬA:
    // Gửi trạng thái xi nhan từ Qt về ESP32 để LED phần cứng nháy theo.
    // ============================================================
    sendEspOutputState();
}

void VehicleController::toggleHazard()
{
    m_hazardActive = !m_hazardActive;

    if (m_hazardActive) {
        m_leftTurnActive = false;
        m_rightTurnActive = false;

        emit leftTurnActiveChanged();
        emit rightTurnActiveChanged();
    }

    emit hazardActiveChanged();

    // ============================================================
    // MỚI SỬA:
    // Gửi trạng thái hazard từ Qt về ESP32 để 2 LED xi nhan cùng nháy.
    // ============================================================
    sendEspOutputState();
}

void VehicleController::toggleHiBeam()
{
    m_hiBeamActive = !m_hiBeamActive;

    if (m_hiBeamActive) {
        // ========================================================
        // MỚI SỬA:
        // PHA và COS chỉ được bật 1 trong 2.
        // Bật PHA thì tắt COS.
        // Đèn sương mù giữ nguyên vì FOG bật/tắt riêng.
        // ========================================================
        m_lowBeamActive = false;
    }

    emit hiBeamActiveChanged();
    emit lowBeamActiveChanged();
}

void VehicleController::toggleLowBeam()
{
    m_lowBeamActive = !m_lowBeamActive;

    if (m_lowBeamActive) {
        // ========================================================
        // MỚI SỬA:
        // PHA và COS chỉ được bật 1 trong 2.
        // Bật COS thì tắt PHA.
        // Đèn sương mù giữ nguyên vì FOG bật/tắt riêng.
        // ========================================================
        m_hiBeamActive = false;
    }

    emit lowBeamActiveChanged();
    emit hiBeamActiveChanged();
}

void VehicleController::toggleFogLight()
{
    // ============================================================
    // MỚI SỬA:
    // Đèn sương mù bật/tắt riêng.
    // Không phụ thuộc PHA/COS.
    // Không làm tắt PHA.
    // Không làm tắt COS.
    // ============================================================
    m_fogLightActive = !m_fogLightActive;

    emit fogLightActiveChanged();
}

void VehicleController::toggleOil()
{
    m_oilActive = !m_oilActive;
    emit oilActiveChanged();
}

void VehicleController::toggleBattery()
{
    m_batteryActive = !m_batteryActive;
    emit batteryActiveChanged();
}

void VehicleController::setDriveMode(int mode)
{
    if (mode < 0 || mode > 2)
        return;

    if (m_driveMode == mode)
        return;

    m_driveMode = mode;
    emit driveModeChanged();

    // ============================================================
    // MỚI SỬA:
    // Khi chọn chế độ lái từ HMI, gửi mode mới xuống ESP32-C3.
    // HMI chọn trực tiếp NORMAL / AUTO / SPORT.
    // Nút vật lý ESP32-C3 vẫn đổi tuần tự riêng.
    // ============================================================
    sendEspOutputState();
}

// ============================================================
// MỚI SỬA:
// KHU VỰC ĐỌC/GHI DỮ LIỆU ESP32 QUA SERIAL
//
// ESP32 gửi lên Qt dạng:
// L=0,R=1,H=0,M=2,T=2048,S=3200,CALL=0,MSG=0
//
// Qt gửi ngược về ESP32 dạng:
// OUT:L=0,R=1,H=0,M=2,CLED=1
//
// L/R/H  = trạng thái xi nhan/hazard trên Cluster
// M      = chế độ lái: 0 NORMAL, 1 AUTO, 2 SPORT
// CLED   = trạng thái đang nghe máy trên HMI
// ============================================================

void VehicleController::setupEspSerial()
{
    m_espSerial = new QSerialPort(this);

    QString selectedPortName;

    const QList<QSerialPortInfo> ports = QSerialPortInfo::availablePorts();

    qDebug() << "Danh sach cong Serial dang co:";

    for (const QSerialPortInfo &info : ports) {
        qDebug() << "Port:" << info.portName()
        << "| Description:" << info.description()
        << "| Manufacturer:" << info.manufacturer();

        QString text = (info.portName() + " " + info.description() + " " + info.manufacturer()).toLower();

        // ============================================================
        // MỚI SỬA:
        // Tự tìm ESP32 theo các chip USB Serial phổ biến:
        // CH340 / CH341 / CP210x / Silicon Labs / USB Serial.
        // Nếu máy bạn có nhiều cổng COM, chương trình sẽ ưu tiên cổng giống ESP32.
        // ============================================================
        if (selectedPortName.isEmpty() &&
            (text.contains("ch340") ||
             text.contains("ch341") ||
             text.contains("cp210") ||
             text.contains("silicon") ||
             text.contains("usb serial") ||
             text.contains("uart"))) {
            selectedPortName = info.portName();
        }
    }

    // Nếu không nhận diện được ESP32, lấy tạm cổng Serial đầu tiên
    if (selectedPortName.isEmpty() && !ports.isEmpty()) {
        selectedPortName = ports.first().portName();
    }

    if (selectedPortName.isEmpty()) {
        qDebug() << "Khong tim thay cong Serial nao. Hay cam ESP32 vao USB.";
        return;
    }

    m_espSerial->setPortName(selectedPortName);
    m_espSerial->setBaudRate(QSerialPort::Baud115200);
    m_espSerial->setDataBits(QSerialPort::Data8);
    m_espSerial->setParity(QSerialPort::NoParity);
    m_espSerial->setStopBits(QSerialPort::OneStop);
    m_espSerial->setFlowControl(QSerialPort::NoFlowControl);

    connect(m_espSerial, &QSerialPort::readyRead,
            this, &VehicleController::onEspSerialReadyRead);

    // ============================================================
    // MỚI SỬA:
    // Đổi từ ReadOnly sang ReadWrite.
    // ReadOnly chỉ nhận được dữ liệu ESP32 -> Qt.
    // ReadWrite cho phép Qt gửi dữ liệu ngược về ESP32 để bật LED.
    // ============================================================
    if (!m_espSerial->open(QIODevice::ReadWrite)) {
        qDebug() << "Khong mo duoc ESP32 Serial:" << selectedPortName
                 << "| Loi:" << m_espSerial->errorString();
        return;
    }

    qDebug() << "Da ket noi ESP32 Serial:" << selectedPortName;

    // ============================================================
    // MỚI SỬA:
    // Khi vừa kết nối, gửi trạng thái ban đầu về ESP32 để tắt LED.
    // ============================================================
    sendEspOutputState();
}

void VehicleController::sendEspOutputState()
{
    if (!m_espSerial || !m_espSerial->isOpen() || !m_espSerial->isWritable()) {
        return;
    }

    // ============================================================
    // MỚI SỬA:
    // Gửi trạng thái từ Qt về ESP32.
    //
    // OUT:L=1,R=0,H=0,M=2,CLED=1
    //
    // L/R/H lấy từ Cluster.
    // M là chế độ lái hiện tại.
    // CLED chỉ sáng khi đang nghe máy: m_callActive == true.
    // ============================================================
    QByteArray data;

    data.append("OUT:L=");
    data.append(m_leftTurnActive ? "1" : "0");

    data.append(",R=");
    data.append(m_rightTurnActive ? "1" : "0");

    data.append(",H=");
    data.append(m_hazardActive ? "1" : "0");

    // ============================================================
    // MỚI SỬA:
    // Gửi thêm chế độ lái xuống ESP32-C3.
    // M=0 NORMAL, M=1 AUTO, M=2 SPORT.
    // ============================================================
    data.append(",M=");
    data.append(QByteArray::number(m_driveMode));

    data.append(",CLED=");
    data.append(m_callActive ? "1" : "0");

    data.append("\n");

    m_espSerial->write(data);
    m_espSerial->flush();

    qDebug() << "QT TO ESP32:" << QString::fromUtf8(data).trimmed();
}

void VehicleController::onEspSerialReadyRead()
{
    if (!m_espSerial)
        return;

    m_espSerialBuffer.append(m_espSerial->readAll());

    // ESP32 gửi mỗi dòng kết thúc bằng Serial.println(), tức có '\n'
    while (m_espSerialBuffer.contains('\n')) {
        int index = m_espSerialBuffer.indexOf('\n');

        QByteArray lineData = m_espSerialBuffer.left(index).trimmed();
        m_espSerialBuffer.remove(0, index + 1);

        QString line = QString::fromUtf8(lineData);

        if (!line.isEmpty()) {
            processEspLine(line);
        }
    }
}

void VehicleController::processEspLine(const QString &line)
{
    // Ví dụ line nhận được:
    // L=0,R=1,H=0,M=2,T=2048,S=3200,CALL=0,MSG=0,BR=1,BL=1,BH=1,BM=1,BC=1,BMSG=1
    qDebug() << "ESP32 DATA:" << line;

    QStringList parts = line.split(",", Qt::SkipEmptyParts);

    bool hasLeftTurn = false;
    bool hasRightTurn = false;
    bool hasHazard = false;

    bool leftTurnFromEsp = false;
    bool rightTurnFromEsp = false;
    bool hazardFromEsp = false;

    int driveModeFromEsp = -1;
    int tachoAdc = -1;
    int speedAdc = -1;

    // ============================================================
    // MỚI SỬA:
    // CALL=1 là nút vật lý trên ESP32 yêu cầu tạo cuộc gọi đến.
    // MSG=1 là nút vật lý trên ESP32 yêu cầu tạo tin nhắn đến.
    // ============================================================
    bool callRequestFromEsp = false;
    bool messageRequestFromEsp = false;

    for (const QString &part : parts) {
        QStringList keyValue = part.split("=", Qt::SkipEmptyParts);

        if (keyValue.size() != 2)
            continue;

        QString key = keyValue[0].trimmed();
        QString value = keyValue[1].trimmed();

        if (key == "L") {
            hasLeftTurn = true;
            leftTurnFromEsp = (value.toInt() == 1);
        } else if (key == "R") {
            hasRightTurn = true;
            rightTurnFromEsp = (value.toInt() == 1);
        } else if (key == "H") {
            hasHazard = true;
            hazardFromEsp = (value.toInt() == 1);
        } else if (key == "M") {
            driveModeFromEsp = value.toInt();
        } else if (key == "T") {
            tachoAdc = value.toInt();
        } else if (key == "S") {
            speedAdc = value.toInt();
        } else if (key == "CALL") {
            callRequestFromEsp = (value.toInt() == 1);
        } else if (key == "MSG") {
            messageRequestFromEsp = (value.toInt() == 1);
        }
    }

    bool outputStateChanged = false;

    // ============================================================
    // ESP32 điều khiển hazard / cảnh báo.
    // Nếu H=1 thì bật hazard và tắt xi nhan trái/phải riêng.
    // Nếu H=0 thì tắt hazard.
    // ============================================================
    if (hasHazard) {
        bool leftChanged = false;
        bool rightChanged = false;
        bool hazardChanged = false;

        if (m_hazardActive != hazardFromEsp) {
            m_hazardActive = hazardFromEsp;
            hazardChanged = true;
            outputStateChanged = true;
        }

        if (m_hazardActive) {
            if (m_leftTurnActive) {
                m_leftTurnActive = false;
                leftChanged = true;
                outputStateChanged = true;
            }

            if (m_rightTurnActive) {
                m_rightTurnActive = false;
                rightChanged = true;
                outputStateChanged = true;
            }
        }

        if (hazardChanged)
            emit hazardActiveChanged();

        if (leftChanged)
            emit leftTurnActiveChanged();

        if (rightChanged)
            emit rightTurnActiveChanged();
    }

    // ============================================================
    // ESP32 điều khiển xi nhan trái/phải.
    // Nếu hazard đang bật thì bỏ qua xi nhan riêng.
    // Nếu L=1 thì tắt R.
    // Nếu R=1 thì tắt L.
    // ============================================================
    if (!m_hazardActive) {
        bool leftChanged = false;
        bool rightChanged = false;

        if (hasLeftTurn && m_leftTurnActive != leftTurnFromEsp) {
            m_leftTurnActive = leftTurnFromEsp;
            leftChanged = true;
            outputStateChanged = true;

            if (m_leftTurnActive && m_rightTurnActive) {
                m_rightTurnActive = false;
                rightChanged = true;
                outputStateChanged = true;
            }
        }

        if (hasRightTurn && m_rightTurnActive != rightTurnFromEsp) {
            m_rightTurnActive = rightTurnFromEsp;
            rightChanged = true;
            outputStateChanged = true;

            if (m_rightTurnActive && m_leftTurnActive) {
                m_leftTurnActive = false;
                leftChanged = true;
                outputStateChanged = true;
            }
        }

        if (leftChanged)
            emit leftTurnActiveChanged();

        if (rightChanged)
            emit rightTurnActiveChanged();
    }

    // ============================================================
    // ESP32 điều khiển chế độ lái.
    // M=0 NORMAL, M=1 AUTO, M=2 SPORT.
    // ============================================================
    if (driveModeFromEsp >= 0 && driveModeFromEsp <= 2) {
        if (m_driveMode != driveModeFromEsp) {
            m_driveMode = driveModeFromEsp;
            emit driveModeChanged();
        }
    }

    // ============================================================
    // GPIO ADC của ESP32-C3 điều khiển kim tachometer.
    // ESP32 gửi ADC 12-bit: 0 -> 4095.
    // ============================================================
    if (tachoAdc >= 0) {
        setTachoValue(tachoAdc, 4095);
    }

    // ============================================================
    // GPIO ADC của ESP32-C3 điều khiển kim speedometer.
    // ESP32 gửi ADC 12-bit: 0 -> 4095.
    // ============================================================
    if (speedAdc >= 0) {
        setSpeedValue(speedAdc, 4095);
    }

    // ============================================================
    // MỚI SỬA:
    // Nút vật lý trên ESP32 tạo cuộc gọi đến trong HMI.
    // Dùng lại hàm simulateIncomingCall().
    // ============================================================
    if (callRequestFromEsp) {
        simulateIncomingCall("Nguyễn Văn A", "0912 345 678");
    }

    // ============================================================
    // MỚI SỬA:
    // Nút vật lý trên ESP32 tạo tin nhắn đến trong HMI.
    // Dùng lại hàm simulateMessage().
    // ============================================================
    if (messageRequestFromEsp) {
        simulateMessage("ESP32", "Tin nhắn được gửi từ nút vật lý");
    }

    // ============================================================
    // MỚI SỬA:
    // Nếu ESP32 làm thay đổi trạng thái xi nhan/hazard trên Cluster,
    // Qt gửi lại trạng thái đó về ESP32 để LED phần cứng nháy theo.
    // Đây là vòng chứng minh dữ liệu 2 chiều.
    // ============================================================
    if (outputStateChanged) {
        sendEspOutputState();
    }
}

// ============================================================
// HMI: Call / Contacts / Call history
// ============================================================

void VehicleController::setupDefaultContacts()
{
    m_contactList.clear();

    QVariantMap c1;
    c1["name"] = "Nguyễn Văn A";
    c1["number"] = "0912 345 678";
    c1["type"] = "Mobile";
    m_contactList.append(c1);

    QVariantMap c2;
    c2["name"] = "Trần Thị B";
    c2["number"] = "0988 765 432";
    c2["type"] = "Mobile";
    m_contactList.append(c2);

    QVariantMap c3;
    c3["name"] = "Lê Văn C";
    c3["number"] = "0977 111 222";
    c3["type"] = "Work";
    m_contactList.append(c3);

    QVariantMap c4;
    c4["name"] = "Alice";
    c4["number"] = "+1 415 555";
    c4["type"] = "Friend";
    m_contactList.append(c4);

    emit contactListChanged();
}

QString VehicleController::formatCallDuration(int seconds) const
{
    if (seconds <= 0)
        return "";

    int minute = seconds / 60;
    int second = seconds % 60;

    return QString("%1:%2")
        .arg(minute, 2, 10, QChar('0'))
        .arg(second, 2, 10, QChar('0'));
}

void VehicleController::addCallHistory(const QString &name,
                                       const QString &number,
                                       const QString &status,
                                       int durationSeconds,
                                       bool read)
{
    QVariantMap call;

    call["name"] = name;
    call["number"] = number;
    call["time"] = QDateTime::currentDateTime().toString("hh:mm");
    call["status"] = status;
    call["duration"] = formatCallDuration(durationSeconds);
    call["read"] = read;

    m_callHistoryList.prepend(call);

    emit callHistoryListChanged();
}

void VehicleController::recomputeMissedCallsFromHistory()
{
    m_missedCallList.clear();
    m_missedCallCount = 0;

    for (const QVariant &v : m_callHistoryList) {
        QVariantMap call = v.toMap();

        QString status = call["status"].toString();
        bool read = call["read"].toBool();

        if ((status == "Nhỡ" || status == "Từ chối") && !read) {
            m_missedCallList.append(call);
            m_missedCallCount++;
        }
    }

    m_callLedActive = (m_missedCallCount > 0 || m_callPopupVisible || m_callActive);

    emit missedCallListChanged();
    emit missedCallCountChanged();
    emit callLedActiveChanged();
}

void VehicleController::simulateIncomingCall(const QString &name, const QString &number)
{
    if (m_callPopupVisible || m_callActive)
        return;

    m_currentCallOutgoing = false;

    m_callerName = name;
    m_callerNumber = number;
    m_callCountdown = 30;
    m_callPopupVisible = true;
    m_callLedActive = true;

    emit callerNameChanged();
    emit callerNumberChanged();
    emit callCountdownChanged();
    emit callPopupVisibleChanged();
    emit callLedActiveChanged();

    m_callCountdownTimer->start();

    // Có cuộc gọi đến nhưng chưa nghe máy thì LED phần cứng cuộc gọi chưa sáng.
    // LED phần cứng chỉ sáng khi m_callActive = true trong answerCall().
    sendEspOutputState();
}

void VehicleController::startOutgoingCall(const QString &name, const QString &number)
{
    if (m_callPopupVisible || m_callActive)
        return;

    m_currentCallOutgoing = true;

    m_callerName = name;
    m_callerNumber = number;
    m_callDuration = 0;
    m_callActive = true;
    m_callLedActive = true;

    emit callerNameChanged();
    emit callerNumberChanged();
    emit callDurationChanged();
    emit callActiveChanged();
    emit callLedActiveChanged();

    m_callDurationTimer->start();

    sendEspOutputState();
}

void VehicleController::answerCall()
{
    if (!m_callPopupVisible)
        return;

    m_callCountdownTimer->stop();

    m_callPopupVisible = false;
    m_callActive = true;
    m_callDuration = 0;
    m_currentCallOutgoing = false;
    m_callLedActive = true;

    emit callPopupVisibleChanged();
    emit callActiveChanged();
    emit callDurationChanged();
    emit callLedActiveChanged();

    m_callDurationTimer->start();

    // Khi đang nghe máy, gửi CLED=1 về ESP32 để bật LED cuộc gọi.
    sendEspOutputState();
}

void VehicleController::rejectIncomingCall(const QString &status)
{
    if (!m_callPopupVisible)
        return;

    m_callCountdownTimer->stop();

    m_callPopupVisible = false;

    addCallHistory(m_callerName, m_callerNumber, status, 0, false);
    recomputeMissedCallsFromHistory();

    emit callPopupVisibleChanged();

    sendEspOutputState();
}

void VehicleController::rejectCall()
{
    rejectIncomingCall("Từ chối");
}

void VehicleController::endCall()
{
    if (!m_callActive)
        return;

    m_callDurationTimer->stop();

    QString status = m_currentCallOutgoing ? "Đã gọi" : "Đã nghe";

    addCallHistory(m_callerName, m_callerNumber, status, m_callDuration, true);

    m_callActive = false;
    m_callDuration = 0;
    m_callLedActive = (m_missedCallCount > 0);

    emit callActiveChanged();
    emit callDurationChanged();
    emit callLedActiveChanged();

    // Kết thúc nghe máy, gửi CLED=0 về ESP32 để tắt LED cuộc gọi.
    sendEspOutputState();
}

void VehicleController::clearCallHistory()
{
    m_callHistoryList.clear();
    m_missedCallList.clear();
    m_missedCallCount = 0;
    m_callLedActive = (m_callPopupVisible || m_callActive);

    emit callHistoryListChanged();
    emit missedCallListChanged();
    emit missedCallCountChanged();
    emit callLedActiveChanged();

    sendEspOutputState();
}

void VehicleController::removeCallHistory(int index)
{
    if (index < 0 || index >= m_callHistoryList.size())
        return;

    m_callHistoryList.removeAt(index);

    emit callHistoryListChanged();

    recomputeMissedCallsFromHistory();
}

void VehicleController::markCallHistoryRead(int index)
{
    if (index < 0 || index >= m_callHistoryList.size())
        return;

    QVariantMap call = m_callHistoryList[index].toMap();

    if (call["read"].toBool())
        return;

    call["read"] = true;
    m_callHistoryList.replace(index, call);

    emit callHistoryListChanged();

    recomputeMissedCallsFromHistory();
}

void VehicleController::clearMissedCalls()
{
    for (int i = 0; i < m_callHistoryList.size(); i++) {
        QVariantMap call = m_callHistoryList[i].toMap();
        QString status = call["status"].toString();

        if (status == "Nhỡ" || status == "Từ chối") {
            call["read"] = true;
            m_callHistoryList.replace(i, call);
        }
    }

    emit callHistoryListChanged();

    recomputeMissedCallsFromHistory();
}

void VehicleController::removeMissedCall(int index)
{
    if (index < 0 || index >= m_missedCallList.size())
        return;

    QVariantMap target = m_missedCallList[index].toMap();

    for (int i = 0; i < m_callHistoryList.size(); i++) {
        QVariantMap call = m_callHistoryList[i].toMap();

        if (call["name"].toString() == target["name"].toString() &&
            call["number"].toString() == target["number"].toString() &&
            call["time"].toString() == target["time"].toString()) {
            m_callHistoryList.removeAt(i);
            break;
        }
    }

    emit callHistoryListChanged();

    recomputeMissedCallsFromHistory();
}

void VehicleController::markMissedCallRead(int index)
{
    if (index < 0 || index >= m_missedCallList.size())
        return;

    QVariantMap target = m_missedCallList[index].toMap();

    for (int i = 0; i < m_callHistoryList.size(); i++) {
        QVariantMap call = m_callHistoryList[i].toMap();

        if (call["name"].toString() == target["name"].toString() &&
            call["number"].toString() == target["number"].toString() &&
            call["time"].toString() == target["time"].toString()) {
            call["read"] = true;
            m_callHistoryList.replace(i, call);
            break;
        }
    }

    emit callHistoryListChanged();

    recomputeMissedCallsFromHistory();
}

void VehicleController::onCallCountdownTick()
{
    m_callCountdown--;

    emit callCountdownChanged();

    if (m_callCountdown <= 0) {
        // Hết thời gian chờ chuyển thành cuộc gọi nhỡ
        rejectIncomingCall("Nhỡ");
    }
}

void VehicleController::onCallDurationTick()
{
    m_callDuration++;

    emit callDurationChanged();
}

// ============================================================
// HMI: Message
// ============================================================

void VehicleController::simulateMessage(const QString &sender, const QString &content)
{
    QVariantMap msg;

    msg["id"] = m_msgIdCounter++;
    msg["sender"] = sender;
    msg["content"] = content;
    msg["time"] = QDateTime::currentDateTime().toString("hh:mm");
    msg["read"] = false;

    // Thêm tin nhắn mới vào đầu danh sách hiển thị
    m_activeMessages.prepend(msg);

    // Giới hạn hiển thị tối đa 3 thông báo trên màn hình
    if (m_activeMessages.size() > 3) {
        QVariantMap oldestMsg = m_activeMessages.takeLast().toMap();

        m_allMessages.prepend(oldestMsg);
        m_unreadMsgCount++;
        m_msgLedActive = true;

        emit unreadMsgCountChanged();
        emit msgLedActiveChanged();
        emit allMessagesChanged();
    }

    emit activeMessagesChanged();
}

void VehicleController::dismissMessage(int index)
{
    if (index < 0 || index >= m_activeMessages.size())
        return;

    // Khi bị timeout hoặc nhấn nút X -> vào mục chưa đọc
    QVariantMap msg = m_activeMessages.takeAt(index).toMap();

    m_allMessages.prepend(msg);
    m_unreadMsgCount++;
    m_msgLedActive = true;

    emit activeMessagesChanged();
    emit allMessagesChanged();
    emit unreadMsgCountChanged();
    emit msgLedActiveChanged();
}

void VehicleController::readMessageFromPopup(int index)
{
    if (index < 0 || index >= m_activeMessages.size())
        return;

    // Khi click trực tiếp vào popup -> đã đọc
    QVariantMap msg = m_activeMessages.takeAt(index).toMap();

    msg["read"] = true;
    m_allMessages.prepend(msg);

    emit activeMessagesChanged();
    emit allMessagesChanged();
}

void VehicleController::markMessageRead(int index)
{
    if (index < 0 || index >= m_allMessages.size())
        return;

    QVariantMap msg = m_allMessages[index].toMap();

    if (msg["read"].toBool())
        return;

    msg["read"] = true;
    m_allMessages.replace(index, msg);

    m_unreadMsgCount--;

    if (m_unreadMsgCount <= 0) {
        m_unreadMsgCount = 0;
        m_msgLedActive = false;

        emit msgLedActiveChanged();
    }

    emit allMessagesChanged();
    emit unreadMsgCountChanged();
}

void VehicleController::markAllMessagesRead()
{
    m_allMessages.clear();
    m_activeMessages.clear();
    m_unreadMsgCount = 0;
    m_msgLedActive = false;

    emit allMessagesChanged();
    emit activeMessagesChanged();
    emit unreadMsgCountChanged();
    emit msgLedActiveChanged();
}

void VehicleController::removeMessage(int index)
{
    if (index < 0 || index >= m_allMessages.size())
        return;

    m_allMessages.removeAt(index);

    // Tính lại số tin nhắn chưa đọc
    int unreadCount = 0;

    for (const QVariant &v : m_allMessages) {
        if (!v.toMap()["read"].toBool())
            unreadCount++;
    }

    m_unreadMsgCount = unreadCount;

    if (m_unreadMsgCount == 0)
        m_msgLedActive = false;

    emit allMessagesChanged();
    emit unreadMsgCountChanged();
    emit msgLedActiveChanged();
}
