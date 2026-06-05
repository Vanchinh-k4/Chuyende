#include "devicelistmodel.h"
#include <QDebug>

DeviceListModel::DeviceListModel(QObject *parent)
    : QAbstractListModel(parent)
{
}

int DeviceListModel::rowCount(const QModelIndex &parent) const
{
    if (parent.isValid())
        return 0;

    return m_devices.count();
}

QVariant DeviceListModel::data(const QModelIndex &index, int role) const
{
    if (!index.isValid())
        return QVariant();

    const DeviceItem &item = m_devices[index.row()];
    if (role == MacRole)
        return item.mac;
    else if (role == NameRole)
        return item.name;

    return QVariant();
}

QHash<int, QByteArray> DeviceListModel::roleNames() const
{
    QHash<int, QByteArray> roles;
    roles[MacRole] = "macID";
    roles[NameRole] = "nameDevice";
    return roles;
}

void DeviceListModel::addDevice(const QString &mac, const QString &name)
{
    if (mac.trimmed().isEmpty() || name.trimmed().isEmpty()) {
        qWarning() << "Cannot add device: MAC or Name is empty.";
        return;
    }

    beginInsertRows(QModelIndex(), m_devices.count(), m_devices.count());
    DeviceItem newItem;
    newItem.mac = mac;
    newItem.name = name;
    m_devices.append(newItem);
    endInsertRows();
}
