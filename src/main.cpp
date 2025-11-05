#include "Application.h"
#include <QGuiApplication>

int main(int argc, char *argv[])
{
    QCoreApplication::setAttribute(Qt::AA_EnableHighDpiScaling);
    QGuiApplication app(argc, argv);
    
    Application emuxos;

    if (!emuxos.loadInterface()) {
        qCritical() << "Failed to load interface";
        return -1;
    }
    
    int result = app.exec();
    
    return result;
}
