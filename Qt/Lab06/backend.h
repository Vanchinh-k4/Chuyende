#ifndef BACKEND_H
#define BACKEND_H

#include <QObject>

class Backend : public QObject
{
    Q_OBJECT

    Q_PROPERTY(int tachoValue READ tachoValue WRITE settachoValue NOTIFY tachoValueChanged)
    Q_PROPERTY(double angle READ angle NOTIFY angleChanged)

    Q_PROPERTY(int speedValue READ speedValue WRITE setSpeedValue NOTIFY speedValueChanged)
    Q_PROPERTY(double speedAngle READ speedAngle NOTIFY speedAngleChanged)

    Q_PROPERTY(bool turnLeft READ turnLeft WRITE setTurnLeft NOTIFY turnLeftChanged)
    Q_PROPERTY(bool turnRight READ turnRight WRITE setTurnRight NOTIFY turnRightChanged)
    Q_PROPERTY(bool hiBeam READ hiBeam WRITE setHiBeam NOTIFY hiBeamChanged)
    Q_PROPERTY(bool engineOil READ engineOil WRITE setEngineOil NOTIFY engineOilChanged)
    Q_PROPERTY(bool battery READ battery WRITE setBattery NOTIFY batteryChanged)

public:
    explicit Backend(QObject *parent = nullptr);

    //tachofunction
    int tachoValue() const;
    void settachoValue(int value);
    double angle() const;

    //speedfunction
    int speedValue() const;
    void setSpeedValue(int value);
    double speedAngle() const;

    //buttonfunction
    bool turnLeft() const;
    void setTurnLeft(bool v);

    bool turnRight() const;
    void setTurnRight(bool v);

    bool hiBeam() const;
    void setHiBeam(bool v);

    bool engineOil() const;
    void setEngineOil(bool v);

    bool battery() const;
    void setBattery(bool v);

signals:
    //tachosignals
    void tachoValueChanged();
    void angleChanged();

    //speedsignals
    void speedValueChanged();
    void speedAngleChanged();

    //buttonsignals
    void turnLeftChanged();
    void turnRightChanged();
    void hiBeamChanged();
    void engineOilChanged();
    void batteryChanged();

private:

    //tacho
    int m_tachoValue;
    double m_angle;

    //speed
    int m_speedValue;
    double m_speedAngle;

    //button
    bool m_turnLeft;
    bool m_turnRight;
    bool m_hiBeam;
    bool m_engineOil;
    bool m_battery;

    double convertToAngle(int value);
};

#endif