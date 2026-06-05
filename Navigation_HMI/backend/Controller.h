#ifndef CONTROLLER_H
#define CONTROLLER_H
#include <QObject>
#include <QTimer>
#include <QSerialPort>

class Controller : public QObject
{
    Q_OBJECT
    Q_PROPERTY(double speedAngle     READ speedAngle     NOTIFY speedAngleChanged)
    Q_PROPERTY(double tachoAngle     READ tachoAngle     NOTIFY tachoAngleChanged)
    Q_PROPERTY(int    speedValue     READ speedValue     NOTIFY speedValueChanged)
    Q_PROPERTY(int    rpmValue       READ rpmValue       NOTIFY rpmValueChanged)
    Q_PROPERTY(bool   hiBeam         READ hiBeam         NOTIFY hiBeamChanged)
    Q_PROPERTY(bool   lowBeam        READ lowBeam        NOTIFY lowBeamChanged)
    Q_PROPERTY(bool   fogLight       READ fogLight       NOTIFY fogLightChanged)
    Q_PROPERTY(bool   hiBeamBlink    READ hiBeamBlink    NOTIFY hiBeamBlinkChanged)
    Q_PROPERTY(bool   lowBeamBlink   READ lowBeamBlink   NOTIFY lowBeamBlinkChanged)
    Q_PROPERTY(bool   fogLightBlink  READ fogLightBlink  NOTIFY fogLightBlinkChanged)
    Q_PROPERTY(bool   turnLeftBlink  READ turnLeftBlink  NOTIFY turnLeftBlinkChanged)
    Q_PROPERTY(bool   turnRightBlink READ turnRightBlink NOTIFY turnRightBlinkChanged)
    Q_PROPERTY(bool   turnLeftOn     READ turnLeftOn     NOTIFY turnLeftOnChanged)
    Q_PROPERTY(bool   turnRightOn    READ turnRightOn    NOTIFY turnRightOnChanged)

public:
    explicit Controller(QObject *parent = nullptr);

    double speedAngle()     const { return m_speedAngle; }
    double tachoAngle()     const { return m_tachoAngle; }
    int    speedValue()     const { return m_speedValue; }
    int    rpmValue()       const { return m_rpmValue; }
    bool   hiBeam()         const { return m_hiBeam; }
    bool   lowBeam()        const { return m_lowBeam; }
    bool   fogLight()       const { return m_fogLight; }
    bool   hiBeamBlink()    const { return m_hiBeamBlink; }
    bool   lowBeamBlink()   const { return m_lowBeamBlink; }
    bool   fogLightBlink()  const { return m_fogLightBlink; }
    bool   turnLeftBlink()  const { return m_turnLeftBlink; }
    bool   turnRightBlink() const { return m_turnRightBlink; }
    bool   turnLeftOn()     const { return m_turnLeftOn; }
    bool   turnRightOn()    const { return m_turnRightOn; }

public slots:
    void setSpeed(int kmh);
    void setRpm(int rpm);
    void setHiBeam(bool on);
    void setLowBeam(bool on);
    void setFogLight(bool on);
    void setTurnLeft(bool on);
    void setTurnRight(bool on);

    void toggleHiBeam()    { setHiBeam(!m_hiBeam); }
    void toggleLowBeam()   { setLowBeam(!m_lowBeam); }
    void toggleFogLight()  { setFogLight(!m_fogLight); }
    void toggleTurnLeft()  { setTurnLeft(!m_turnLeftOn); }
    void toggleTurnRight() { setTurnRight(!m_turnRightOn); }

signals:
    void speedAngleChanged();
    void tachoAngleChanged();
    void speedValueChanged();
    void rpmValueChanged();
    void hiBeamChanged();
    void lowBeamChanged();
    void fogLightChanged();
    void hiBeamBlinkChanged();
    void lowBeamBlinkChanged();
    void fogLightBlinkChanged();
    void turnLeftBlinkChanged();
    void turnRightBlinkChanged();
    void turnLeftOnChanged();
    void turnRightOnChanged();

private slots:
    void onSerialData();
    void onBlinkTick();
    void updateBlinkTimer();

private:
    static double toAngle(double value, double maxValue) {
        return -120.0 + (value / maxValue) * 240.0;
    }

    // Serial
    QSerialPort* m_serial    = nullptr;
    QByteArray   m_serialBuf;

    // Gauge
    double m_speedAngle  = -120.0;
    double m_tachoAngle  = -120.0;
    int    m_speedValue  = 0;
    int    m_rpmValue    = 0;

    // Lights
    bool   m_hiBeam         = false;
    bool   m_lowBeam        = false;
    bool   m_fogLight       = false;
    bool   m_hiBeamBlink    = false;
    bool   m_lowBeamBlink   = false;
    bool   m_fogLightBlink  = false;

    // Turn signals
    bool   m_turnLeftOn     = false;
    bool   m_turnRightOn    = false;
    bool   m_turnLeftBlink  = false;
    bool   m_turnRightBlink = false;

    QTimer* m_blinkTimer = nullptr;
};

#endif // CONTROLLER_H