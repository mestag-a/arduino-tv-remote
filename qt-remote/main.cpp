#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include "serialremote.h"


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

    SerialRemote serial(&app, "/dev/ttyACM0", QSerialPort::Baud9600);
    engine.rootContext()->setContextProperty("serial", &serial);
    engine.loadFromModule("qtremote", "Main");

    return app.exec();
}
