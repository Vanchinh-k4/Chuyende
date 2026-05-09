#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>   // Đã có
#include "dashboard.h"   // Đã có

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    QQmlApplicationEngine engine;

    // --- ĐOẠN CẦN THÊM VÀO ĐÂY ---
    Dashboard myDashboard;
    // Dòng dưới đây cực kỳ quan trọng, nó "đặt tên" cho C++ ở phía QML là "backend"
    engine.rootContext()->setContextProperty("backend", &myDashboard);
    // ----------------------------

    const QUrl url(QStringLiteral("qrc:/Main.qml"));
    QObject::connect(&engine, &QQmlApplicationEngine::objectCreated,
                     &app, [url](QObject *obj, const QUrl &objUrl) {
                         if (!obj && url == objUrl)
                             QCoreApplication::exit(-1);
                     }, Qt::QueuedConnection);
    engine.load(url);

    return app.exec();
}