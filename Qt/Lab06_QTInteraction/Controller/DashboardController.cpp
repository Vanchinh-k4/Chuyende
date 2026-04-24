#include "DashboardController.h"
#include <QtGlobal>

DashboardController::DashboardController(QObject *parent)
    : QObject(parent)
{
}

double DashboardController::mapRange(double value, double inMin, double inMax, double outMin, double outMax)
{
    const double v = qBound(inMin, value, inMax);
    if (inMax == inMin) return outMin;
    return outMin + (v - inMin) * (outMax - outMin) / (inMax - inMin);
}

void DashboardController::setSpeedValue(double value)
{
    const double clamped = qBound(0.0, value, 220.0);
    if (qFuzzyCompare(m_speedValue, clamped)) return;

    m_speedValue = clamped;
    emit speedValueChanged();

    const double newAngle = mapRange(m_speedValue, 0.0, 220.0, -120.0, 120.0);
    if (!qFuzzyCompare(m_speedAngle, newAngle)) {
        m_speedAngle = newAngle;
        emit speedAngleChanged();
    }
}

void DashboardController::setTachoValue(double value)
{
    const double clamped = qBound(0.0, value, 8.0);
    if (qFuzzyCompare(m_tachoValue, clamped)) return;

    m_tachoValue = clamped;
    emit tachoValueChanged();

    const double newAngle = mapRange(m_tachoValue, 0.0, 8.0, -120.0, 120.0);
    if (!qFuzzyCompare(m_tachoAngle, newAngle)) {
        m_tachoAngle = newAngle;
        emit tachoAngleChanged();
    }
}

void DashboardController::toggleTurnLeft()
{
    m_turnLeftOn = !m_turnLeftOn;
    emit turnLeftOnChanged();
}

void DashboardController::toggleTurnRight()
{
    m_turnRightOn = !m_turnRightOn;
    emit turnRightOnChanged();
}

void DashboardController::toggleEngineOil()
{
    m_engineOilOn = !m_engineOilOn;
    emit engineOilOnChanged();
}

void DashboardController::toggleBattery()
{
    m_batteryOn = !m_batteryOn;
    emit batteryOnChanged();
}

void DashboardController::toggleHighBeam()
{
    m_highBeamOn = !m_highBeamOn;
    emit highBeamOnChanged();
}
