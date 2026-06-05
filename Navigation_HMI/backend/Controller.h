#ifndef CONTROLLER_H
#define CONTROLLER_H

#include <QObject>
#include <QTimer>

class Controller : public QObject {
    Q_OBJECT

    Q_PROPERTY(double tachoAngle   READ tachoAngle   NOTIFY tachoAngleChanged)
    Q_PROPERTY(double speedAngle   READ speedAngle   NOTIFY speedAngleChanged)
    Q_PROPERTY(bool turnLeftBlink  READ turnLeftBlink  NOTIFY turnLeftBlinkChanged)
    Q_PROPERTY(bool turnRightBlink READ turnRightBlink NOTIFY turnRightBlinkChanged)
    Q_PROPERTY(bool hiBeamBlink    READ hiBeamBlink    NOTIFY hiBeamBlinkChanged)
    Q_PROPERTY(bool engineOilBlink READ engineOilBlink NOTIFY engineOilBlinkChanged)
    Q_PROPERTY(bool batteryBlink   READ batteryBlink   NOTIFY batteryBlinkChanged)

public:
    explicit Controller(QObject *parent = nullptr);

    double tachoAngle()    const;
    double speedAngle()    const;
    bool turnLeftBlink()   const;
    bool turnRightBlink()  const;
    bool hiBeamBlink()          const;
    bool engineOilBlink()       const;
    bool batteryBlink()         const;

public slots:
    void setTachoValue(double value);
    void setSpeedValue(double value);
    void toggleTurnLeft();
    void toggleTurnRight();
    void toggleHiBeam();
    void toggleEngineOil();
    void toggleBattery();

signals:
    void tachoAngleChanged();
    void speedAngleChanged();
    void turnLeftBlinkChanged();
    void turnRightBlinkChanged();
    void hiBeamBlinkChanged();
    void engineOilBlinkChanged();
    void batteryBlinkChanged();

private slots:
    void onBlink();

private:
    void updateBlink();

    double  m_tachoAngle    = -120.0;
    double  m_speedAngle    = -120.0;
    bool    m_turnLeft      = false;
    bool    m_turnRight     = false;
    bool    m_hiBeam        = false;
    bool    m_engineOil     = false;
    bool    m_battery       = false;
    bool    m_turnLeftBlink  = false;
    bool    m_turnRightBlink = false;
    bool    m_hiBeamBlink    = false;
    bool    m_engineOilBlink = false;
    bool    m_batteryBlink   = false;
    QTimer* m_blinkTimer    = nullptr;
};

#endif