#include "bluetoothmodel.h"

BluetoothModel::BluetoothModel(QObject *parent): QAbstractListModel(parent)
{}

int BluetoothModel::rowCount(const QModelIndex &parent) const
{
    if (parent.isValid())
        return 0;
    return m_devices.count();
}

QVariant BluetoothModel::data(const QModelIndex &index, int role) const
{
    if (!index.isValid() || index.row() < 0 || index.row() >= m_devices.count())
        return QVariant();

    const BluetoothDevice &device = m_devices[index.row()];

    switch (role) {
    case MacIDRole:
        return device.macID;
    case NameDeviceRole:
        return device.nameDevice;
    case IndexRole:
        return index.row() + 1;
    }
    return QVariant();
}

QHash<int, QByteArray> BluetoothModel::roleNames() const
{
    QHash<int, QByteArray> roles;
    roles[MacIDRole]      = "macID";
    roles[NameDeviceRole] = "nameDevice";
    roles[IndexRole]      = "indexDevice";
    return roles;
}

void BluetoothModel::addDevice(const QString &macID, const QString &nameDevice)
{
    // Validate: both fields must be non-empty
    if (macID.trimmed().isEmpty() || nameDevice.trimmed().isEmpty())
        return;

    beginInsertRows(QModelIndex(), m_devices.count(), m_devices.count());
    m_devices.append({macID.trimmed(), nameDevice.trimmed()});
    endInsertRows();
}