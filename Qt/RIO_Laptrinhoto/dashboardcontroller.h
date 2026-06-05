#ifndef DASHBOARDCONTROLLER_H
#define DASHBOARDCONTROLLER_H

#include <QObject>
#include <QSerialPort>
#include <QTimer>
#include <QString>

class DashboardController : public QObject
{
    Q_OBJECT

    // --- 1. QML BINDING PROPERTIES ---
    Q_PROPERTY(double speedValue READ speedValue WRITE setSpeedValue NOTIFY speedValueChanged)
    Q_PROPERTY(double speedAngle READ speedAngle WRITE setSpeedAngle NOTIFY speedAngleChanged)
    Q_PROPERTY(double tachoValue READ tachoValue WRITE setTachoValue NOTIFY tachoValueChanged)
    Q_PROPERTY(double tachoAngle READ tachoAngle WRITE setTachoAngle NOTIFY tachoAngleChanged)

    Q_PROPERTY(bool leftTurnState READ leftTurnState WRITE setLeftTurnState NOTIFY leftTurnStateChanged)
    Q_PROPERTY(bool rightTurnState READ rightTurnState WRITE setRightTurnState NOTIFY rightTurnStateChanged)
    Q_PROPERTY(bool batteryState READ batteryState WRITE setBatteryState NOTIFY batteryStateChanged)
    Q_PROPERTY(bool engineState READ engineState WRITE setEngineState NOTIFY engineStateChanged)

    Q_PROPERTY(bool seatbeltState READ seatbeltState WRITE setSeatbeltState NOTIFY seatbeltStateChanged)
    Q_PROPERTY(bool aslState READ aslState WRITE setAslState NOTIFY aslStateChanged)
    Q_PROPERTY(bool hazardState READ hazardState WRITE setHazardState NOTIFY hazardStateChanged)
    Q_PROPERTY(bool phaState READ phaState WRITE setPhaState NOTIFY phaStateChanged)
    Q_PROPERTY(bool cosState READ cosState WRITE setCosState NOTIFY cosStateChanged)
    Q_PROPERTY(bool fogState READ fogState WRITE setFogState NOTIFY fogStateChanged)
    Q_PROPERTY(bool doorState READ doorState WRITE setDoorState NOTIFY doorStateChanged)

    Q_PROPERTY(bool warningActive READ warningActive WRITE setWarningActive NOTIFY warningActiveChanged)
    Q_PROPERTY(QString warningText READ warningText WRITE setWarningText NOTIFY warningTextChanged)
    Q_PROPERTY(bool blinkFlag READ blinkFlag WRITE setBlinkFlag NOTIFY blinkFlagChanged)

    Q_PROPERTY(int batteryValue READ batteryValue WRITE setBatteryValue NOTIFY batteryValueChanged)

    Q_PROPERTY(bool flTireState READ flTireState WRITE setFlTireState NOTIFY flTireStateChanged)
    Q_PROPERTY(bool frTireState READ frTireState WRITE setFrTireState NOTIFY frTireStateChanged)
    Q_PROPERTY(bool rlTireState READ rlTireState WRITE setRlTireState NOTIFY rlTireStateChanged)
    Q_PROPERTY(bool rrTireState READ rrTireState WRITE setRrTireState NOTIFY rrTireStateChanged)

    Q_PROPERTY(bool flDoorState READ flDoorState WRITE setFlDoorState NOTIFY flDoorStateChanged)
    Q_PROPERTY(bool frDoorState READ frDoorState WRITE setFrDoorState NOTIFY frDoorStateChanged)
    Q_PROPERTY(bool rlDoorState READ rlDoorState WRITE setRlDoorState NOTIFY rlDoorStateChanged)
    Q_PROPERTY(bool rrDoorState READ rrDoorState WRITE setRrDoorState NOTIFY rrDoorStateChanged)

public:
    // --- 2. LIFE CYCLE ---
    explicit DashboardController(QObject *parent = nullptr);
    ~DashboardController();

    // --- 3. GETTERS ---
    double speedValue() const { return m_speedValue; }
    double speedAngle() const { return m_speedAngle; }
    double tachoValue() const { return m_tachoValue; }
    double tachoAngle() const { return m_tachoAngle; }

    bool leftTurnState() const { return m_leftTurnState; }
    bool rightTurnState() const { return m_rightTurnState; }
    bool batteryState() const { return m_batteryState; }
    bool engineState() const { return m_engineState; }

    bool seatbeltState() const { return m_seatbeltState; }
    bool aslState() const { return m_aslState; }
    bool hazardState() const { return m_hazardState; }
    bool phaState() const { return m_phaState; }
    bool cosState() const { return m_cosState; }
    bool fogState() const { return m_fogState; }
    bool doorState() const { return m_doorState; }

    bool warningActive() const { return m_warningActive; }
    QString warningText() const { return m_warningText; }
    bool blinkFlag() const { return m_blinkFlag; }

    int batteryValue() const { return m_batteryValue; }

