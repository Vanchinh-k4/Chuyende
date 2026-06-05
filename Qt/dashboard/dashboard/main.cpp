#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include "esp32manager.h"

int main(int argc, char *argv[])
{
    QCoreApplication::setAttribute(Qt::AA_EnableHighDpiScaling);

    QGuiApplication app(argc, argv);

    Esp32Manager esp32Manager;

    QQmlApplicationEngine engine;

    engine.rootContext()->setContextProperty("esp32Backend", &esp32Manager);

    const QUrl url(QStringLiteral("qrc:/main.qml"));
    const QUrl url_Infotaiment(QStringLiteral("qrc:/common/QInfotaiment.qml"));
    QObject::connect(&engine, &QQmlApplicationEngine::objectCreated,
                     &app, [url](QObject *obj, const QUrl &objUrl) {
        if (!obj && url == objUrl)
            QCoreApplication::exit(-1);
    }, Qt::QueuedConnection);

    engine.load(url);
    engine.load(url_Infotaiment);

    return app.exec();
}
