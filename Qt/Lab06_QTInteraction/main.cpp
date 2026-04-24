#include <QGuiApplication>
#include <QCoreApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include <QVariant>
#include "Controller/DashboardController.h"

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    QQmlApplicationEngine engine;
    DashboardController controller;
    engine.rootContext()->setContextProperty("dashboardController", &controller);
    engine.setInitialProperties({
        {QStringLiteral("dashboardController"), QVariant::fromValue(&controller)}
    });

    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);

    engine.loadFromModule("Lab06_QTInteraction", "Main");

    return app.exec();
}
