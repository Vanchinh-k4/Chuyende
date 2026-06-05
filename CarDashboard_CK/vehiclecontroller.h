#ifndef VEHICLECONTROLLER_H
#define VEHICLECONTROLLER_H

#include <QObject>
#include <qqml.h>
#include <QTimer>
#include <QString>
#include <QList>
#include <QVariantMap>

#include <QSerialPort>
#include <QByteArray>

class VehicleController : public QObject
{
    Q_OBJECT
    QML_ELEMENT

    Q_PROPERTY(double tachoAngle  READ tachoAngle  NOTIFY tachoAngleChanged)
    Q_PROPERTY(double speedAngle  READ speedAngle  NOTIFY speedAngleChanged)
    Q_PROPERTY(double tachoValue  READ tachoValue  NOTIFY tachoValueChanged)
    Q_PROPERTY(double speedValue  READ speedValue  NOTIFY speedValueChanged)

    Q_PROPERTY(bool leftTurnActive  READ leftTurnActive  NOTIFY leftTurnActiveChanged)
    Q_PROPERTY(bool rightTurnActive READ rightTurnActive NOTIFY rightTurnActiveChanged)
    Q_PROPERTY(bool hazardActive    READ hazardActive    NOTIFY hazardActiveChanged)

    Q_PROPERTY(bool hiBeamActive  READ hiBeamActive  NOTIFY hiBeamActiveChanged)
    Q_PROPERTY(bool lowBeamActive READ lowBeamActive NOTIFY lowBeamActiveChanged)
    Q_PROPERTY(bool fogLightActive READ fogLightActive NOTIFY fogLightActiveChanged)

    Q_PROPERTY(bool oilActive     READ oilActive     NOTIFY oilActiveChanged)
    Q_PROPERTY(bool batteryActive READ batteryActive NOTIFY batteryActiveChanged)

    Q_PROPERTY(int driveMode READ driveMode NOTIFY driveModeChanged)

    // HMI: Call
    Q_PROPERTY(bool         callPopupVisible READ callPopupVisible NOTIFY callPopupVisibleChanged)
    Q_PROPERTY(QString      callerName       READ callerName       NOTIFY callerNameChanged)
    Q_PROPERTY(QString      callerNumber     READ callerNumber     NOTIFY callerNumberChanged)
    Q_PROPERTY(int          callCountdown    READ callCountdown    NOTIFY callCountdownChanged)
    Q_PROPERTY(int          missedCallCount  READ missedCallCount  NOTIFY missedCallCountChanged)
    Q_PROPERTY(QVariantList missedCallList   READ missedCallList   NOTIFY missedCallListChanged)
    Q_PROPERTY(QVariantList callHistoryList  READ callHistoryList  NOTIFY callHistoryListChanged)
    Q_PROPERTY(QVariantList contactList      READ contactList      NOTIFY contactListChanged)
    Q_PROPERTY(bool         callLedActive    READ callLedActive    NOTIFY callLedActiveChanged)
    Q_PROPERTY(bool         callActive       READ callActive       NOTIFY callActiveChanged)
    Q_PROPERTY(int          callDuration     READ callDuration     NOTIFY callDurationChanged)

    // HMI: Message
    Q_PROPERTY(QVariantList activeMessages READ activeMessages NOTIFY activeMessagesChanged)
    Q_PROPERTY(int          unreadMsgCount READ unreadMsgCount NOTIFY unreadMsgCountChanged)
    Q_PROPERTY(QVariantList allMessages    READ allMessages    NOTIFY allMessagesChanged)
    Q_PROPERTY(bool         msgLedActive   READ msgLedActive   NOTIFY msgLedActiveChanged)

public:
    explicit VehicleController(QObject *parent = nullptr);
    ~VehicleController();

    Q_INVOKABLE void setTachoValue(int value, int maxValue);
    Q_INVOKABLE void setSpeedValue(int value, int maxValue);
    Q_INVOKABLE void toggleLeftTurn();
    Q_INVOKABLE void toggleRightTurn();
    Q_INVOKABLE void toggleHazard();
    Q_INVOKABLE void toggleHiBeam();
    Q_INVOKABLE void toggleLowBeam();
    Q_INVOKABLE void toggleFogLight();
    Q_INVOKABLE void toggleOil();
    Q_INVOKABLE void toggleBattery();
    Q_INVOKABLE void setDriveMode(int mode);

    Q_INVOKABLE void simulateIncomingCall(const QString &name, const QString &number);
    Q_INVOKABLE void startOutgoingCall(const QString &name, const QString &number);
    Q_INVOKABLE void answerCall();
    Q_INVOKABLE void rejectCall();
    Q_INVOKABLE void endCall();

    Q_INVOKABLE void clearMissedCalls();
    Q_INVOKABLE void removeMissedCall(int index);
    Q_INVOKABLE void markMissedCallRead(int index);

    // ============================================================
    // MỚI SỬA:
    // Lịch sử cuộc gọi tổng: nhỡ, từ chối, đã nghe, đã gọi.
    // ============================================================
    Q_INVOKABLE void clearCallHistory();
    Q_INVOKABLE void removeCallHistory(int index);
    Q_INVOKABLE void markCallHistoryRead(int index);