    bool flTireState() const { return m_flTireState; }
    bool frTireState() const { return m_frTireState; }
    bool rlTireState() const { return m_rlTireState; }
    bool rrTireState() const { return m_rrTireState; }

    bool flDoorState() const { return m_flDoorState; }
    bool frDoorState() const { return m_frDoorState; }
    bool rlDoorState() const { return m_rlDoorState; }
    bool rrDoorState() const { return m_rrDoorState; }

    // --- 4. SETTERS ---
    void setSpeedValue(double val);
    void setSpeedAngle(double val);
    void setTachoValue(double val);
    void setTachoAngle(double val);

    void setLeftTurnState(bool val);
    void setRightTurnState(bool val);
    void setBatteryState(bool val);
    void setEngineState(bool val);

    void setSeatbeltState(bool val);
    void setAslState(bool val);
    void setHazardState(bool val);
    void setPhaState(bool val);
    void setCosState(bool val);
    void setFogState(bool val);
    void setDoorState(bool val);

    void setWarningActive(bool val);
    void setWarningText(const QString &val);
    void setBlinkFlag(bool val);

    void setBatteryValue(int val);

    void setFlTireState(bool val);
    void setFrTireState(bool val);
    void setRlTireState(bool val);
    void setRrTireState(bool val);

    void setFlDoorState(bool val);
    void setFrDoorState(bool val);
    void setRlDoorState(bool val);
    void setRrDoorState(bool val);

    // --- 5. QML INVOKABLES ---
    Q_INVOKABLE void setTachoFromSlider(double sliderPosition, double sliderWidth);
    Q_INVOKABLE void setSpeedFromSlider(double sliderPosition, double sliderWidth);
    Q_INVOKABLE void toggleLeftTurn();
    Q_INVOKABLE void toggleRightTurn();
    Q_INVOKABLE void toggleBattery();
    Q_INVOKABLE void toggleEngine();

    Q_INVOKABLE void toggleFlTire();
    Q_INVOKABLE void toggleFrTire();
    Q_INVOKABLE void toggleRlTire();
    Q_INVOKABLE void toggleRrTire();

    Q_INVOKABLE void toggleFlDoor();
    Q_INVOKABLE void toggleFrDoor();
    Q_INVOKABLE void toggleRlDoor();
    Q_INVOKABLE void toggleRrDoor();

    Q_INVOKABLE void toggleSeatbelt();
    Q_INVOKABLE void toggleAsl();
    Q_INVOKABLE void toggleHazard();
    Q_INVOKABLE void togglePha();
    Q_INVOKABLE void toggleCos();
    Q_INVOKABLE void toggleFog();
    Q_INVOKABLE void toggleWarningActive();

    Q_INVOKABLE void setBatteryFromSlider(double sliderPosition, double sliderWidth);

signals:
    // --- 6. CHANGE SIGNALS ---
    void speedValueChanged();
    void speedAngleChanged();
    void tachoValueChanged();
    void tachoAngleChanged();

    void leftTurnStateChanged();
    void rightTurnStateChanged();
    void batteryStateChanged();
    void engineStateChanged();

    void seatbeltStateChanged();
    void aslStateChanged();
    void hazardStateChanged();
    void phaStateChanged();
    void cosStateChanged();
    void fogStateChanged();
    void doorStateChanged();

    void warningActiveChanged();
    void warningTextChanged();
    void blinkFlagChanged();

    void batteryValueChanged();

    void flTireStateChanged();
    void frTireStateChanged();
    void rlTireStateChanged();
    void rrTireStateChanged();

    void flDoorStateChanged();
    void frDoorStateChanged();
    void rlDoorStateChanged();
    void rrDoorStateChanged();

private slots:
    // --- 7. SERIAL & TIMERS ---
    void readSerialData();
    void sendSerialCommand();
    void updateAnimation();
    void blinkSignals();

private:
    static double clamp(double value, double minValue, double maxValue);
    void updateWarningState();

    // --- 8. STATE VARIABLES ---
    double m_speedValue;
    double m_speedAngle;
    double m_tachoValue;
    double m_tachoAngle;

    bool m_leftTurnState;
    bool m_rightTurnState;
    bool m_batteryState;
    bool m_engineState;

    bool m_seatbeltState;
    bool m_aslState;
    bool m_hazardState;
    bool m_phaState;
    bool m_cosState;
    bool m_fogState;
    bool m_doorState;

    bool m_warningActive;
    QString m_warningText;
    bool m_blinkFlag;

    int m_batteryValue;

    bool m_flTireState;
    bool m_frTireState;
    bool m_rlTireState;
    bool m_rrTireState;

    bool m_flDoorState;
    bool m_frDoorState;
    bool m_rlDoorState;
    bool m_rrDoorState;

    // --- 9. SERIAL & ANIMATION SYSTEM ---
    QSerialPort *serial;
    QTimer *animationTimer;
    QTimer *blinkTimer;

    bool m_wasWarningActive;
    bool m_isStartupAnimating;
    int m_startupFrameCounter;
    int m_targetSpeed;
    int m_targetEnergy;
};

#endif // DASHBOARDCONTROLLER_H
