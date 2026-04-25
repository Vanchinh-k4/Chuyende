#include <QCoreApplication>
#include <QSerialPort>
#include <QSerialPortInfo>
#include <QDebug>
#include <QTimer>

int main(int argc, char *argv[])
{
    QCoreApplication a(argc, argv);

    QSerialPort serial;
    QString portName = "";

    const auto ports = QSerialPortInfo::availablePorts();
    for (const QSerialPortInfo &info : ports) {
        if (info.portName().contains("USB") || info.portName().contains("ACM")) {
            portName = info.portName();
            break;
        }
    }

    if (portName.isEmpty()) {
        qDebug() << "Error: ESP32 not found";
        return -1;
    }

    serial.setPortName(portName);
    serial.setBaudRate(QSerialPort::Baud115200);
    serial.setDataBits(QSerialPort::Data8);
    serial.setParity(QSerialPort::NoParity);
    serial.setStopBits(QSerialPort::OneStop);
    serial.setFlowControl(QSerialPort::NoFlowControl);

    if (!serial.open(QIODevice::ReadWrite)) {
        qDebug() << "Error: Cannot open port";
        return -1;
    }

    qDebug() << "Connected:" << portName << "Baudrate: 115200";

    QObject::connect(&serial, &QSerialPort::readyRead, [&]() {
        qDebug() << "Receive:" << serial.readAll();
    });

    QTimer *timer = new QTimer(&a);
    QObject::connect(timer, &QTimer::timeout, [&]() {
        serial.write("Hello ESP32\n");
    });
    timer->start(2000);

    return a.exec();
}
