#include "Application.h"
#include <QUrl>
#include <QQmlContext>

Application::Application(QObject *parent)
    : QObject(parent)
    , m_engine(nullptr)
{}

Application::~Application() {
    shutdown();
}

bool Application::loadInterface() {
    m_engine = new QQmlApplicationEngine(this);
    
    connect(m_engine, &QQmlApplicationEngine::objectCreated,
            this, [this](QObject *obj, const QUrl &objUrl) {
        if (!obj) {
            qCritical() << "Failed to load QML:" << objUrl;
        }
    });
    
    const QUrl url(QStringLiteral("qrc:/qml/Main.qml"));
    m_engine->load(url);
    
    return true;
}


void Application::shutdown() {
    if (!m_engine) return;

    m_engine->deleteLater();
    m_engine = nullptr;
}
