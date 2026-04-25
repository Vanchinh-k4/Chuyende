#include "dashboardcontroller.h"
#include <QDebug> 

DashboardController::DashboardController(QObject *parent)
    : QObject(parent),
      m_tachoValue(0.0),
      m_speedValue(0.0),
      m_tachoAngle(-120.0),
      m_speedAngle(-120.0),
      m_leftTurnState(false),
      m_rightTurnState(false),
      m_batteryState(false),
      m_engineState(false)

{
}

double DashboardController::tachoValue() const
{
    return m_tachoValue;
}

double DashboardController::speedValue() const
{
    return m_speedValue;
}

double DashboardController::tachoAngle() const
{
    return m_tachoAngle;
}

double DashboardController::speedAngle() const
{
    return m_speedAngle;
}

bool DashboardController::leftTurnState() const
{
    return m_leftTurnState;
}

bool DashboardController::rightTurnState() const
{
    return m_rightTurnState;
}

bool DashboardController::batteryState() const
{
    return m_batteryState;
}

bool DashboardController::engineState() const
{
    return m_engineState;
}


void DashboardController::toggleBattery()
{
    m_batteryState = !m_batteryState;
    emit batteryStateChanged();
}

void DashboardController::toggleEngine()
{
    m_engineState = !m_engineState;
    emit engineStateChanged();
}

void DashboardController::toggleLeftTurn()
{
    m_leftTurnState = !m_leftTurnState;
    emit leftTurnStateChanged();
}

void DashboardController::toggleRightTurn()
{
    m_rightTurnState = !m_rightTurnState;
    emit rightTurnStateChanged();
}

void DashboardController::setTachoFromSlider(double sliderPosition, double sliderWidth)
{
    const double safeWidth = sliderWidth > 0.0 ? sliderWidth : 1.0;
    const double ratio = clamp(sliderPosition / safeWidth, 0.0, 1.0);

    const double newTachoValue = ratio * 8.0;
    const double newTachoAngle = -120.0 + ratio * 240.0;

    if (m_tachoValue != newTachoValue) {
        m_tachoValue = newTachoValue;
        emit tachoValueChanged();
    }

    if (m_tachoAngle != newTachoAngle) {
        m_tachoAngle = newTachoAngle;
        emit tachoAngleChanged();
    }

    qDebug() << "C++ ĐANG XỬ LÝ - Slider Pos:" << sliderPosition << "Angle:" << newTachoAngle;
}

void DashboardController::setSpeedFromSlider(double sliderPosition, double sliderWidth)
{
    const double safeWidth = sliderWidth > 0.0 ? sliderWidth : 1.0;
    const double ratio = clamp(sliderPosition / safeWidth, 0.0, 1.0);

    const double newSpeedValue = ratio * 200.0;
    const double newSpeedAngle = -120.0 + ratio * 240.0;

    if (m_speedValue != newSpeedValue) {
        m_speedValue = newSpeedValue;
        emit speedValueChanged();
    }

    if (m_speedAngle != newSpeedAngle) {
        m_speedAngle = newSpeedAngle;
        emit speedAngleChanged();
    }

    qDebug() << "C++ ĐANG XỬ LÝ - Slider Pos:" << sliderPosition << "Angle:" << newSpeedAngle;
}

double DashboardController::clamp(double value, double minValue, double maxValue)
{
    if (value < minValue) {
        return minValue;
    }

    if (value > maxValue) {
        return maxValue;
    }

    return value;
}
