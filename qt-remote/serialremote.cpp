#include "serialremote.h"
#include <QDebug>

SerialRemote::SerialRemote(QObject* parent, QString const& port, QSerialPort::BaudRate const baudRate)
    : QObject(parent)
    , m_serial(port, parent)
{
    m_serial.setBaudRate(baudRate);
    if (m_serial.open(QIODevice::ReadWrite)) {
        qDebug() << "Open";
    } else {
        qDebug() << "Not open:" << m_serial.error();
    }

    connect(&m_serial, &QSerialPort::readyRead, this, &SerialRemote::read);
}

void SerialRemote::button(QString const& label, char const c) {
    qDebug() << "label:" << label;

    m_serial.write(&c, 1);
}

void SerialRemote::read() {
    auto const rx = m_serial.readAll();

    qDebug() << ">" << rx;
}
