#pragma once

#include <QObject>
#include <QTimer>

class DashboardController : public QObject
{
    Q_OBJECT
    Q_PROPERTY(int tachoValue READ tachoValue NOTIFY tachoValueChanged)
    Q_PROPERTY(int speedValue READ speedValue NOTIFY speedValueChanged)
    Q_PROPERTY(qreal tachoAngle READ tachoAngle NOTIFY tachoAngleChanged)
    Q_PROPERTY(qreal speedAngle READ speedAngle NOTIFY speedAngleChanged)
    Q_PROPERTY(bool turnLeftEnabled READ turnLeftEnabled NOTIFY turnLeftChanged)
    Q_PROPERTY(bool turnRightEnabled READ turnRightEnabled NOTIFY turnRightChanged)
    Q_PROPERTY(bool turnLeftBlinkVisible READ turnLeftBlinkVisible NOTIFY turnLeftBlinkVisibleChanged)
    Q_PROPERTY(bool turnRightBlinkVisible READ turnRightBlinkVisible NOTIFY turnRightBlinkVisibleChanged)
    Q_PROPERTY(bool hiBeamEnabled READ hiBeamEnabled NOTIFY hiBeamChanged)
    Q_PROPERTY(bool engineOilEnabled READ engineOilEnabled NOTIFY engineOilChanged)
    Q_PROPERTY(bool batteryEnabled READ batteryEnabled NOTIFY batteryChanged)

public:
    explicit DashboardController(QObject *parent = nullptr);

    int tachoValue() const;
    int speedValue() const;
    qreal tachoAngle() const;
    qreal speedAngle() const;
    bool turnLeftEnabled() const;
    bool turnRightEnabled() const;
    bool turnLeftBlinkVisible() const;
    bool turnRightBlinkVisible() const;
    bool hiBeamEnabled() const;
    bool engineOilEnabled() const;
    bool batteryEnabled() const;

    Q_INVOKABLE void setTachoFromSlider(int sliderValue);
    Q_INVOKABLE void setSpeedFromSlider(int sliderValue);
    Q_INVOKABLE void toggleTurnLeft();
    Q_INVOKABLE void toggleTurnRight();
    Q_INVOKABLE void toggleHiBeam();
    Q_INVOKABLE void toggleEngineOil();
    Q_INVOKABLE void toggleBattery();

private slots:
    void updateBlinkState();

signals:
    void tachoValueChanged();
    void speedValueChanged();
    void tachoAngleChanged();
    void speedAngleChanged();
    void turnLeftChanged();
    void turnRightChanged();
    void turnLeftBlinkVisibleChanged();
    void turnRightBlinkVisibleChanged();
    void hiBeamChanged();
    void engineOilChanged();
    void batteryChanged();

private:
    void updateBlinkTimer();
    static int clampValue(int value, int minimum, int maximum);
    static qreal mapSliderToAngle(int sliderValue, int sliderMinimum, int sliderMaximum, qreal angleMinimum, qreal angleMaximum);

    int m_tachoValue = 0;
    int m_speedValue = 0;
    qreal m_tachoAngle = -135.0;
    qreal m_speedAngle = -135.0;
    bool m_turnLeftEnabled = false;
    bool m_turnRightEnabled = false;
    bool m_turnLeftBlinkVisible = false;
    bool m_turnRightBlinkVisible = false;
    bool m_hiBeamEnabled = false;
    bool m_engineOilEnabled = false;
    bool m_batteryEnabled = false;
    QTimer m_blinkTimer;
};
