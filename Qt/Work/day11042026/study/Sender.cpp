#include "Sender.h"

Sender::Sender(QObject *parent) {}

void Sender::dataSend()
{
    QList<QString> data;
    data.append("VKU");
    data.append("2026");
    data.append("IR");

    emit dataReady(data);
}

int Sender::getValue() const
{
    return m_m_value;
}

void Sender::setValue(int newM_value)
{
    if (m_m_value == newM_value)
        return;
    m_m_value = newM_value;
    emit valueChanged();
}
