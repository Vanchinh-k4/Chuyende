#include <QCoreApplication>
#include <QSerialPort>
#include <QTimer>
#include <QTextStream>

int main(int argc, char *argv[])
{
    QCoreApplication app(argc, argv);

    const QStringList args = app.arguments();
    const QString portName = (args.size() > 1) ? args.at(1) : QStringLiteral("/dev/ttyUSB0");
    const QByteArray message = (args.size() > 2)
                               ? args.at(2).toUtf8() + '\n'
                               : QByteArrayLiteral("Hello ESP32 from Qt SerialPort\\n");

    QSerialPort serial;
    serial.setPortName(portName);
    serial.setBaudRate(QSerialPort::Baud115200);
    serial.setDataBits(QSerialPort::Data8);
    serial.setParity(QSerialPort::NoParity);
    serial.setStopBits(QSerialPort::OneStop);
    serial.setFlowControl(QSerialPort::NoFlowControl);

    if (!serial.open(QIODevice::ReadWrite)) {
        QTextStream(stderr) << "Khong mo duoc cong " << portName << ": "
                            << serial.errorString() << Qt::endl;
        return 1;
    }

    QTextStream(stdout) << "Da ket noi " << portName << " @115200" << Qt::endl;

    QObject::connect(&serial, &QSerialPort::readyRead, [&serial]() {
        const QByteArray data = serial.readAll();
        QTextStream(stdout) << "RX: " << QString::fromUtf8(data);
    });

    QObject::connect(&serial, &QSerialPort::bytesWritten, [](qint64 bytes) {
        QTextStream(stdout) << "TX bytes: " << bytes << Qt::endl;
    });

    QTimer timer;
    timer.setInterval(2000);
    QObject::connect(&timer, &QTimer::timeout, [&serial, message]() {
        serial.write(message);
    });

    serial.write(message);
    timer.start();

    return app.exec();
}
