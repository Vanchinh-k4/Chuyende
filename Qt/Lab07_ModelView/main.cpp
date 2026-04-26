
#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include "DeviceModel.h"

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    QQmlApplicationEngine engine;

    DeviceModel model;
    engine.rootContext()->setContextProperty("deviceModel", &model);

    engine.load(QUrl(QStringLiteral("qrc:/main.qml")));

    return app.exec();
}
