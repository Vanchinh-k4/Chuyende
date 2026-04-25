#ifndef BLUETOOTHMODEL_H
#define BLUETOOTHMODEL_H

#include <QAbstractListModel>
#include <QStringList>

struct DeviceData {
    QString macID;
    QString nameDevice;
};

class BluetoothModel : public QAbstractListModel
{
    Q_OBJECT
public:
    enum DeviceRoles {
        MacRole = Qt::UserRole + 1,
        NameRole
    };

    explicit BluetoothModel(QObject *parent = nullptr);

    int rowCount(const QModelIndex &parent = QModelIndex()) const override;
    QVariant data(const QModelIndex &index, int role = Qt::DisplayRole) const override;
    QHash<int, QByteArray> roleNames() const override;

    Q_INVOKABLE void addDevice(const QString &mac, const QString &name);

private:
    QList<DeviceData> m_devices;
};

#endif // BLUETOOTHMODEL_H