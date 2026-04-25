#ifndef DASHBOARDCONTROLLER_H
#define DASHBOARDCONTROLLER_H

#include <QObject>

class DashboardController : public QObject
{
    Q_OBJECT
    Q_PROPERTY(double tachoValue READ tachoValue NOTIFY tachoValueChanged)
    Q_PROPERTY(double speedValue READ speedValue NOTIFY speedValueChanged)
    Q_PROPERTY(double tachoAngle READ tachoAngle NOTIFY tachoAngleChanged)
    Q_PROPERTY(double speedAngle READ speedAngle NOTIFY speedAngleChanged)
    Q_PROPERTY(bool leftTurnState READ leftTurnState NOTIFY leftTurnStateChanged)
    Q_PROPERTY(bool rightTurnState READ rightTurnState NOTIFY rightTurnStateChanged)

public:
    explicit DashboardController(QObject *parent = nullptr);

    double tachoValue() const;
    double speedValue() const;
    double tachoAngle() const;
    double speedAngle() const;
    bool leftTurnState() const;
    bool rightTurnState() const;

    Q_INVOKABLE void setTachoFromSlider(double sliderPosition, double sliderWidth);
    Q_INVOKABLE void setSpeedFromSlider(double sliderPosition, double sliderWidth);
    Q_INVOKABLE void toggleLeftTurn();
    Q_INVOKABLE void toggleRightTurn();

signals:
    void tachoValueChanged();
    void speedValueChanged();
    void tachoAngleChanged();
    void speedAngleChanged();
    void leftTurnStateChanged();
    void rightTurnStateChanged();

private:
    static double clamp(double value, double minValue, double maxValue);

    double m_tachoValue;
    double m_speedValue;
    double m_tachoAngle;
    double m_speedAngle;
    bool m_leftTurnState;
    bool m_rightTurnState;
};

#endif // DASHBOARDCONTROLLER_H
