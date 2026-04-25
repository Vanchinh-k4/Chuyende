#ifndef DEVICEMODEL_H
#define DEVICEMODEL_H

#include <QAbstractListModel>

class DeviceModel : public QAbstractListModel
{
    Q_OBJECT

public:
    explicit DeviceModel(QObject *parent = nullptr);

    enum Roles {
        MacRole = Qt::UserRole + 1,
        NameRole
    };

    struct Device {
        QString mac;
        QString name;
    };

    // ===== override =====
    int rowCount(const QModelIndex &parent = QModelIndex()) const override;
    QVariant data(const QModelIndex &index, int role) const override;
    QHash<int, QByteArray> roleNames() const override;

    // ===== QML call =====
    Q_INVOKABLE void addDevice(const QString &mac, const QString &name);

private:
    QList<Device> m_list;
};

#endif