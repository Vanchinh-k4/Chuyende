#include <QApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include "dashboardcontroller.h"

int main(int argc, char *argv[])
{
    // --- 1. HIGH DPI SETUP ---
#if QT_VERSION < QT_VERSION_CHECK(6, 0, 0)
    QCoreApplication::setAttribute(Qt::AA_EnableHighDpiScaling);
#endif
    QApplication app(argc, argv);

    // --- 2. CONTROLLER INITIALIZATION ---
    DashboardController *controller = new DashboardController();

    // --- 3. QQML APPLICATION ENGINE ---
    QQmlApplicationEngine engine;
    
    // --- 4. EXPOSE C++ CONTROLLER TO QML ---
    engine.rootContext()->setContextProperty("dashboardController", controller);
    
    // --- 5. LOAD QML INTERFACE ---
    engine.load(QUrl(QStringLiteral("qrc:/main.qml")));
    if (engine.rootObjects().isEmpty())
        return -1;

    return app.exec();
}
