#include "dashboardcontroller.h"
#include <QSerialPortInfo>
#include <QDebug>
#include <QtMath>
#include <QTime>

// --- 1. LIFE CYCLE & INITIALIZATION ---
DashboardController::DashboardController(QObject *parent)
    : QObject(parent),
      m_speedValue(0.0),
      m_speedAngle(-135.0),
      m_tachoValue(0.0),
      m_tachoAngle(-135.0),
      m_leftTurnState(false),
      m_rightTurnState(false),
      m_batteryState(true),
      m_engineState(false),
      m_seatbeltState(false),
      m_aslState(false),
      m_hazardState(false),
      m_phaState(false),
      m_cosState(false),
      m_fogState(false),
      m_doorState(false),
      m_warningActive(false),
      m_warningText(""),
      m_blinkFlag(false),
      m_batteryValue(100),
      m_flTireState(false),
      m_frTireState(false),
      m_rlTireState(false),
      m_rrTireState(false),
      m_flDoorState(false),
      m_frDoorState(false),
      m_rlDoorState(false),
      m_rrDoorState(false),
      m_wasWarningActive(true),
      m_isStartupAnimating(false),
      m_startupFrameCounter(0),
      m_targetSpeed(0),
      m_targetEnergy(0)
{
    // --- 1.1. TIMERS CONFIGURATION ---
    // Animation timer (60fps ~16ms)
    animationTimer = new QTimer(this);
    connect(animationTimer, &QTimer::timeout, this, &DashboardController::updateAnimation);
    animationTimer->start(16);

    // Blink timer (500ms)
    blinkTimer = new QTimer(this);
    connect(blinkTimer, &QTimer::timeout, this, &DashboardController::blinkSignals);
    blinkTimer->start(500);

    // --- 1.2. SERIAL PORT SETUP ---
    serial = new QSerialPort(this);
    QString portName = "";
    const auto infos = QSerialPortInfo::availablePorts();
    for (const QSerialPortInfo &info : infos) {
        qDebug() << "Tìm thấy cổng Serial:" << info.portName() << "-" << info.description();
        if (info.portName().contains("USB") || info.portName().contains("ACM") ||
            info.description().contains("USB") || info.description().contains("Serial")) {
            portName = info.portName();
            break;
        }
    }
    if (portName.isEmpty() && !infos.isEmpty()) {
        portName = infos.first().portName();
    }

    if (!portName.isEmpty()) {
        serial->setPortName(portName);
        serial->setBaudRate(QSerialPort::Baud115200);
        serial->setDataBits(QSerialPort::Data8);
        serial->setParity(QSerialPort::NoParity);
        serial->setStopBits(QSerialPort::OneStop);
        serial->setFlowControl(QSerialPort::NoFlowControl);
        if (serial->open(QIODevice::ReadWrite)) {
            qDebug() << "Đã mở cổng Serial:" << portName << "thành công!";
        } else {
            qDebug() << "Không thể mở cổng Serial:" << portName << "Lỗi:" << serial->errorString();
        }
    } else {
        qDebug() << "Không tìm thấy cổng Serial kết nối vi điều khiển!";
    }

    connect(serial, &QSerialPort::readyRead, this, &DashboardController::readSerialData);
}

DashboardController::~DashboardController()
{
    if (serial && serial->isOpen()) {
        serial->close();
    }
}

// --- 2. SETTERS WITH SIGNAL EMISSIONS ---
void DashboardController::setSpeedValue(double val) {
    if (m_speedValue != val) {
        m_speedValue = val;
        emit speedValueChanged();
    }
}

void DashboardController::setSpeedAngle(double val) {
    if (m_speedAngle != val) {
        m_speedAngle = val;
        emit speedAngleChanged();
    }
}

void DashboardController::setTachoValue(double val) {
    if (m_tachoValue != val) {
        m_tachoValue = val;
        emit tachoValueChanged();
    }
}

void DashboardController::setTachoAngle(double val) {
    if (m_tachoAngle != val) {
        m_tachoAngle = val;
        emit tachoAngleChanged();
    }
}

void DashboardController::setLeftTurnState(bool val) {
    if (m_leftTurnState != val) {
        m_leftTurnState = val;
        emit leftTurnStateChanged();
    }
}

