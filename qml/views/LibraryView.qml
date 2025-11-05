import QtQuick 2.15
import QtGraphicalEffects 1.15
import "../styles"

Rectangle {
    id: root
    anchors.fill: parent
    color: Colors.background

    Image {
        anchors.fill: parent
        source: "qrc:/resources/images/background.png"
        fillMode: Image.PreserveAspectCrop
    }

    Rectangle {
        anchors.fill: parent
        gradient: Gradient {
            GradientStop {
                position: 0.0
                color: '#14000000'
            }
            GradientStop {
                position: 0.3
                color: '#8a000000'
            }
            GradientStop {
                position: 0.6
                color: '#ac000000'
            }
            GradientStop {
                position: 1.0
                color: '#f3000000'
            }
        }
    }

    ListModel {
        id: gamesModel

        ListElement {
            name: "Quake"
            version: "v1.0"
            description: "Classic first-person shooter"
            author: "id Software"
            playTime: "5 Hours"
        }
        ListElement {
            name: "Maniac Mansion"
            version: "v1.0"
            description: "Point-and-click adventure"
            author: "LucasArts"
            playTime: "12 Hours"
        }
        ListElement {
            name: "Cave Story"
            version: "v1.03"
            description: "A free, unofficial port for retro systems"
            author: "Pixel"
            playTime: "18 Hours"
        }
        ListElement {
            name: "Day of the Tentacle"
            version: "v2.0"
            description: "Time-traveling adventure game"
            author: "LucasArts"
            playTime: "8 Hours"
        }
        ListElement {
            name: "DOOM"
            version: "v1.0"
            description: "Classic demon-slaying action"
            author: "id Software"
            playTime: "25 Hours"
        }
        ListElement {
            name: "Duke Nukem"
            version: "v1.5"
            description: "Action-packed shooter"
            author: "3D Realms"
            playTime: "15 Hours"
        }
    }

    Item {
        anchors.top: parent.top
        anchors.bottom: bottomBar.top
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.topMargin: 0

        Column {
            anchors.left: parent.left
            anchors.leftMargin: root.width * 0.05
            anchors.bottom: gamesList.top
            anchors.bottomMargin: root.height * 0.03
            spacing: root.height * 0.012
            width: root.width * 0.45

            Row {
                spacing: root.width * 0.015

                Text {
                    text: gamesModel.get(gamesList.currentIndex).name
                    font.pixelSize: root.height * 0.08
                    font.weight: Font.Bold
                    color: Colors.textPrimary
                    anchors.verticalCenter: parent.verticalCenter
                }

                Text {
                    text: gamesModel.get(gamesList.currentIndex).version
                    font.pixelSize: root.height * 0.025
                    color: Colors.textTertiary
                    anchors.bottom: parent.bottom
                    anchors.bottomMargin: root.height * 0.01
                }
            }

            Item {
                height: root.height * 0.01
            }

            Text {
                text: gamesModel.get(gamesList.currentIndex).description
                font.pixelSize: root.height * 0.022
                color: Colors.textSecondary
                wrapMode: Text.WordWrap
                width: parent.width
                lineHeight: 1.3
                maximumLineCount: 4
                elide: Text.ElideRight
            }

            Item {
                height: root.height * 0.02
            }

            Column {
                spacing: root.height * 0.006

                Text {
                    text: "by <b>" + gamesModel.get(gamesList.currentIndex).author + "</b>"
                    font.pixelSize: root.height * 0.019
                    color: Colors.textTertiary
                    textFormat: Text.RichText
                }

                Text {
                    text: "Played for <b>" + gamesModel.get(gamesList.currentIndex).playTime + "</b>"
                    font.pixelSize: root.height * 0.019
                    color: Colors.textTertiary
                    textFormat: Text.RichText
                }
            }
        }

        PathView {
            id: gamesList
            anchors.bottom: parent.bottom
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.leftMargin: root.width * 0.03
            anchors.bottomMargin: root.height * 0.15
            height: root.height * 0.35

            model: gamesModel
            currentIndex: 2

            Keys.onLeftPressed: decrementCurrentIndex()
            Keys.onRightPressed: incrementCurrentIndex()
            focus: true

            property real cardSize: {
                return Math.min(height * 0.75, root.width * 0.15)
            }

            path: Path {
                startX: 0
                startY: gamesList.height / 2
                PathLine {
                    x: root.width
                    y: gamesList.height / 2
                }
            }

            pathItemCount: Math.min(6, gamesModel.count + 2)
            preferredHighlightBegin: 0.28
            preferredHighlightEnd: 0.28

            delegate: Item {
                width: gamesList.cardSize * 1.15
                height: gamesList.cardSize * 1.15

                property bool isSelected: PathView.isCurrentItem

                scale: isSelected ? 1.15 : 0.8
                z: isSelected ? 100 : 1
                opacity: isSelected ? 1.0 : 0.7

                Behavior on scale {
                    NumberAnimation {
                        duration: 250
                        easing.type: Easing.OutCubic
                    }
                }

                Behavior on opacity {
                    NumberAnimation {
                        duration: 250
                    }
                }

                Item {
                    anchors.centerIn: parent
                    width: gamesList.cardSize
                    height: gamesList.cardSize

                    Item {
                        id: imageContainer
                        anchors.fill: parent

                        Image {
                            id: gameImage
                            anchors.fill: parent
                            source: "qrc:/resources/images/logo.png"
                            fillMode: Image.PreserveAspectCrop
                            smooth: true
                            visible: false
                        }

                        Rectangle {
                            id: maskShape
                            anchors.fill: parent
                            radius: root.height * 0.015
                            visible: false
                        }

                        OpacityMask {
                            anchors.fill: parent
                            source: gameImage
                            maskSource: maskShape
                        }
                    }

                    Rectangle {
                        anchors.fill: parent
                        radius: root.height * 0.015
                        color: "transparent"
                        border.color: isSelected ? Colors.borderPrimary : Colors.borderSecondary
                        border.width: isSelected ? 3 : 1

                        Behavior on border.width {
                            NumberAnimation {
                                duration: 200
                            }
                        }

                        Behavior on border.color {
                            ColorAnimation {
                                duration: 200
                            }
                        }
                    }
                }
            }
        }
    }

    Rectangle {
        anchors.top: parent.top
        anchors.right: parent.right
        anchors.margins: 10
        width: 80
        height: 30
        color: "#80000000"
        radius: 5
        border.color: Colors.borderPrimary
        border.width: 1
        z: 1000

        Text {
            id: fpsText
            anchors.centerIn: parent
            color: Colors.success
            font.pixelSize: 14
            font.bold: true
            text: "FPS: 0"

            property int frameCount: 0
            property real lastTime: 0

            Timer {
                interval: 100
                running: true
                repeat: true
                onTriggered: {
                    var currentTime = new Date().getTime()
                    if (fpsText.lastTime > 0) {
                        var delta = (currentTime - fpsText.lastTime) / 1000.0
                        var fps = Math.round(fpsText.frameCount / delta)
                        fpsText.text = "FPS: " + fps
                    }
                    fpsText.lastTime = currentTime
                    fpsText.frameCount = 0
                }
            }

            Timer {
                interval: 16
                running: true
                repeat: true
                onTriggered: {
                    fpsText.frameCount++
                }
            }
        }
    }

    Item {
        id: bottomBar
        anchors.bottom: parent.bottom
        width: parent.width
        height: root.height * 0.10

        Row {
            anchors.left: parent.left
            anchors.leftMargin: root.width * 0.05
            anchors.verticalCenter: parent.verticalCenter
            spacing: root.width * 0.04

            Row {
                spacing: root.width * 0.01
                anchors.verticalCenter: parent.verticalCenter

                Rectangle {
                    width: root.height * 0.038
                    height: root.height * 0.038
                    radius: width / 2
                    color: "transparent"
                    border.color: Colors.borderPrimary
                    border.width: 2
                    anchors.verticalCenter: parent.verticalCenter

                    Text {
                        anchors.centerIn: parent
                        text: "A"
                        font.pixelSize: root.height * 0.022
                        font.bold: true
                        color: Colors.textPrimary
                    }
                }

                Text {
                    text: "START"
                    font.pixelSize: root.height * 0.024
                    font.weight: Font.Medium
                    color: Colors.textPrimary
                    anchors.verticalCenter: parent.verticalCenter
                }
            }

            Row {
                spacing: root.width * 0.01
                anchors.verticalCenter: parent.verticalCenter

                Text {
                    text: "+"
                    font.pixelSize: root.height * 0.032
                    font.bold: true
                    color: Colors.textPrimary
                    anchors.verticalCenter: parent.verticalCenter
                }

                Text {
                    text: "OPTIONS"
                    font.pixelSize: root.height * 0.024
                    font.weight: Font.Medium
                    color: Colors.textPrimary
                    anchors.verticalCenter: parent.verticalCenter
                }
            }

            Row {
                spacing: root.width * 0.01
                anchors.verticalCenter: parent.verticalCenter

                Rectangle {
                    width: root.height * 0.038
                    height: root.height * 0.038
                    radius: width / 2
                    color: "transparent"
                    border.color: Colors.borderPrimary
                    border.width: 2
                    anchors.verticalCenter: parent.verticalCenter

                    Text {
                        anchors.centerIn: parent
                        text: "B"
                        font.pixelSize: root.height * 0.022
                        font.bold: true
                        color: Colors.textPrimary
                    }
                }

                Text {
                    text: "BACK"
                    font.pixelSize: root.height * 0.024
                    font.weight: Font.Medium
                    color: Colors.textPrimary
                    anchors.verticalCenter: parent.verticalCenter
                }
            }
        }
    }
}
