#ifndef VEHICLECONTROLLER_H
#define VEHICLECONTROLLER_H

#include <QObject>
#include <qqml.h>

class VehicleController : public QObject
{
    Q_OBJECT
    QML_ELEMENT

    Q_PROPERTY(double tachoAngle READ tachoAngle NOTIFY tachoAngleChanged)
    Q_PROPERTY(double speedAngle READ speedAngle NOTIFY speedAngleChanged)
    Q_PROPERTY(bool leftTurnActive READ leftTurnActive NOTIFY leftTurnActiveChanged)
    Q_PROPERTY(bool rightTurnActive READ rightTurnActive NOTIFY rightTurnActiveChanged)
    Q_PROPERTY(bool hiBeamActive READ hiBeamActive NOTIFY hiBeamActiveChanged)
    Q_PROPERTY(bool oilActive READ oilActive NOTIFY oilActiveChanged)
    Q_PROPERTY(bool batteryActive READ batteryActive NOTIFY batteryActiveChanged)

public:
    explicit VehicleController(QObject *parent = nullptr);

    Q_INVOKABLE void setTachoValue(int value, int maxValue);
    Q_INVOKABLE void setSpeedValue(int value, int maxValue);
    Q_INVOKABLE void toggleLeftTurn();
    Q_INVOKABLE void toggleRightTurn();
    Q_INVOKABLE void toggleHiBeam();
    Q_INVOKABLE void toggleOil();
    Q_INVOKABLE void toggleBattery();

    double tachoAngle() const { return m_tachoAngle; }
    double speedAngle() const { return m_speedAngle; }
    bool leftTurnActive() const { return m_leftTurnActive; }
    bool rightTurnActive() const { return m_rightTurnActive; }
    bool hiBeamActive() const { return m_hiBeamActive; }
    bool oilActive() const { return m_oilActive; }
    bool batteryActive() const { return m_batteryActive; }

signals:
    void tachoAngleChanged();
    void speedAngleChanged();
    void leftTurnActiveChanged();
    void rightTurnActiveChanged();
    void hiBeamActiveChanged();
    void oilActiveChanged();
    void batteryActiveChanged();

private:
    double m_tachoAngle = 150.0;
    double m_speedAngle = 150.0;
    bool m_leftTurnActive = false;
    bool m_rightTurnActive = false;
    bool m_hiBeamActive = false;
    bool m_oilActive = false;
    bool m_batteryActive = false;
};

#endif
