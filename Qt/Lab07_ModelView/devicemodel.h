#ifndef DEVICEMODEL_H
#define DEVICEMODEL_H

#include <QAbstractListModel>

class DeviceModel : public QAbstractListModel
{
    Q_OBJECT

public:
    enum DeviceRoles {
        AddressRole = Qt::UserRole + 1,
        LabelRole
    };

    struct DeviceInfo {
        QString macAddress;
        QString deviceLabel;
    };

    explicit DeviceModel(QObject *parent = nullptr);

    int rowCount(const QModelIndex &parent = QModelIndex()) const override;
    QVariant data(const QModelIndex &index, int role) const override;
    QHash<int, QByteArray> roleNames() const override;

    Q_INVOKABLE void insertDevice(const QString &mac, const QString &name);

private:
    QList<DeviceInfo> m_deviceList;
};

#endif
