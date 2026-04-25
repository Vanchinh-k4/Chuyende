#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include "event.h"

int main(int argc, char *argv[])
{
    qputenv("QT_IM_MODULE", QByteArray("qtvirtualkeyboard"));

    QGuiApplication app(argc, argv);

    QQmlApplicationEngine engine;

    
    Backend backend;

   
    engine.rootContext()->setContextProperty("event", &backend);

    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);

   
    engine.loadFromModule("Lab06_QTInteraction", "Main");

    return app.exec();
}
