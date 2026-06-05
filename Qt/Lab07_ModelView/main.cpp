#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include "devicemodel.h"

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    QQmlApplicationEngine engine;
    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);
    DeviceModel deviceModel;
    engine.rootContext()->setContextProperty("deviceModel", &deviceModel);
    engine.loadFromModule("Lab07_ModelView", "Main");
    return QCoreApplication::exec();
}
