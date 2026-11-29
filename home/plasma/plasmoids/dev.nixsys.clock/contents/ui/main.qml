import QtQuick
import QtQuick.Layouts
import org.kde.plasma.plasmoid
import org.kde.plasma.core as PlasmaCore

PlasmoidItem {
    id: root

    readonly property color textColor: "#dad4bb"
    readonly property color separatorColor: "#8c877a"
    readonly property string fontFamily: "Comfortaa"
    readonly property int fontPixelSize: 12
    property date now: new Date()

    Plasmoid.backgroundHints: PlasmaCore.Types.NoBackground
    preferredRepresentation: fullRepresentation

    Timer {
        interval: 1000
        running: true
        repeat: true
        onTriggered: root.now = new Date()
    }

    fullRepresentation: Item {
        Layout.minimumWidth: row.implicitWidth + 8
        Layout.preferredWidth: Layout.minimumWidth

        Row {
            id: row
            anchors.centerIn: parent
            spacing: 5
            Text {
                text: Qt.formatDateTime(root.now, "HH:mm")
                color: root.textColor
                font.family: root.fontFamily
                font.pixelSize: root.fontPixelSize
            }
            Text {
                text: "//"
                color: root.separatorColor
                font.family: root.fontFamily
                font.pixelSize: root.fontPixelSize
            }
            Text {
                text: Qt.formatDateTime(root.now, "MM.dd")
                color: root.textColor
                font.family: root.fontFamily
                font.pixelSize: root.fontPixelSize
            }
        }
    }
}
