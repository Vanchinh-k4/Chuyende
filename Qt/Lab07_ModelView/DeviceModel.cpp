#include "DeviceModel.h"

DeviceModel::DeviceModel(QObject *parent)
    : QAbstractListModel(parent)
{}

int DeviceModel::rowCount(const QModelIndex &parent) const
{
    Q_UNUSED(parent);
    return m_list.size();
}

QVariant DeviceModel::data(const QModelIndex &index, int role) const
{
    if (!index.isValid())
        return QVariant();

    const Device &d = m_list[index.row()];

    switch (role) {
    case MacRole: return d.macID;
    case NameRole: return d.name;
    default: return QVariant();
    }
}

QHash<int, QByteArray> DeviceModel::roleNames() const
{
    return {
        {MacRole, "macID"},
        {NameRole, "nameDevice"}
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
