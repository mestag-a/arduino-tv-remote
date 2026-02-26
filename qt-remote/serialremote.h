#ifndef SERIALREMOTE_H
#define SERIALREMOTE_H

#include <QObject>
#include <QSerialPort>

class SerialRemote : public QObject
{
    Q_OBJECT

public:
    explicit SerialRemote(QObject* parent, QString const& port, QSerialPort::BaudRate const baudRate);

public slots:
    void button(QString const& label, char const func);
    void read();

private:
    QSerialPort m_serial;
};

#endif // SERIALREMOTE_H
