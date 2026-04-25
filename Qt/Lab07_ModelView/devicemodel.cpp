#include "devicemodel.h"

DeviceModel::DeviceModel(QObject *parent) : QAbstractListModel(parent) {}

int DeviceModel::rowCount(const QModelIndex &parent) const {
    if (parent.isValid()) return 0;
    return m_devices.count();
}

QVariant DeviceModel::data(const QModelIndex &index, int role) const {
    if (!index.isValid() || index.row() >= m_devices.count()) return QVariant();

    const DeviceItem &item = m_devices[index.row()];
    if (role == MacIDRole) return item.macID;
    if (role == NameDeviceRole) return item.nameDevice;

    return QVariant();
}

QHash<int, QByteArray> DeviceModel::roleNames() const {
    QHash<int, QByteArray> roles;
    roles[MacIDRole] = "macID";
    roles[NameDeviceRole] = "nameDevice";
    return roles;
}

void DeviceModel::addDevice(const QString &mac, const QString &name) {
    if (mac.isEmpty() || name.isEmpty()) return;

    beginInsertRows(QModelIndex(), rowCount(), rowCount());
    m_devices.append({mac, name});
    endInsertRows();
}
