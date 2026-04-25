#include "devicemodel.h"

DeviceModel::DeviceModel(QObject *parent)
    : QAbstractListModel(parent)
{
}

int DeviceModel::rowCount(const QModelIndex &parent) const
{
    Q_UNUSED(parent);
    return m_deviceList.size();
}

QVariant DeviceModel::data(const QModelIndex &index, int role) const
{
    if (!index.isValid() || index.row() >= m_deviceList.size())
        return QVariant();

    const DeviceInfo &item = m_deviceList.at(index.row());

    if (role == AddressRole) return item.macAddress;
    if (role == LabelRole) return item.deviceLabel;

    return QVariant();
}

QHash<int, QByteArray> DeviceModel::roleNames() const
{
    QHash<int, QByteArray> roles;
    roles[AddressRole] = "mac";
    roles[LabelRole] = "name";
    return roles;
}

void DeviceModel::insertDevice(const QString &mac, const QString &name)
{
    if (mac.isEmpty() || name.isEmpty()) return;

    beginInsertRows(QModelIndex(), m_deviceList.size(), m_deviceList.size());
    m_deviceList.append({mac, name});
    endInsertRows();
}
