//#include "backend.h"

//Backend::Backend(QObject *parent)
//    : QObject(parent),
//    m_speedAngle(-120),
//    m_tachoAngle(-120)
//{
//}

//void Backend::setSpeed(double value)
//{
//    // value: 0 → 200
//    // map sang góc: -120 → +120

//    double percent = value / 200.0;
//    m_speedAngle = -120 + percent * 240;

//    emit speedAngleChanged();
//}

//double Backend::speedAngle() const
//{
//    return m_speedAngle;
//}

//void Backend::setTacho(double value)
//{
//    // value: 0 → 8
//    double percent = value / 8.0;
//    m_tachoAngle = -120 + percent * 240;

//    emit tachoAngleChanged();
//}

//double Backend::tachoAngle() const
//{
//    return m_tachoAngle;
//}
