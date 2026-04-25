#ifndef DEVICEMODEL_H
#define DEVICEMODEL_H

#include <QAbstractListModel>
#include <QString>
#include <QList>

struct DeviceItem {
    QString macID;
    QString nameDevice;
};

class DeviceModel : public QAbstractListModel
{
    Q_OBJECT
public:
    enum DeviceRoles {
        MacIDRole = Qt::UserRole + 1,
        NameDeviceRole
    };

    explicit DeviceModel(QObject *parent = nullptr);

    int rowCount(const QModelIndex &parent = QModelIndex()) const override;
    QVariant data(const QModelIndex &index, int role = Qt::DisplayRole) const override;
    QHash<int, QByteArray> roleNames() const override;

    Q_INVOKABLE void addDevice(const QString &mac, const QString &name);

private:
    QList<DeviceItem> m_devices;
};

#endif