void DashboardController::setRightTurnState(bool val) {
    if (m_rightTurnState != val) {
        m_rightTurnState = val;
        emit rightTurnStateChanged();
    }
}

void DashboardController::setBatteryState(bool val) {
    if (m_batteryState != val) {
        m_batteryState = val;
        emit batteryStateChanged();
    }
}

void DashboardController::setEngineState(bool val) {
    if (m_engineState != val) {
        m_engineState = val;
        emit engineStateChanged();
    }
}

void DashboardController::setSeatbeltState(bool val) {
    if (m_seatbeltState != val) {
        m_seatbeltState = val;
        emit seatbeltStateChanged();
    }
}

void DashboardController::setAslState(bool val) {
    if (m_aslState != val) {
        m_aslState = val;
        emit aslStateChanged();
    }
}

void DashboardController::setHazardState(bool val) {
    if (m_hazardState != val) {
        m_hazardState = val;
        emit hazardStateChanged();
    }
}

void DashboardController::setPhaState(bool val) {
    if (m_phaState != val) {
        m_phaState = val;
        emit phaStateChanged();
    }
}

void DashboardController::setCosState(bool val) {
    if (m_cosState != val) {
        m_cosState = val;
        emit cosStateChanged();
    }
}

void DashboardController::setFogState(bool val) {
    if (m_fogState != val) {
        m_fogState = val;
        emit fogStateChanged();
    }
}

void DashboardController::setDoorState(bool val) {
    if (m_doorState != val) {
        m_doorState = val;
        emit doorStateChanged();
    }
}

void DashboardController::setWarningActive(bool val) {
    if (m_warningActive != val) {
        m_warningActive = val;
        emit warningActiveChanged();
    }
}

void DashboardController::setWarningText(const QString &val) {
    if (m_warningText != val) {
        m_warningText = val;
        emit warningTextChanged();
    }
}

void DashboardController::setBlinkFlag(bool val) {
    if (m_blinkFlag != val) {
        m_blinkFlag = val;
        emit blinkFlagChanged();
    }
}

void DashboardController::setBatteryValue(int val) {
    if (m_batteryValue != val) {
        m_batteryValue = val;
        emit batteryValueChanged();
    }
}

void DashboardController::setFlTireState(bool val) {
    if (m_flTireState != val) {
        m_flTireState = val;
        emit flTireStateChanged();
    }
}

void DashboardController::setFrTireState(bool val) {
    if (m_frTireState != val) {
        m_frTireState = val;
        emit frTireStateChanged();
    }
}

void DashboardController::setRlTireState(bool val) {
    if (m_rlTireState != val) {
        m_rlTireState = val;
        emit rlTireStateChanged();
    }
}

void DashboardController::setRrTireState(bool val) {
    if (m_rrTireState != val) {
        m_rrTireState = val;
        emit rrTireStateChanged();
    }
}

void DashboardController::setFlDoorState(bool val) {
    if (m_flDoorState != val) {
        m_flDoorState = val;
        emit flDoorStateChanged();
    }
}

void DashboardController::setFrDoorState(bool val) {
    if (m_frDoorState != val) {
        m_frDoorState = val;
        emit frDoorStateChanged();
    }
}

void DashboardController::setRlDoorState(bool val) {
    if (m_rlDoorState != val) {
        m_rlDoorState = val;
        emit rlDoorStateChanged();
    }
}

void DashboardController::setRrDoorState(bool val) {
    if (m_rrDoorState != val) {
        m_rrDoorState = val;
        emit rrDoorStateChanged();
    }
}

void DashboardController::toggleFlTire() {
    setFlTireState(!m_flTireState);
    setAslState(m_flTireState || m_frTireState || m_rlTireState || m_rrTireState);
    updateWarningState();
    sendSerialCommand();
}

void DashboardController::toggleFrTire() {
    setFrTireState(!m_frTireState);
    setAslState(m_flTireState || m_frTireState || m_rlTireState || m_rrTireState);
    updateWarningState();
    sendSerialCommand();
}

void DashboardController::toggleRlTire() {
    setRlTireState(!m_rlTireState);
    setAslState(m_flTireState || m_frTireState || m_rlTireState || m_rrTireState);
    updateWarningState();
    sendSerialCommand();
}

