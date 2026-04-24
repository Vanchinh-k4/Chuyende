#pragma once
#include <QObject>

class DashboardController : public QObject
{
    Q_OBJECT
    Q_PROPERTY(double speedValue READ speedValue NOTIFY speedValueChanged)
    Q_PROPERTY(double tachoValue READ tachoValue NOTIFY tachoValueChanged)
    Q_PROPERTY(double speedAngle READ speedAngle NOTIFY speedAngleChanged)
    Q_PROPERTY(double tachoAngle READ tachoAngle NOTIFY tachoAngleChanged)

    Q_PROPERTY(bool turnLeftOn READ turnLeftOn NOTIFY turnLeftOnChanged)
    Q_PROPERTY(bool turnRightOn READ turnRightOn NOTIFY turnRightOnChanged)
    Q_PROPERTY(bool engineOilOn READ engineOilOn NOTIFY engineOilOnChanged)
    Q_PROPERTY(bool batteryOn READ batteryOn NOTIFY batteryOnChanged)
    Q_PROPERTY(bool highBeamOn READ highBeamOn NOTIFY highBeamOnChanged)

public:
    explicit DashboardController(QObject *parent = nullptr);

    double speedValue() const { return m_speedValue; }
    double tachoValue() const { return m_tachoValue; }
    double speedAngle() const { return m_speedAngle; }
    double tachoAngle() const { return m_tachoAngle; }

    bool turnLeftOn() const { return m_turnLeftOn; }
    bool turnRightOn() const { return m_turnRightOn; }
    bool engineOilOn() const { return m_engineOilOn; }
    bool batteryOn() const { return m_batteryOn; }
    bool highBeamOn() const { return m_highBeamOn; }

    Q_INVOKABLE void setSpeedValue(double value);
    Q_INVOKABLE void setTachoValue(double value);

    Q_INVOKABLE void toggleTurnLeft();
    Q_INVOKABLE void toggleTurnRight();
    Q_INVOKABLE void toggleEngineOil();
    Q_INVOKABLE void toggleBattery();
    Q_INVOKABLE void toggleHighBeam();

signals:
    void speedValueChanged();
    void tachoValueChanged();
    void speedAngleChanged();
    void tachoAngleChanged();

    void turnLeftOnChanged();
    void turnRightOnChanged();
    void engineOilOnChanged();
    void batteryOnChanged();
    void highBeamOnChanged();

private:
    static double mapRange(double value, double inMin, double inMax, double outMin, double outMax);

    double m_speedValue {0.0};  // 0..220
    double m_tachoValue {0.0};  // 0..8
    double m_speedAngle {-120.0};
    double m_tachoAngle {-120.0};

    bool m_turnLeftOn {false};
    bool m_turnRightOn {false};
    bool m_engineOilOn {false};
    bool m_batteryOn {false};
    bool m_highBeamOn {false};
};
