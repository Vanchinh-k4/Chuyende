#include <QCoreApplication>
#include <QSerialPort>
#include <QSerialPortInfo>
#include <QSocketNotifier>
#include <QTextStream>

int main(int argc, char *argv[])
{
    QCoreApplication app(argc, argv);

    QTextStream out(stdout);
    QTextStream err(stderr);

    if (argc < 2) {
        err << "Usage: Serial_demo_Lab7 <port_name>\n";
        err << "Example: Serial_demo_Lab7 /dev/ttyUSB0\n";
        err << "Available ports:\n";
        const auto ports = QSerialPortInfo::availablePorts();
        for (const QSerialPortInfo &port : ports) {
            err << "  - " << port.portName();
            if (!port.description().isEmpty()) {
                err << " (" << port.description() << ")";
            }
            err << "\n";
        }
        return 1;
    }

    QSerialPort serial;
    serial.setPortName(QString::fromLocal8Bit(argv[1]));
    serial.setBaudRate(QSerialPort::Baud115200);
    serial.setDataBits(QSerialPort::Data8);
    serial.setParity(QSerialPort::NoParity);
    serial.setStopBits(QSerialPort::OneStop);
    serial.setFlowControl(QSerialPort::NoFlowControl);

    if (!serial.open(QIODevice::ReadWrite)) {
        err << "Open port failed: " << serial.errorString() << "\n";
        return 2;
    }

    out << "Connected to " << serial.portName() << " @115200\n";
    out << "Type text then Enter to send. Type 'exit' to quit.\n";
    out.flush();

    QObject::connect(&serial, &QSerialPort::readyRead, [&serial, &out]() {
        const QByteArray payload = serial.readAll();
        out << "RX: " << QString::fromUtf8(payload);
        out.flush();
    });

    QSocketNotifier inputNotifier(fileno(stdin), QSocketNotifier::Read);
    QObject::connect(&inputNotifier, &QSocketNotifier::activated, [&serial, &out, &app]() {
        QTextStream in(stdin);
        const QString line = in.readLine();
        if (line.compare(QStringLiteral("exit"), Qt::CaseInsensitive) == 0) {
            app.quit();
            return;
        }

        serial.write(line.toUtf8());
        serial.write("\r\n");
        serial.flush();

        out << "TX: " << line << "\n";
        out.flush();
    });

    return app.exec();
}