void DashboardController::toggleRrTire() {
    setRrTireState(!m_rrTireState);
    setAslState(m_flTireState || m_frTireState || m_rlTireState || m_rrTireState);
    updateWarningState();
    sendSerialCommand();
}

void DashboardController::toggleFlDoor() {
    setFlDoorState(!m_flDoorState);
    setDoorState(m_flDoorState || m_frDoorState || m_rlDoorState || m_rrDoorState);
    updateWarningState();
    sendSerialCommand();
}

void DashboardController::toggleFrDoor() {
    setFrDoorState(!m_frDoorState);
    setDoorState(m_flDoorState || m_frDoorState || m_rlDoorState || m_rrDoorState);
    updateWarningState();
    sendSerialCommand();
}

void DashboardController::toggleRlDoor() {
    setRlDoorState(!m_rlDoorState);
    setDoorState(m_flDoorState || m_frDoorState || m_rlDoorState || m_rrDoorState);
    updateWarningState();
    sendSerialCommand();
}

void DashboardController::toggleRrDoor() {
    setRrDoorState(!m_rrDoorState);
    setDoorState(m_flDoorState || m_frDoorState || m_rlDoorState || m_rrDoorState);
    updateWarningState();
    sendSerialCommand();
}

void DashboardController::setBatteryFromSlider(double sliderPosition, double sliderWidth) {
    const double safeWidth = sliderWidth > 0.0 ? sliderWidth : 1.0;
    const double ratio = clamp(sliderPosition / safeWidth, 0.0, 1.0);
    const int battery = ratio * 100.0;
    setBatteryValue(battery);
    setBatteryState(battery > 0);
}

// --- 3. SERIAL DATA PROCESSING ---
void DashboardController::readSerialData()
{
    static QByteArray buffer;
    buffer.append(serial->readAll());

    while (buffer.contains('\n')) {
        int newlineIndex = buffer.indexOf('\n');
        QByteArray line = buffer.left(newlineIndex).trimmed();
        buffer.remove(0, newlineIndex + 1);

        QString dataStr = QString::fromUtf8(line);
        if (dataStr.startsWith("DATA:")) {
            QString payload = dataStr.mid(5); // Remove "DATA:"
            QStringList values = payload.split(',');
            if (values.size() >= 11) {
                // --- 3.1. PARSE SERIAL RAW DATA ---
                int valueTour   = values[0].toInt();
                int valueSpeed  = values[1].toInt();
                int leftTurn    = values[2].toInt();
                int rightTurn   = values[3].toInt();
                int pha         = values[4].toInt();
                int cos         = values[5].toInt();
                int sm          = values[6].toInt();
                int asl         = values[7].toInt();
                int hazard      = values[8].toInt();
                int door        = values[9].toInt();
                int seatbelt    = values[10].toInt();

                // --- 3.2. SPEEDOMETER & ENERGY CALCULATIONS (VR_SPEED) ---
                int speed = (valueSpeed * 240) / 4095;
                int energy = (valueSpeed * 150) / 4095;

                m_targetSpeed = speed;
                m_targetEnergy = energy;

                // Only update gauge properties directly if startup animation is not running
                if (!m_isStartupAnimating) {
                    setSpeedValue(speed);
                    setSpeedAngle(-135.0 + (speed * 270.0) / 240.0); // Map 0-240 to -135 to +135
                    setTachoValue(energy);
                    setTachoAngle(-135.0 + (energy * 270.0) / 150.0); // Map 0-150 to -135 to +135
                }

                // --- 3.3. BATTERY STATUS (VR_TOUR) ---
                int battery = (valueTour * 100) / 4095;
                setBatteryValue(battery);
                setBatteryState(battery > 0);

                // --- 3.4. UPDATE INDICATOR STATUSES ---
                setLeftTurnState(leftTurn == 1);
                setRightTurnState(rightTurn == 1);
                setSeatbeltState(seatbelt == 1);
                setAslState(asl == 1);
                setHazardState(hazard == 1);
                setPhaState(pha == 1);
                setCosState(cos == 1);
                setFogState(sm == 1);
                setDoorState(door == 1);

                // Propagate ASL (tire warning) and door open status from serial to individual wheels/doors
                setFlTireState(asl == 1);
                setFrTireState(asl == 1);
                setRlTireState(asl == 1);
                setRrTireState(asl == 1);

                setFlDoorState(door == 1);
                setFrDoorState(door == 1);
                setRlDoorState(door == 1);
                setRrDoorState(door == 1);

                // --- 3.5. DYNAMIC WARNINGS LOGIC ---
                bool hasWarning = (seatbelt == 1 || door == 1 || asl == 1);

                if (seatbelt == 1) {
                    setWarningActive(true);
                    setWarningText("VUI LÒNG THẮT\nDÂY AN TOÀN");
                } else if (door == 1) {
                    setWarningActive(true);
                    setWarningText("CỬA CHƯA ĐÓNG");
                } else if (asl == 1) {
                    setWarningActive(true);
                    setWarningText("LỐP XE GẶP SỰ CỐ");
                } else {
                    setWarningActive(false);
                    setWarningText("");
                }

                // --- 3.6. STARTUP SEQUENCE TRIGGER ---
                if (!hasWarning && m_wasWarningActive && !m_isStartupAnimating) {
                    m_isStartupAnimating = true;
                    m_startupFrameCounter = 0;
                }
                m_wasWarningActive = hasWarning;
            }
        }
    }
}

