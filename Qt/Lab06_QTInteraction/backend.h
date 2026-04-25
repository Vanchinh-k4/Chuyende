#ifndef BACKEND_H
#define BACKEND_H

#include <QObject>

class Backend : public QObject
{
    Q_OBJECT

    Q_PROPERTY(double speedAngle READ speedAngle NOTIFY speedAngleChanged)
    Q_PROPERTY(double tachoAngle READ tachoAngle NOTIFY tachoAngleChanged)

public:
    explicit Backend(QObject *parent = nullptr);

    Q_INVOKABLE void setSpeed(double value);
    Q_INVOKABLE void setTacho(double value);

    double speedAngle() const;
    double tachoAngle() const;

signals:
    void speedAngleChanged();
    void tachoAngleChanged();   // ✅ gộp vào đây

private:
    double m_speedAngle;
    double m_tachoAngle;        // ✅ thêm dòng này
};

#endif // BACKEND_H
