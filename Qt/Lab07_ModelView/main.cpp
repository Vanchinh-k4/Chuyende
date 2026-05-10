#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext> // Thư viện bắt buộc để truyền C++ sang QML
#include "bluetoothmodel.h" // Nhúng class Model của bạn vào

int main(int argc, char *argv[])
{
#if QT_VERSION < QT_VERSION_CHECK(6, 0, 0)
    QCoreApplication::setAttribute(Qt::AA_EnableHighDpiScaling);
#endif
    QGuiApplication app(argc, argv);

    // 1. Khởi tạo model C++
    BluetoothModel myModel;

    QQmlApplicationEngine engine;

    // 2. "Bơm" model này sang QML và đặt tên cho nó là "myBTModel"
    // Phải làm BƯỚC NÀY TRƯỚC KHI load file main.qml
    engine.rootContext()->setContextProperty("myBTModel", &myModel);

    // 3. Load giao diện QML
    const QUrl url(QStringLiteral("qrc:/main.qml"));
    QObject::connect(&engine, &QQmlApplicationEngine::objectCreated,
                     &app, [url](QObject *obj, const QUrl &objUrl) {
                         if (!obj && url == objUrl)
                             QCoreApplication::exit(-1);
                     }, Qt::QueuedConnection);
    engine.load(url);

    return app.exec();
}