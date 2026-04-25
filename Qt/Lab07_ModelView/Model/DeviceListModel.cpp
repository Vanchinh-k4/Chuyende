#include "DeviceListModel.h"

DeviceListModel::DeviceListModel(QObject *parent)
    : QAbstractListModel(parent)
{
}

int DeviceListModel::rowCount(const QModelIndex &parent) const
{
    if (parent.isValid()) {
        return 0;
    }
    return m_devices.size();
}

QVariant DeviceListModel::data(const QModelIndex &index, int role) const
{
    if (!index.isValid() || index.row() < 0 || index.row() >= m_devices.size()) {
        return {};
    }

    const DeviceInfo &item = m_devices.at(index.row());

    switch (role) {
    case MacIdRole:
        return item.macId;
    case NameDeviceRole:
        return item.nameDevice;
    default:
        return {};
    }
}

QHash<int, QByteArray> DeviceListModel::roleNames() const
{
    return {
        {MacIdRole, "macId"},
        {NameDeviceRole, "nameDevice"}
    };
}

bool DeviceListModel::addDevice(const QString &macId, const QString &nameDevice)
{
    const QString mac = macId.trimmed();
    const QString name = nameDevice.trimmed();

    if (mac.isEmpty() || name.isEmpty()) {
        return false;
    }

    const int newRow = m_devices.size();
    beginInsertRows(QModelIndex(), newRow, newRow);
    m_devices.push_back({mac, name});
    endInsertRows();

    return true;
}

void DeviceListModel::clearAll()
{
    if (m_devices.isEmpty()) {
        return;
    }

    beginResetModel();
    m_devices.clear();
    endResetModel();
}
