#ifndef DEVICEMODEL_H
#define DEVICEMODEL_H

#include <QAbstractListModel>
#include <QList>
#include <QString>

class DeviceModel : public QAbstractListModel
{
    Q_OBJECT

public:
    enum DeviceRoles {
        MacIdRole = Qt::UserRole + 1,
        NameDeviceRole
    };

    explicit DeviceModel(QObject *parent = nullptr);

    int rowCount(const QModelIndex &parent = QModelIndex()) const override;
    QVariant data(const QModelIndex &index, int role) const override;
    QHash<int, QByteArray> roleNames() const override;

    Q_INVOKABLE bool addDevice(const QString &macId, const QString &nameDevice);

private:
    struct DeviceItem {
        QString macId;
        QString nameDevice;
    };

    QList<DeviceItem> m_devices;
};

#endif // DEVICEMODEL_H
