#include "../header/esp32manager.h"
#include <QDebug>
#include <fcntl.h>   // Thư viện quản lý file Linux
#include <unistd.h>  // Thư viện đọc/ghi của Linux
#include <termios.h> // Thư viện cấu hình Baudrate Serial
#include <QStringList>

Esp32Manager::Esp32Manager(QObject *parent) : QObject(parent), fd(-1), m_speedAngle(0), m_tachoAngle(0)
{
    const char* portName = "/dev/ttyUSB0";

    // Mở cổng ở chế độ Đọc/Ghi và KHÔNG CHẶN dòng (O_NONBLOCK) để tránh treo app
    fd = open(portName, O_RDWR | O_NOCTTY | O_NONBLOCK);

    if (fd != -1) {
        struct termios options;
        tcgetattr(fd, &options);

        // Cấu hình tốc độ Baudrate 115200 chuẩn cho ESP32
        cfsetispeed(&options, B115200);
        cfsetospeed(&options, B115200);

        options.c_cflag |= (CLOCAL | CREAD);
        options.c_cflag &= ~PARENB; // No Parity
        options.c_cflag &= ~CSTOPB; // 1 Stop Bit
        options.c_cflag &= ~CSIZE;
        options.c_cflag |= CS8;     // 8 Data Bits

        // Sử dụng chế độ Raw (thô) để nhận chuỗi số nguyên vẹn tốt hơn ICANON
        options.c_lflag &= ~(ICANON | ECHO | ECHOE | ISIG);

        tcsetattr(fd, TCSANOW, &options);
        qDebug() << "=== ✅ Đã kết nối ESP32 qua driver Linux thuần thành công! ===";

        // Tạo bộ đếm thời gian liên tục 50ms kiểm tra dữ liệu một lần
        m_timer = new QTimer(this);
        connect(m_timer, &QTimer::timeout, this, &Esp32Manager::checkSerialData);
        m_timer->start(50);
    } else {
        qDebug() << "❌ Không thể mở cổng Serial Linux. Kiểm tra lại quyền truy cập hoặc cổng cắm!";
    }
}

Esp32Manager::~Esp32Manager()
{
    if (fd != -1) {
        close(fd);
    }
}

void Esp32Manager::checkSerialData()
{
    if (fd == -1) return;

    char buf[256];
    int bytesRead = read(fd, buf, sizeof(buf) - 1);

    // Sử dụng biến static để giữ lại dữ liệu thừa của lần đọc trước (Tránh vỡ gói tin)
    static QString totalBuffer = "";

    if (bytesRead > 0) {
        buf[bytesRead] = '\0'; // Kết thúc chuỗi văn bản ký tự C-style
        totalBuffer += QString::fromUtf8(buf);

        // Chỉ xử lý khi bộ đệm nhận được ký tự xuống dòng '\n' (Dấu hiệu kết thúc gói từ ESP32)
        if (totalBuffer.contains('\n')) {
            QStringList lines = totalBuffer.split('\n');

            // Dòng cuối cùng có thể chưa nhận đủ dữ liệu, giữ lại để xử lý ở lượt sau
            totalBuffer = lines.last();

            // Lấy dòng hoàn chỉnh mới nhất để bóc tách dữ liệu
            QString currentLine = lines.at(lines.size() - 2).trimmed();
            QStringList dataList = currentLine.split(",");

            // KIỂM TRA ĐỦ 7 THÀNH PHẦN
            if (dataList.size() == 7) {
                bool ok[7];
                int values[7];
                for(int i = 0; i < 7; i++) {
                    values[i] = dataList.at(i).toInt(&ok[i]);
                }

                // Nếu tất cả các thành phần bóc tách dữ liệu đều thành công định dạng số
                if (ok[0] && ok[1] && ok[2] && ok[3] && ok[4] && ok[5] && ok[6]) {

                    // 1. Cập nhật góc kim vận tốc (Bên trái)
                    if (m_speedAngle != values[0]) {
                        m_speedAngle = values[0];
                        emit speedAngleChanged();
                    }

                    // 2. Cập nhật góc kim vòng tua (Bên phải)
                    if (m_tachoAngle != values[1]) {
                        m_tachoAngle = values[1];
                        emit tachoAngleChanged();
                    }

                    // 3. Cập nhật trạng thái Xi nhan trái
                    bool currentLeft = (values[2] == 1);
                    if (m_isLeftSignalOn != currentLeft) {
                        m_isLeftSignalOn = currentLeft;
                        emit isLeftSignalOnChanged();
                    }

                    // 4. Cập nhật trạng thái Xi nhan phải
                    bool currentRight = (values[3] == 1);
                    if (m_isRightSignalOn != currentRight) {
                        m_isRightSignalOn = currentRight;
                        emit isRightSignalOnChanged();
                    }

                    // 5. Cập nhật trạng thái Đèn Cos
                    bool currentCos = (values[4] == 1);
                    if (m_isDenCosOn != currentCos) {
                        m_isDenCosOn = currentCos;
                        emit isDenCosOnChanged();
                    }

                    // 6. Cập nhật trạng thái Đèn Pha
                    bool currentPha = (values[5] == 1);
                    if (m_isDenPhaOn != currentPha) {
                        m_isDenPhaOn = currentPha;
                        emit isDenPhaOnChanged();
                    }

                    // 7. Cập nhật trạng thái Đèn Sương Mù
                    bool currentSm = (values[6] == 1);
                    if (m_isDenSmOn != currentSm) {
                        m_isDenSmOn = currentSm;
                        emit isDenSmOnChanged();
                    }
                }
            }
        }
    }
}

void Esp32Manager::sendCommand(const QString &cmd)
{
    // Chống sập ứng dụng nếu cổng chưa sẵn sàng hoặc chuỗi rỗng
    if (fd == -1 || cmd.isEmpty()) {
        return;
    }

    // Chuyển đổi sang QByteArray an toàn vùng nhớ Stack, tự động quản lý Heap
    QByteArray byteData = cmd.toUtf8() + "\n";

    // Gửi chuỗi dữ liệu an toàn xuống hệ thống Linux
    write(fd, byteData.constData(), byteData.size());
}
