#include "backend.h"

Backend::Backend(QObject *parent)
    : QObject(parent),
    m_tachoValue(0), m_angle(-120),
    m_speedValue(0), m_speedAngle(-120),
    m_turnLeft(false), m_turnRight(false),
    m_hiBeam(false), m_engineOil(false), m_battery(false)
{
}

int Backend::tachoValue() const { return m_tachoValue; }
void Backend::settachoValue(int value) {
    if (m_tachoValue == value) return;
    m_tachoValue = value;
    emit tachoValueChanged();
    m_angle = convertToAngle(value);
    emit angleChanged();
}
double Backend::angle() const { return m_angle; }

int Backend::speedValue() const { return m_speedValue; }
void Backend::setSpeedValue(int value) {
    if (m_speedValue == value) return;
    m_speedValue = value;
    emit speedValueChanged();
    m_speedAngle = convertToAngle(value);
    emit speedAngleChanged();
}
double Backend::speedAngle() const { return m_speedAngle; }

double Backend::convertToAngle(int value) {
    return -120.0 + (value * 1.2);
}

bool Backend::turnLeft() const { return m_turnLeft; }
void Backend::setTurnLeft(bool v) { if(m_turnLeft != v) { m_turnLeft = v; emit turnLeftChanged(); } }

bool Backend::turnRight() const { return m_turnRight; }
void Backend::setTurnRight(bool v) { if(m_turnRight != v) { m_turnRight = v; emit turnRightChanged(); } }

bool Backend::hiBeam() const { return m_hiBeam; }
void Backend::setHiBeam(bool v) { if(m_hiBeam != v) { m_hiBeam = v; emit hiBeamChanged(); } }

bool Backend::engineOil() const { return m_engineOil; }
void Backend::setEngineOil(bool v) { if(m_engineOil != v) { m_engineOil = v; emit engineOilChanged(); } }

bool Backend::battery() const { return m_battery; }
void Backend::setBattery(bool v) { if(m_battery != v) { m_battery = v; emit batteryChanged(); } }
