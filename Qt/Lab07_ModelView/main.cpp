#include <QCoreApplication>
#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>

#include "Model/DeviceListModel.h"

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    DeviceListModel deviceModel;
    QQmlApplicationEngine engine;

    engine.rootContext()->setContextProperty("deviceModel", &deviceModel);

    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);

    engine.loadFromModule("Lab07_ModelView", "Main");

    return app.exec();
}
