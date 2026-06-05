<<<<<<< HEAD
    #ifndef ESP32MANAGER_H
    #define ESP32MANAGER_H

    #include <QObject>
    #include <QTimer>

    class Esp32Manager : public QObject
    {
        Q_OBJECT
        Q_PROPERTY(int speedAngle READ speedAngle NOTIFY speedAngleChanged)
        Q_PROPERTY(int tachoAngle READ tachoAngle NOTIFY tachoAngleChanged)
        Q_PROPERTY(bool isLeftSignalOn READ isLeftSignalOn NOTIFY isLeftSignalOnChanged)
        Q_PROPERTY(bool isRightSignalOn READ isRightSignalOn NOTIFY isRightSignalOnChanged)
        Q_PROPERTY(bool isDenCosOn READ isDenCosOn NOTIFY isDenCosOnChanged)
        Q_PROPERTY(bool isDenPhaOn READ isDenPhaOn NOTIFY isDenPhaOnChanged)
        Q_PROPERTY(bool isDenSmOn READ isDenSmOn NOTIFY isDenSmOnChanged)
        // Thêm Q_INVOKABLE phía trước để QML nhận biết và gọi được hàm này
        Q_INVOKABLE void sendCommand(const QString &cmd);
    public:
        explicit Esp32Manager(QObject *parent = nullptr);
        ~Esp32Manager();

        int speedAngle() const { return m_speedAngle; }
        int tachoAngle() const { return m_tachoAngle; }
        bool isLeftSignalOn() const { return m_isLeftSignalOn; }
        bool isRightSignalOn() const { return m_isRightSignalOn; }
        bool isDenCosOn() const { return m_isDenCosOn; }
        bool isDenPhaOn() const { return m_isDenPhaOn; }
        bool isDenSmOn() const { return m_isDenSmOn; }

    signals:
        void speedAngleChanged();         void tachoAngleChanged();
        void isLeftSignalOnChanged();     void isRightSignalOnChanged();
        void isDenCosOnChanged();         void isDenPhaOnChanged();
        void isDenSmOnChanged();

    private slots:
        void checkSerialData(); // Dùng QTimer thay thế readyRead

    private:
        int fd;
        QTimer *m_timer;
        int m_speedAngle = 0;             int m_tachoAngle = 0;
        bool m_isLeftSignalOn = false;    bool m_isRightSignalOn = false;
        bool m_isDenCosOn = false;        bool m_isDenPhaOn = false;
        bool m_isDenSmOn = false;
    };

    #endif // ESP32MANAGER_H
=======
#ifndef ESP32MANAGER_H
#define ESP32MANAGER_H

#include <QObject>
#include <QTimer>

class Esp32Manager : public QObject
{
    Q_OBJECT
    Q_PROPERTY(int speedAngle READ speedAngle NOTIFY speedAngleChanged)
    Q_PROPERTY(int tachoAngle READ tachoAngle NOTIFY tachoAngleChanged)
    Q_PROPERTY(bool isLeftSignalOn READ isLeftSignalOn NOTIFY isLeftSignalOnChanged)
    Q_PROPERTY(bool isRightSignalOn READ isRightSignalOn NOTIFY isRightSignalOnChanged)
    Q_PROPERTY(bool isDenCosOn READ isDenCosOn NOTIFY isDenCosOnChanged)
    Q_PROPERTY(bool isDenPhaOn READ isDenPhaOn NOTIFY isDenPhaOnChanged)
    Q_PROPERTY(bool isDenSmOn READ isDenSmOn NOTIFY isDenSmOnChanged)

public:
    explicit Esp32Manager(QObject *parent = nullptr);
    ~Esp32Manager();

    // Thêm Q_INVOKABLE phía trước để QML nhận biết và gọi được hàm này
    Q_INVOKABLE void sendCommand(const QString &cmd);

    int speedAngle() const { return m_speedAngle; }
    int tachoAngle() const { return m_tachoAngle; }
    bool isLeftSignalOn() const { return m_isLeftSignalOn; }
    bool isRightSignalOn() const { return m_isRightSignalOn; }
    bool isDenCosOn() const { return m_isDenCosOn; }
    bool isDenPhaOn() const { return m_isDenPhaOn; }
    bool isDenSmOn() const { return m_isDenSmOn; }

signals:
    void speedAngleChanged();         void tachoAngleChanged();
    void isLeftSignalOnChanged();     void isRightSignalOnChanged();
    void isDenCosOnChanged();         void isDenPhaOnChanged();
    void isDenSmOnChanged();

private slots:
    void checkSerialData(); // Dùng QTimer thay thế readyRead

private:
    int fd;
    QTimer *m_timer;
    int m_speedAngle = 0;             int m_tachoAngle = 0;
    bool m_isLeftSignalOn = false;    bool m_isRightSignalOn = false;
    bool m_isDenCosOn = false;        bool m_isDenPhaOn = false;
    bool m_isDenSmOn = false;
};

#endif // ESP32MANAGER_H
>>>>>>> origin/Nhom4_main
