#ifndef DEVICELISTMODEL_H
#define DEVICELISTMODEL_H

#include <QAbstractListModel>
#include <QStringList>
#include <QList>

struct DeviceItem {
    QString mac;
    QString name;
};

class DeviceListModel : public QAbstractListModel
{
    Q_OBJECT
public:
    enum DeviceRoles {
        MacRole = Qt::UserRole + 1,
        NameRole
    };

    explicit DeviceListModel(QObject *parent = nullptr);

    int rowCount(const QModelIndex &parent = QModelIndex()) const override;
    QVariant data(const QModelIndex &index, int role = Qt::DisplayRole) const override;
    QHash<int, QByteArray> roleNames() const override;

    Q_INVOKABLE void addDevice(const QString &mac, const QString &name);

private:
    QList<DeviceItem> m_devices;
};

#endif // DEVICELISTMODEL_H
