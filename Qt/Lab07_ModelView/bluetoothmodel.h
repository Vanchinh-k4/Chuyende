#ifndef BLUETOOTHMODEL_H
#define BLUETOOTHMODEL_H

#include <QAbstractListModel>
#include <QList>
#include <QString>

struct BluetoothDevice {
    QString macID;
    QString nameDevice;
};

class BluetoothModel : public QAbstractListModel
{
    Q_OBJECT
public:
    enum Roles {
        MacIDRole = Qt::UserRole + 1,
        NameDeviceRole,
        IndexRole
    };

    explicit BluetoothModel(QObject *parent = nullptr);

    int rowCount(const QModelIndex &parent = QModelIndex()) const override;
    QVariant data(const QModelIndex &index, int role = Qt::DisplayRole) const override;
    QHash<int, QByteArray> roleNames() const override;

    Q_INVOKABLE void addDevice(const QString &macID, const QString &nameDevice);

private:
    QList<BluetoothDevice> m_devices;
};

#endif // BLUETOOTHMODEL_H