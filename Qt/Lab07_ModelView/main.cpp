#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include "bluetoothmodel.h"

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    BluetoothModel bluetoothModel;

    QQmlApplicationEngine engine;

    engine.rootContext()->setContextProperty("bluetoothModel", &bluetoothModel);

    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);

    engine.loadFromModule("Lab07_ModelView", "Main");

    return QCoreApplication::exec();
}