#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QDirIterator>   // ← thêm dòng này
#include <QDebug>
int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    // ← THÊM ĐOẠN NÀY để in ra toàn bộ resources thật
    QDirIterator it(":", QDirIterator::Subdirectories);
    while (it.hasNext()) {
        qDebug() << it.next();   // in ra từng đường dẫn thật
    }

    QQmlApplicationEngine engine;
    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);
    engine.loadFromModule("Lab05_QTBasic", "Main");

    return QCoreApplication::exec();
}
