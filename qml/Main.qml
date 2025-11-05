import QtQuick 2.15
import QtQuick.Window 2.15
import "views"
import "styles"

Window {
    id: root
    visible: true
    width: 1920
    height: 1080
    title: "EmuxOS"
    color: Colors.background

    property bool showSplash: true

    SplashScreen {
        id: splashScreen
        anchors.fill: parent
        visible: showSplash

        onFinished: {
            showSplash = false
        }
    }

    LibraryView {
        anchors.fill: parent
        visible: !showSplash
    }
}
