void BluetoothModel::addDevice(const QString &mac, const QString &name) {
    if (mac.isEmpty() || name.isEmpty()) return; // Kiểm tra dữ liệu trống

    beginInsertRows(QModelIndex(), m_devices.size(), m_devices.size());
    m_devices.append({mac, name});
    endInsertRows(); // Tự động cập nhật ListView
}