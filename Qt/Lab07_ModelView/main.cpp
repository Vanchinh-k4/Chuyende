#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext> // Thư viện để kết nối C++ và QML
#include "bluetoothmodel.h"

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    QQmlApplicationEngine engine;

    BluetoothModel myModel;
    engine.rootContext()->setContextProperty("myModel", &myModel);

    const QUrl url(u"qrc:/qt/qml/Lab07_ModelView/Main.qml"_qs);
    QObject::connect(&engine, &QQmlApplicationEngine::objectCreationFailed,
                     &app, []() { QCoreApplication::exit(-1); },
                     Qt::QueuedConnection);
    engine.load(url);

    return app.exec();
}