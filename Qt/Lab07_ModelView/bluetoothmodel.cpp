#include "bluetoothmodel.h"

BluetoothModel::BluetoothModel(QObject *parent) : QAbstractListModel(parent) {}

int BluetoothModel::rowCount(const QModelIndex &parent) const
{
    if (parent.isValid()) return 0;
    return m_devices.count();
}

QVariant BluetoothModel::data(const QModelIndex &index, int role) const
{
    if (!index.isValid() || index.row() >= m_devices.count()) return QVariant();

    const DeviceData &device = m_devices[index.row()];
    if (role == MacRole) return device.macID;
    else if (role == NameRole) return device.nameDevice;

    return QVariant();
}

QHash<int, QByteArray> BluetoothModel::roleNames() const
{
    QHash<int, QByteArray> roles;
    roles[MacRole] = "macAddress";
    roles[NameRole] = "deviceName";
    return roles;
}

void BluetoothModel::addDevice(const QString &mac, const QString &name)
{
    if (mac.trimmed().isEmpty() || name.trimmed().isEmpty()) {
        return;
    }

    int newRow = m_devices.count();

    beginInsertRows(QModelIndex(), newRow, newRow);
    m_devices.append({mac, name});
    endInsertRows();
}