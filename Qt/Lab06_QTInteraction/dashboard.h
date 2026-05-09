#ifndef DASHBOARD_H
#define DASHBOARD_H

#include <QObject>
#include <QDebug> // Dùng để in log ra màn hình

class Dashboard : public QObject
{
    Q_OBJECT

    // Q_PROPERTY: Khai báo biến này cho QML biết.
    // Khi C++ thay đổi tachoAngle, nó sẽ phát tín hiệu tachoAngleChanged báo cho QML tự cập nhật kim.
    Q_PROPERTY(float tachoAngle READ tachoAngle WRITE setTachoAngle NOTIFY tachoAngleChanged)
    Q_PROPERTY(float speedAngle READ speedAngle WRITE setSpeedAngle NOTIFY speedAngleChanged)

public:
    explicit Dashboard(QObject *parent = nullptr);

    float tachoAngle() const;
    float speedAngle() const;

    // Q_INVOKABLE: Cho phép QML có thể gọi trực tiếp các hàm này
    Q_INVOKABLE void updateTachoFromSlider(float percent);
    Q_INVOKABLE void updateSpeedFromSlider(float percent);
    Q_INVOKABLE void buttonClicked(QString btnName);

public slots:
    void setTachoAngle(float angle);
    void setSpeedAngle(float angle);

signals: // Tín hiệu gửi lên QML
    void tachoAngleChanged();
    void speedAngleChanged();

private:
    float m_tachoAngle;
    float m_speedAngle;
};

#endif // DASHBOARD_H