    Q_INVOKABLE void simulateMessage(const QString &sender, const QString &content);
    Q_INVOKABLE void dismissMessage(int index);
    Q_INVOKABLE void readMessageFromPopup(int index);
    Q_INVOKABLE void markMessageRead(int index);
    Q_INVOKABLE void markAllMessagesRead();
    Q_INVOKABLE void removeMessage(int index);

    double tachoAngle() const { return m_tachoAngle; }
    double speedAngle() const { return m_speedAngle; }
    double tachoValue() const { return m_tachoValue; }
    double speedValue() const { return m_speedValue; }

    bool leftTurnActive() const { return m_leftTurnActive; }
    bool rightTurnActive() const { return m_rightTurnActive; }
    bool hazardActive() const { return m_hazardActive; }

    bool hiBeamActive() const { return m_hiBeamActive; }
    bool lowBeamActive() const { return m_lowBeamActive; }
    bool fogLightActive() const { return m_fogLightActive; }

    bool oilActive() const { return m_oilActive; }
    bool batteryActive() const { return m_batteryActive; }

    int driveMode() const { return m_driveMode; }

    bool callPopupVisible() const { return m_callPopupVisible; }
    QString callerName() const { return m_callerName; }
    QString callerNumber() const { return m_callerNumber; }
    int callCountdown() const { return m_callCountdown; }
    int missedCallCount() const { return m_missedCallCount; }
    QVariantList missedCallList() const { return m_missedCallList; }
    QVariantList callHistoryList() const { return m_callHistoryList; }
    QVariantList contactList() const { return m_contactList; }
    bool callLedActive() const { return m_callLedActive; }
    bool callActive() const { return m_callActive; }
    int callDuration() const { return m_callDuration; }

    QVariantList activeMessages() const { return m_activeMessages; }
    int unreadMsgCount() const { return m_unreadMsgCount; }
    QVariantList allMessages() const { return m_allMessages; }
    bool msgLedActive() const { return m_msgLedActive; }

signals:
    void tachoAngleChanged();
    void speedAngleChanged();
    void tachoValueChanged();
    void speedValueChanged();

    void leftTurnActiveChanged();
    void rightTurnActiveChanged();
    void hazardActiveChanged();

    void hiBeamActiveChanged();
    void lowBeamActiveChanged();
    void fogLightActiveChanged();

    void oilActiveChanged();
    void batteryActiveChanged();

    void driveModeChanged();

    void callPopupVisibleChanged();
    void callerNameChanged();
    void callerNumberChanged();
    void callCountdownChanged();
    void missedCallCountChanged();
    void missedCallListChanged();
    void callHistoryListChanged();
    void contactListChanged();
    void callLedActiveChanged();
    void callActiveChanged();
    void callDurationChanged();

    void activeMessagesChanged();
    void unreadMsgCountChanged();
    void allMessagesChanged();
    void msgLedActiveChanged();

private slots:
    void onCallCountdownTick();
    void onCallDurationTick();
    void onEspSerialReadyRead();

private:
    void setupEspSerial();
    void processEspLine(const QString &line);
    void sendEspOutputState();

    // ============================================================
    // MỚI SỬA:
    // Hàm phụ cho danh bạ và lịch sử cuộc gọi.
    // ============================================================
    void setupDefaultContacts();
    QString formatCallDuration(int seconds) const;
    void addCallHistory(const QString &name,
                        const QString &number,
                        const QString &status,
                        int durationSeconds,
                        bool read);
    void rejectIncomingCall(const QString &status);
    void recomputeMissedCallsFromHistory();

private:
    double m_tachoAngle = 147.0;
    double m_speedAngle = 147.0;
    double m_tachoValue = 0.0;
    double m_speedValue = 0.0;

    bool m_leftTurnActive = false;
    bool m_rightTurnActive = false;
    bool m_hazardActive = false;

    bool m_hiBeamActive = false;
    bool m_lowBeamActive = false;
    bool m_fogLightActive = false;

    bool m_oilActive = false;
    bool m_batteryActive = false;

    int m_driveMode = 0;

    bool m_callPopupVisible = false;
    QString m_callerName;
    QString m_callerNumber;
    int m_callCountdown = 30;
    int m_missedCallCount = 0;
    QVariantList m_missedCallList;
    QVariantList m_callHistoryList;
    QVariantList m_contactList;
    bool m_callLedActive = false;
    bool m_callActive = false;
    bool m_currentCallOutgoing = false;
    int m_callDuration = 0;

    QTimer *m_callCountdownTimer = nullptr;
    QTimer *m_callDurationTimer = nullptr;

    QVariantList m_activeMessages;
    int m_unreadMsgCount = 0;
    QVariantList m_allMessages;
    bool m_msgLedActive = false;
    int m_msgIdCounter = 0;

    QSerialPort *m_espSerial = nullptr;
    QByteArray m_espSerialBuffer;
};

#endif // VEHICLECONTROLLER_H
