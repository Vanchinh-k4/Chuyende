#include "devicemodel.h"

DeviceModel::DeviceModel(QObject *parent)
    : QAbstractListModel(parent)
{
}

int DeviceModel::rowCount(const QModelIndex &) const
{
    return m_list.size();
}

QVariant DeviceModel::data(const QModelIndex &index, int role) const
{
    if (!index.isValid() || index.row() >= m_list.size())
        return {};

    const Device &d = m_list[index.row()];

    switch (role) {
    case MacRole: return d.mac;
    case NameRole: return d.name;
    }

    return {};
}

QHash<int, QByteArray> DeviceModel::roleNames() const
{
    return {
        {MacRole, "mac"},
        {NameRole, "name"}
    };
}

void DeviceModel::addDevice(const QString &mac, const QString &name)
{
    if (mac.isEmpty() || name.isEmpty())
        return;

    beginInsertRows(QModelIndex(), m_list.size(), m_list.size());
    m_list.append({mac, name});
    endInsertRows();
}