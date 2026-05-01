#include "DeviceModel.h"

DeviceModel::DeviceModel(QObject *parent)
    : QAbstractListModel(parent)
{
}

int DeviceModel::rowCount(const QModelIndex &parent) const
{
    if (parent.isValid()) {
        return 0;
    }

    return m_devices.count();
}

QVariant DeviceModel::data(const QModelIndex &index, int role) const
{
    if (!index.isValid() || index.row() < 0 || index.row() >= m_devices.size()) {
        return {};
    }

    const DeviceItem &item = m_devices.at(index.row());
    switch (role) {
    case MacIdRole:
        return item.macId;
    case NameDeviceRole:
        return item.nameDevice;
    default:
        return {};
    }
}

QHash<int, QByteArray> DeviceModel::roleNames() const
{
    return {
        { MacIdRole, "macId" },
        { NameDeviceRole, "nameDevice" }
    };
}

bool DeviceModel::addDevice(const QString &macId, const QString &nameDevice)
{
    const QString trimmedMac = macId.trimmed();
    const QString trimmedName = nameDevice.trimmed();

    // Lab requirement: allow any text, only block empty inputs.
    if (trimmedMac.isEmpty() || trimmedName.isEmpty()) {
        return false;
    }

    const int row = m_devices.count();
    beginInsertRows(QModelIndex(), row, row);
    m_devices.append({ trimmedMac, trimmedName });
    endInsertRows();

    return true;
}