void DashboardController::sendSerialCommand()
{
    if (!serial || !serial->isOpen()) return;

    int leftTurn = m_leftTurnState ? 1 : 0;
    int rightTurn = m_rightTurnState ? 1 : 0;
    int pha = m_phaState ? 1 : 0;
    int cos = m_cosState ? 1 : 0;
    int sm = m_fogState ? 1 : 0;
    int asl = (m_flTireState || m_frTireState || m_rlTireState || m_rrTireState || m_aslState) ? 1 : 0;
    int hazard = m_hazardState ? 1 : 0;
    int door = (m_flDoorState || m_frDoorState || m_rlDoorState || m_rrDoorState || m_doorState) ? 1 : 0;
    int seatbelt = m_seatbeltState ? 1 : 0;

    QString cmd = QString("CMD:%1,%2,%3,%4,%5,%6,%7,%8,%9\n")
                  .arg(leftTurn)
                  .arg(rightTurn)
                  .arg(pha)
                  .arg(cos)
                  .arg(sm)
                  .arg(asl)
                  .arg(hazard)
                  .arg(door)
                  .arg(seatbelt);

    serial->write(cmd.toUtf8());
    serial->flush();
    qDebug() << "Đã gửi lệnh Serial:" << cmd.trimmed();
}

// --- 4. ANIMATION TIMERS ---
void DashboardController::updateAnimation()
{
    if (m_isStartupAnimating) {
        m_startupFrameCounter++;

        if (m_startupFrameCounter <= 50) {
            // Sweep up to maximums
            double s = m_startupFrameCounter / 50.0;
            double animatingSpeed = s * 240.0;
            double animatingEnergy = s * 150.0;

            setSpeedValue(animatingSpeed);
            setSpeedAngle(-135.0 + (animatingSpeed * 270.0) / 240.0);
            setTachoValue(animatingEnergy);
            setTachoAngle(-135.0 + (animatingEnergy * 270.0) / 150.0);
        } else if (m_startupFrameCounter <= 100) {
            // Sweep back to current target values
            double s = (100 - m_startupFrameCounter) / 50.0;
            double animatingSpeed = s * 240.0 + (1.0 - s) * m_targetSpeed;
            double animatingEnergy = s * 150.0 + (1.0 - s) * m_targetEnergy;

            setSpeedValue(animatingSpeed);
            setSpeedAngle(-135.0 + (animatingSpeed * 270.0) / 240.0);
            setTachoValue(animatingEnergy);
            setTachoAngle(-135.0 + (animatingEnergy * 270.0) / 150.0);
        } else {
            // Complete animation and match target
            m_isStartupAnimating = false;
            setSpeedValue(m_targetSpeed);
            setSpeedAngle(-135.0 + (m_targetSpeed * 270.0) / 240.0);
            setTachoValue(m_targetEnergy);
            setTachoAngle(-135.0 + (m_targetEnergy * 270.0) / 150.0);
        }
    }
}

