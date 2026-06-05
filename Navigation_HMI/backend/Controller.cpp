#include "Controller.h"
#include <QStringList>
#include <QDebug>

// ESP32 gửi: "hiBeam,lowBeam,fogLight,turnLeft,turnRight,speed,rpm\n"

Controller::Controller(QObject *parent) : QObject(parent)
{
    // ── Serial ────────────────────────────────────────────────────────────────
    m_serial = new QSerialPort(this);
    m_serial->setPortName("/dev/ttyACM0");
    m_serial->setBaudRate(QSerialPort::Baud115200);
    m_serial->setDataBits(QSerialPort::Data8);
    m_serial->setParity(QSerialPort::NoParity);
    m_serial->setStopBits(QSerialPort::OneStop);
    m_serial->setFlowControl(QSerialPort::NoFlowControl);

    if (m_serial->open(QIODevice::ReadOnly)) {
        qDebug() << "[Serial] Opened:" << m_serial->portName();
        connect(m_serial, &QSerialPort::readyRead, this, &Controller::onSerialData);
    } else {
        qDebug() << "[Serial] Failed to open:" << m_serial->portName()
        << "-" << m_serial->errorString();
    }

    // ── Blink timer ───────────────────────────────────────────────────────────
    m_blinkTimer = new QTimer(this);
    m_blinkTimer->setInterval(500);
    connect(m_blinkTimer, &QTimer::timeout, this, &Controller::onBlinkTick);
}

// ── Serial read ───────────────────────────────────────────────────────────────

void Controller::onSerialData()
{
    m_serialBuf += m_serial->readAll();

    while (m_serialBuf.contains('\n')) {
        int idx = m_serialBuf.indexOf('\n');
        QByteArray line = m_serialBuf.left(idx).trimmed();
        m_serialBuf.remove(0, idx + 1);

        QStringList parts = QString(line).split(',');
        if (parts.size() != 7) {
            qDebug() << "[Serial] Invalid frame:" << line;
            continue;
        }

        qDebug() << "[Serial] hiBeam=" << parts[0]
                 << "lowBeam="  << parts[1]
                 << "fog="      << parts[2]
                 << "left="     << parts[3]
                 << "right="    << parts[4]
                 << "speed="    << parts[5]
                 << "rpm="      << parts[6];

        setHiBeam   (parts[0].toInt() == 1);
        setLowBeam  (parts[1].toInt() == 1);
        setFogLight (parts[2].toInt() == 1);
        setTurnLeft (parts[3].toInt() == 1);
        setTurnRight(parts[4].toInt() == 1);
        setSpeed    (parts[5].toInt());
        setRpm      (parts[6].toInt());
    }
}

// ── Gauge setters ─────────────────────────────────────────────────────────────

void Controller::setSpeed(int kmh)
{
    if (m_speedValue == kmh) return;
    m_speedValue = kmh;
    m_speedAngle = toAngle(kmh, 220.0);
    emit speedValueChanged();
    emit speedAngleChanged();
}

void Controller::setRpm(int rpm)
{
    if (m_rpmValue == rpm) return;
    m_rpmValue = rpm;
    m_tachoAngle = toAngle(rpm, 8000.0);
    emit rpmValueChanged();
    emit tachoAngleChanged();
}

// ── Light setters ─────────────────────────────────────────────────────────────

void Controller::setHiBeam(bool on)
{
    if (m_hiBeam == on) return;
    m_hiBeam = on;
    if (!on) {
        m_hiBeamBlink = false;
        emit hiBeamBlinkChanged();
    }
    emit hiBeamChanged();
    updateBlinkTimer();
}

void Controller::setLowBeam(bool on)
{
    if (m_lowBeam == on) return;
    m_lowBeam = on;
    if (!on) {
        m_lowBeamBlink = false;
        emit lowBeamBlinkChanged();
    }
    emit lowBeamChanged();
    updateBlinkTimer();
}

void Controller::setFogLight(bool on)
{
    if (m_fogLight == on) return;
    m_fogLight = on;
    if (!on) {
        m_fogLightBlink = false;
        emit fogLightBlinkChanged();
    }
    emit fogLightChanged();
    updateBlinkTimer();
}

// ── Turn signal setters ───────────────────────────────────────────────────────

void Controller::setTurnLeft(bool on)
{
    if (m_turnLeftOn == on) return;
    m_turnLeftOn = on;

    if (on && m_turnRightOn) {
        m_turnRightOn    = false;
        m_turnRightBlink = false;
        emit turnRightOnChanged();
        emit turnRightBlinkChanged();
    }
    if (!on) {
        m_turnLeftBlink = false;
        emit turnLeftBlinkChanged();
    }

    emit turnLeftOnChanged();
    updateBlinkTimer();
}

void Controller::setTurnRight(bool on)
{
    if (m_turnRightOn == on) return;
    m_turnRightOn = on;

    if (on && m_turnLeftOn) {
        m_turnLeftOn    = false;
        m_turnLeftBlink = false;
        emit turnLeftOnChanged();
        emit turnLeftBlinkChanged();
    }
    if (!on) {
        m_turnRightBlink = false;
        emit turnRightBlinkChanged();
    }

    emit turnRightOnChanged();
    updateBlinkTimer();
}

// ── Blink ─────────────────────────────────────────────────────────────────────

void Controller::updateBlinkTimer()
{
    if (m_turnLeftOn || m_turnRightOn ||
        m_hiBeam     || m_lowBeam    || m_fogLight)
        m_blinkTimer->start();
    else
        m_blinkTimer->stop();
}

void Controller::onBlinkTick()
{
    if (m_turnLeftOn) {
        m_turnLeftBlink = !m_turnLeftBlink;
        emit turnLeftBlinkChanged();
    }
    if (m_turnRightOn) {
        m_turnRightBlink = !m_turnRightBlink;
        emit turnRightBlinkChanged();
    }
    if (m_hiBeam) {
        m_hiBeamBlink = !m_hiBeamBlink;
        emit hiBeamBlinkChanged();
    }
    if (m_lowBeam) {
        m_lowBeamBlink = !m_lowBeamBlink;
        emit lowBeamBlinkChanged();
    }
    if (m_fogLight) {
        m_fogLightBlink = !m_fogLightBlink;
        emit fogLightBlinkChanged();
    }
}