#ifndef DASHBOARDCONTROLLER_H
#define DASHBOARDCONTROLLER_H

#include <QObject>
#include <QSerialPort>      // THÊM MỚI
#include <QSerialPortInfo>  // THÊM MỚI
#include <QJsonDocument>    // THÊM MỚI
#include <QJsonObject>      // THÊM MỚI

class DashboardController : public QObject
{
    Q_OBJECT

    // 2 Biến cho Slider (Giá trị thô)
    Q_PROPERTY(int speed READ speed WRITE setSpeed NOTIFY speedChanged)
    Q_PROPERTY(int tacho READ tacho WRITE setTacho NOTIFY tachoChanged)

    // THÊM MỚI: 2 Biến Góc quay để QML đọc (Kết quả sau khi C++ tính toán)
    Q_PROPERTY(double speedAngle READ speedAngle NOTIFY speedAngleChanged)
    Q_PROPERTY(double tachoAngle READ tachoAngle NOTIFY tachoAngleChanged)

    // 5 Biến cho Buttons
    Q_PROPERTY(bool turnLeft READ turnLeft WRITE setTurnLeft NOTIFY turnLeftChanged)
    Q_PROPERTY(bool turnRight READ turnRight WRITE setTurnRight NOTIFY turnRightChanged)
    Q_PROPERTY(bool hiBeam READ hiBeam WRITE setHiBeam NOTIFY hiBeamChanged)
    Q_PROPERTY(bool fogLight READ fogLight WRITE setFogLight NOTIFY fogLightChanged) // ĐÃ ĐỔI THÀNH FOG LIGHT
    Q_PROPERTY(bool dimLight READ dimLight WRITE setDimLight NOTIFY dimLightChanged) // ĐÃ ĐỔI THÀNH DIM LIGHT

public:
    explicit DashboardController(QObject *parent = nullptr);

    int speed() const;
    int tacho() const;
    double speedAngle() const; // THÊM MỚI
    double tachoAngle() const; // THÊM MỚI

    bool turnLeft() const;
    bool turnRight() const;
    bool hiBeam() const;
    bool fogLight() const; // ĐÃ ĐỔI
    bool dimLight() const; // ĐÃ ĐỔI

public slots:
    void setSpeed(int speed);
    void setTacho(int tacho);
    void setTurnLeft(bool turnLeft);
    void setTurnRight(bool turnRight);
    void setHiBeam(bool hiBeam);

    // void setEngineOil(bool engineOil);
    // void setBattery(bool battery);
    // void sendCommandToESP(QString cmd);

    void setFogLight(bool fogLight); // ĐÃ ĐỔI
    void setDimLight(bool dimLight); // ĐÃ ĐỔI
    void sendCommandToESP(QString cmd);

private slots:                     // <--- THÊM KHU VỰC NÀY
    void readSerialData();         // <--- THÊM DÒNG NÀY

signals:
    void speedChanged();
    void tachoChanged();
    void speedAngleChanged(); // THÊM MỚI
    void tachoAngleChanged(); // THÊM MỚI

    void turnLeftChanged();
    void turnRightChanged();
    void hiBeamChanged();
    void fogLightChanged(); // ĐÃ ĐỔI
    void dimLightChanged(); // ĐÃ ĐỔI

private:
    int m_speed;
    int m_tacho;
    double m_speedAngle; // THÊM MỚI
    double m_tachoAngle; // THÊM MỚI

    bool m_turnLeft;
    bool m_turnRight;
    bool m_hiBeam;

    // bool m_engineOil;
    // bool m_battery;

    bool m_fogLight; // ĐÃ ĐỔI
    bool m_dimLight; // ĐÃ ĐỔI


    QSerialPort *serial;   // THÊM MỚI: Đối tượng quản lý cáp USB
    void connectToESP();   // THÊM MỚI: Hàm khởi tạo kết nối
};

#endif // DASHBOARDCONTROLLER_H