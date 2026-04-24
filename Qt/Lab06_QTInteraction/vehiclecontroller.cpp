#include "vehiclecontroller.h"

VehicleController::VehicleController(QObject *parent) : QObject(parent) {}

void VehicleController::setTachoValue(int value, int maxValue) {
    if (maxValue <= 0) return;
    double ratio = static_cast<double>(value) / static_cast<double>(maxValue);
    m_tachoAngle = 150.0 + (ratio * 240.0);
    emit tachoAngleChanged();
}

void VehicleController::setSpeedValue(int value, int maxValue) {
    if (maxValue <= 0) return;
    double ratio = static_cast<double>(value) / static_cast<double>(maxValue);
    m_speedAngle = 150.0 + (ratio * 240.0);
    emit speedAngleChanged();
}

void VehicleController::toggleLeftTurn() {
    m_leftTurnActive = !m_leftTurnActive;
    if (m_leftTurnActive) m_rightTurnActive = false;
    emit leftTurnActiveChanged();
    emit rightTurnActiveChanged();
}

void VehicleController::toggleRightTurn() {
    m_rightTurnActive = !m_rightTurnActive;
    if (m_rightTurnActive) m_leftTurnActive = false;
    emit rightTurnActiveChanged();
    emit leftTurnActiveChanged();
}

void VehicleController::toggleHiBeam() {
    m_hiBeamActive = !m_hiBeamActive;
    emit hiBeamActiveChanged();
}

void VehicleController::toggleOil() {
    m_oilActive = !m_oilActive;
    emit oilActiveChanged();
}

void VehicleController::toggleBattery() {
    m_batteryActive = !m_batteryActive;
    emit batteryActiveChanged();
}
