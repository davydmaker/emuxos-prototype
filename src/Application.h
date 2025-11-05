#pragma once

#include <QObject>
#include <QQmlApplicationEngine>
#include <QQmlContext>

class Application : public QObject {
    Q_OBJECT
    
public:
    explicit Application(QObject *parent = nullptr);
    ~Application();
    
    bool loadInterface();
    
    void shutdown();

private:
    QQmlApplicationEngine* m_engine;
};

