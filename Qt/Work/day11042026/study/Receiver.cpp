#include "Receiver.h"

Receiver::Receiver(QObject *parent) {}

void Receiver::onDataReady(const QList<QString> &data)
{

    qDebug() << "Reciver: " << __FUNCTION__ << data.length();
}
