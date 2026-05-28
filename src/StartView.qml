import QtQuick 2.11
import QtQuick.Controls 1.4
import QtQuick.Layouts 1.3
import QtQuick.Controls.Styles 1.4

Item {
    id: startView
    anchors.fill: parent

    Image {
        id: background
        anchors.fill: startView
        width: view.width
        height: view.height
        source: "qrc:/images/eetu-special.png"
    }

    Connections{
        target: controller
        onGameStateChanged: {
            playButton.borderColor = controller.gameStateToColor()
        }
    }

    ColumnLayout{
        id: menu
        enabled: !settings.isOpen

        anchors.fill: parent
        anchors.margins: parent.height/5
        spacing: parent.height*0.01

        DefaultButton{
            id: playButton
            Layout.alignment: Qt.AlignHCenter
            Layout.fillWidth: false
            Layout.fillHeight: false
            Layout.preferredWidth: 220
            Layout.preferredHeight: 60
            text: "PELAA"
            borderColor: controller.gameStateToColor()
            onAction: controller.startGame()
        }
    }
    SettingsMenu{
        id: settings
    }

}
