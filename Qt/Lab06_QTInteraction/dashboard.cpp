#include "dashboard.h"

Dashboard::Dashboard(QObject *parent) : QObject(parent)
{
    // Khởi tạo góc mặc định ban đầu cho 2 kim
    m_tachoAngle = -120.0f;
    m_speedAngle = -118.0f;
}

float Dashboard::tachoAngle() const { return m_tachoAngle; }
float Dashboard::speedAngle() const { return m_speedAngle; }

void Dashboard::setTachoAngle(float angle) {
    if (m_tachoAngle == angle) return;
    m_tachoAngle = angle;
    emit tachoAngleChanged(); // Phát tín hiệu báo cho QML
}

void Dashboard::setSpeedAngle(float angle) {
    if (m_speedAngle == angle) return;
    m_speedAngle = angle;
    emit speedAngleChanged(); // Phát tín hiệu báo cho QML
}

// Hàm nhận phần trăm (0.0 -> 1.0) từ thanh kéo ở QML và tính ra góc
void Dashboard::updateTachoFromSlider(float percent) {
    float angle = -120.0f + (percent * 240.0f);
    setTachoAngle(angle);
}

void Dashboard::updateSpeedFromSlider(float percent) {
    float angle = -118.0f + (percent * 236.0f);
    setSpeedAngle(angle);
}

// Hàm nhận sự kiện click nút từ QML
void Dashboard::buttonClicked(QString btnName) {
    qDebug() << "C++ nhan duoc tin hieu bam nut:" << btnName;
    // (Sau này bạn có thể viết logic bật/tắt đèn ở đây)
}