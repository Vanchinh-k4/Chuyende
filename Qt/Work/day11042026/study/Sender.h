#ifndef SENDER_H
#define SENDER_H

#include <QObject>

class Sender: public QObject
{
    Q_OBJECT
public:

    Q_PROPERTY(int m_value READ getValue WRITE setValue NOTIFY valueChanged FINAL);


    explicit Sender(QObject *parent = nullptr);

    void dataSend();

    int getValue() const;
    void setValue(int newM_value);

signals:
    void dataReady(const QList<QString> &data);

    void valueChanged();

public slots:

private:
    int m_m_value;
};

#endif // SENDER_H
