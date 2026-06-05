#ifndef GPSMANAGER_H
#define GPSMANAGER_H

#include <QObject>

class GPSManager : public QObject
{
    Q_OBJECT

public:
    explicit GPSManager(QObject *parent = nullptr);
};

#endif // GPSMANAGER_H