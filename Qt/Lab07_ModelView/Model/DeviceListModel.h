#ifndef DEVICELISTMODEL_H
#define DEVICELISTMODEL_H

#include <QAbstractListModel>
#include <QString>
#include <QVector>

class DeviceListModel : public QAbstractListModel
{
    Q_OBJECT

public:
    enum DeviceRoles {
        MacIdRole = Qt::UserRole + 1,
        NameDeviceRole
    };
    Q_ENUM(DeviceRoles)

    explicit DeviceListModel(QObject *parent = nullptr);

    int rowCount(const QModelIndex &parent = QModelIndex()) const override;
    QVariant data(const QModelIndex &index, int role = Qt::DisplayRole) const override;
    QHash<int, QByteArray> roleNames() const override;

    Q_INVOKABLE bool addDevice(const QString &macId, const QString &nameDevice);
    Q_INVOKABLE void clearAll();

private:
    struct DeviceInfo {
        QString macId;
        QString nameDevice;
    };

    QVector<DeviceInfo> m_devices;
};

#endif // DEVICELISTMODEL_H
