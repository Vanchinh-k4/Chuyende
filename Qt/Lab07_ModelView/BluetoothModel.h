struct BluetoothDevice {
    QString mac;
    QString name;
};

class BluetoothModel : public QAbstractListModel {
    Q_OBJECT
public:
    enum DeviceRoles { MacRole = Qt::UserRole + 1, NameRole };
    
    // Các hàm bắt buộc của QAbstractListModel
    int rowCount(const QModelIndex &parent = QModelIndex()) const override;
    QVariant data(const QModelIndex &index, int role = Qt::DisplayRole) const override;
    QHash<int, QByteArray> roleNames() const override;

    // Hàm để QML gọi xuống thêm dữ liệu
    Q_INVOKABLE void addDevice(const QString &mac, const QString &name);

private:
    QList<BluetoothDevice> m_devices;
};