void DashboardController::blinkSignals()
{
    setBlinkFlag(!m_blinkFlag);
}

// --- 5. QML SLOTS & TOGGLES ---
void DashboardController::toggleBattery() {
    setBatteryState(!m_batteryState);
    sendSerialCommand();
}

void DashboardController::toggleEngine() {
    setEngineState(!m_engineState);
    sendSerialCommand();
}

void DashboardController::toggleLeftTurn() {
    setLeftTurnState(!m_leftTurnState);
    sendSerialCommand();
}

void DashboardController::toggleRightTurn() {
    setRightTurnState(!m_rightTurnState);
    sendSerialCommand();
}

void DashboardController::setTachoFromSlider(double sliderPosition, double sliderWidth) {
    const double safeWidth = sliderWidth > 0.0 ? sliderWidth : 1.0;
    const double ratio = clamp(sliderPosition / safeWidth, 0.0, 1.0);

    const double energy = ratio * 150.0;
    m_targetEnergy = energy;

    if (!m_isStartupAnimating) {
        setTachoValue(energy);
        setTachoAngle(-135.0 + ratio * 270.0);
    }
}

void DashboardController::setSpeedFromSlider(double sliderPosition, double sliderWidth) {
    const double safeWidth = sliderWidth > 0.0 ? sliderWidth : 1.0;
    const double ratio = clamp(sliderPosition / safeWidth, 0.0, 1.0);

    const double speed = ratio * 240.0;
    m_targetSpeed = speed;

    if (!m_isStartupAnimating) {
        setSpeedValue(speed);
        setSpeedAngle(-135.0 + ratio * 270.0);
    }
}

double DashboardController::clamp(double value, double minValue, double maxValue) {
    if (value < minValue) return minValue;
    if (value > maxValue) return maxValue;
    return value;
}

void DashboardController::updateWarningState() {
    bool hasDoorOpen = (m_flDoorState || m_frDoorState || m_rlDoorState || m_rrDoorState || m_doorState);
    bool hasTireWarning = (m_flTireState || m_frTireState || m_rlTireState || m_rrTireState || m_aslState);

    if (m_seatbeltState) {
        setWarningActive(true);
        setWarningText("VUI LÒNG THẮT\nDÂY AN TOÀN");
    } else if (hasDoorOpen) {
        setWarningActive(true);
        setWarningText("CỬA CHƯA ĐÓNG");
    } else if (hasTireWarning) {
        setWarningActive(true);
        setWarningText("LỐP XE GẶP SỰ CỐ");
    } else {
        setWarningActive(false);
        setWarningText("");
    }
}

void DashboardController::toggleSeatbelt() {
    setSeatbeltState(!m_seatbeltState);
    updateWarningState();
    sendSerialCommand();
}

void DashboardController::toggleAsl() {
    setAslState(!m_aslState);
    setFlTireState(m_aslState);
    setFrTireState(m_aslState);
    setRlTireState(m_aslState);
    setRrTireState(m_aslState);
    updateWarningState();
    sendSerialCommand();
}

void DashboardController::toggleHazard() {
    setHazardState(!m_hazardState);
    sendSerialCommand();
}

void DashboardController::togglePha() {
    setPhaState(!m_phaState);
    if (m_phaState) {
        setCosState(false);
    }
    sendSerialCommand();
}

void DashboardController::toggleCos() {
    setCosState(!m_cosState);
    if (m_cosState) {
        setPhaState(false);
    }
    sendSerialCommand();
}

void DashboardController::toggleFog() {
    setFogState(!m_fogState);
    sendSerialCommand();
}

void DashboardController::toggleWarningActive() {
    setWarningActive(!m_warningActive);
    if (m_warningActive) {
        if (m_warningText.isEmpty() || m_warningText == "") {
            setWarningText("VUI LÒNG THẮT\nDÂY AN TOÀN");
        }
    } else {
        setWarningText("");
        setSeatbeltState(false);
        setFlDoorState(false);
        setFrDoorState(false);
        setRlDoorState(false);
        setRrDoorState(false);
        setDoorState(false);
        setFlTireState(false);
        setFrTireState(false);
        setRlTireState(false);
        setRrTireState(false);
        setAslState(false);
    }
    sendSerialCommand();
}
