#include "DashboardController.h"

#include <algorithm>

DashboardController::DashboardController(QObject *parent)
    : QObject(parent)
{
    m_blinkTimer.setInterval(450);
    connect(&m_blinkTimer, &QTimer::timeout, this, &DashboardController::updateBlinkState);
}

int DashboardController::tachoValue() const
{
    return m_tachoValue;
}

int DashboardController::speedValue() const
{
    return m_speedValue;
}

qreal DashboardController::tachoAngle() const
{
    return m_tachoAngle;
}

qreal DashboardController::speedAngle() const
{
    return m_speedAngle;
}

bool DashboardController::turnLeftEnabled() const
{
    return m_turnLeftEnabled;
}

bool DashboardController::turnRightEnabled() const
{
    return m_turnRightEnabled;
}

bool DashboardController::turnLeftBlinkVisible() const
{
    return m_turnLeftBlinkVisible;
}

bool DashboardController::turnRightBlinkVisible() const
{
    return m_turnRightBlinkVisible;
}

bool DashboardController::hiBeamEnabled() const
{
    return m_hiBeamEnabled;
}

bool DashboardController::engineOilEnabled() const
{
    return m_engineOilEnabled;
}

bool DashboardController::batteryEnabled() const
{
    return m_batteryEnabled;
}

void DashboardController::setTachoFromSlider(int sliderValue)
{
    sliderValue = clampValue(sliderValue, 0, 200);
    if (m_tachoValue == sliderValue)
        return;

    m_tachoValue = sliderValue;
    m_tachoAngle = mapSliderToAngle(m_tachoValue, 0, 200, -135.0, 135.0);
    emit tachoValueChanged();
    emit tachoAngleChanged();
}

void DashboardController::setSpeedFromSlider(int sliderValue)
{
    sliderValue = clampValue(sliderValue, 0, 200);
    if (m_speedValue == sliderValue)
        return;

    m_speedValue = sliderValue;
    m_speedAngle = mapSliderToAngle(m_speedValue, 0, 200, -135.0, 135.0);
    emit speedValueChanged();
    emit speedAngleChanged();
}

void DashboardController::toggleTurnLeft()
{
    m_turnLeftEnabled = !m_turnLeftEnabled;
    if (m_turnLeftEnabled)
        m_turnRightEnabled = false;

    updateBlinkTimer();
    emit turnLeftChanged();
    emit turnRightChanged();
}

void DashboardController::toggleTurnRight()
{
    m_turnRightEnabled = !m_turnRightEnabled;
    if (m_turnRightEnabled)
        m_turnLeftEnabled = false;

    updateBlinkTimer();
    emit turnLeftChanged();
    emit turnRightChanged();
}

void DashboardController::toggleHiBeam()
{
    m_hiBeamEnabled = !m_hiBeamEnabled;
    emit hiBeamChanged();
}

void DashboardController::toggleEngineOil()
{
    m_engineOilEnabled = !m_engineOilEnabled;
    emit engineOilChanged();
}

void DashboardController::toggleBattery()
{
    m_batteryEnabled = !m_batteryEnabled;
    emit batteryChanged();
}

void DashboardController::updateBlinkState()
{
    if (!m_turnLeftEnabled && !m_turnRightEnabled) {
        m_blinkTimer.stop();
        if (m_turnLeftBlinkVisible || m_turnRightBlinkVisible) {
            m_turnLeftBlinkVisible = false;
            m_turnRightBlinkVisible = false;
            emit turnLeftBlinkVisibleChanged();
            emit turnRightBlinkVisibleChanged();
        }
        return;
    }

    if (m_turnLeftEnabled) {
        m_turnLeftBlinkVisible = !m_turnLeftBlinkVisible;
        if (!m_turnLeftBlinkVisible && m_turnRightBlinkVisible) {
            m_turnRightBlinkVisible = false;
            emit turnRightBlinkVisibleChanged();
        }
        emit turnLeftBlinkVisibleChanged();
        return;
    }

    if (m_turnRightEnabled) {
        m_turnRightBlinkVisible = !m_turnRightBlinkVisible;
        if (!m_turnRightBlinkVisible && m_turnLeftBlinkVisible) {
            m_turnLeftBlinkVisible = false;
            emit turnLeftBlinkVisibleChanged();
        }
        emit turnRightBlinkVisibleChanged();
    }
}

void DashboardController::updateBlinkTimer()
{
    if (m_turnLeftEnabled || m_turnRightEnabled) {
        if (!m_blinkTimer.isActive())
            m_blinkTimer.start();
        m_turnLeftBlinkVisible = m_turnLeftEnabled;
        m_turnRightBlinkVisible = m_turnRightEnabled;
        emit turnLeftBlinkVisibleChanged();
        emit turnRightBlinkVisibleChanged();
        return;
    }

    m_blinkTimer.stop();
    if (m_turnLeftBlinkVisible || m_turnRightBlinkVisible) {
        m_turnLeftBlinkVisible = false;
        m_turnRightBlinkVisible = false;
        emit turnLeftBlinkVisibleChanged();
        emit turnRightBlinkVisibleChanged();
    }
}

int DashboardController::clampValue(int value, int minimum, int maximum)
{
    return std::max(minimum, std::min(value, maximum));
}

qreal DashboardController::mapSliderToAngle(int sliderValue, int sliderMinimum, int sliderMaximum, qreal angleMinimum, qreal angleMaximum)
{
    if (sliderMaximum <= sliderMinimum)
        return angleMinimum;

    const qreal ratio = qreal(sliderValue - sliderMinimum) / qreal(sliderMaximum - sliderMinimum);
    return angleMinimum + ratio * (angleMaximum - angleMinimum);
}
