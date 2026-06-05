#include "Controller.h"

Controller::Controller(QObject *parent) : QObject(parent)
{
    m_blinkTimer = new QTimer(this);
    m_blinkTimer->setInterval(500);
    connect(m_blinkTimer, &QTimer::timeout, this, &Controller::onBlink);
}

double Controller::tachoAngle()    const { return m_tachoAngle; }
double Controller::speedAngle()    const { return m_speedAngle; }
bool   Controller::turnLeftBlink() const { return m_turnLeftBlink; }
bool   Controller::turnRightBlink() const { return m_turnRightBlink; }
bool   Controller::hiBeamBlink()        const { return m_hiBeamBlink; }
bool   Controller::engineOilBlink()     const { return m_engineOilBlink; }
bool   Controller::batteryBlink()       const { return m_batteryBlink; }

void Controller::setTachoValue(double value)
{
    m_tachoAngle = -120.0 + (value / 8.0) * 240.0;
    emit tachoAngleChanged();
}

void Controller::setSpeedValue(double value)
{
    m_speedAngle = -120.0 + (value / 220.0) * 240.0;
    emit speedAngleChanged();
}

void Controller::toggleTurnLeft()
{
    m_turnLeft = !m_turnLeft;
    updateBlink();
}

void Controller::toggleTurnRight()
{
    m_turnRight = !m_turnRight;
    updateBlink();
}

void Controller::toggleHiBeam()
{
    m_hiBeam = !m_hiBeam;
    updateBlink();
}

void Controller::toggleEngineOil()
{
    m_engineOil = !m_engineOil;
    updateBlink();
}

void Controller::toggleBattery()
{
    m_battery = !m_battery;
    updateBlink();
}

void Controller::onBlink()
{
    if (m_turnLeft) {
        m_turnLeftBlink = !m_turnLeftBlink;
    } else {
        m_turnLeftBlink = false;
    }
    emit turnLeftBlinkChanged();

    if (m_turnRight) {
        m_turnRightBlink = !m_turnRightBlink;
    } else {
        m_turnRightBlink = false;
    }
    emit turnRightBlinkChanged();

    if (m_hiBeam) {
        m_hiBeamBlink = !m_hiBeamBlink;
    } else {
        m_hiBeamBlink = false;
    }
    emit hiBeamBlinkChanged();

    if (m_engineOil) {
        m_engineOilBlink = !m_engineOilBlink;
    } else {
        m_engineOilBlink = false;
    }
    emit engineOilBlinkChanged();

    if (m_battery) {
        m_batteryBlink = !m_batteryBlink;
    } else {
        m_batteryBlink = false;
    }
    emit batteryBlinkChanged();
}

void Controller::updateBlink()
{
    if (m_turnLeft || m_turnRight || m_hiBeam || m_engineOil || m_battery) {
        m_blinkTimer->start();
    } else {
        m_blinkTimer->stop();
        m_turnLeftBlink  = false;
        m_turnRightBlink = false;
        m_hiBeamBlink    = false;
        m_engineOilBlink = false;
        m_batteryBlink   = false;
        emit turnLeftBlinkChanged();
        emit turnRightBlinkChanged();
        emit hiBeamBlinkChanged();
        emit engineOilBlinkChanged();
        emit batteryBlinkChanged();
    }
}