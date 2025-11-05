import QtQuick 2.15
import "../styles"

Rectangle {
    id: root
    color: Colors.background

    signal finished

    Column {
        anchors.centerIn: parent
        spacing: 30

        Text {
            text: "EmuxOS"
            font.pixelSize: 72
            font.weight: Font.Bold
            color: Colors.primaryDark
            anchors.horizontalCenter: parent.horizontalCenter
        }

        Text {
            text: "Retro Gaming Platform"
            font.pixelSize: 20
            color: Colors.textPrimary
            opacity: 0.7
            anchors.horizontalCenter: parent.horizontalCenter
        }

        Row {
            anchors.horizontalCenter: parent.horizontalCenter
            spacing: 10

            Repeater {
                model: 3
                Rectangle {
                    width: 12
                    height: 12
                    radius: 6
                    color: Colors.primaryDark
                    opacity: 0.3

                    SequentialAnimation on opacity {
                        running: true
                        loops: Animation.Infinite
                        PauseAnimation {
                            duration: index * 200
                        }
                        NumberAnimation {
                            from: 0.3
                            to: 1.0
                            duration: 600
                        }
                        NumberAnimation {
                            from: 1.0
                            to: 0.3
                            duration: 600
                        }
                    }
                }
            }
        }
    }

    Timer {
        interval: 2000
        running: true
        onTriggered: root.finished()
    }
}
