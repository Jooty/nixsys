import QtQuick
import QtQuick.Layouts
import org.kde.plasma.plasmoid
import org.kde.plasma.core as PlasmaCore
import org.kde.kirigami as Kirigami
import org.kde.taskmanager as TaskManager

PlasmoidItem {
    id: root

    readonly property int iconSize: 16
    readonly property int iconGap: 7
    readonly property int markerOffset: 4
    readonly property color markerColor: "#b8a46a"
    readonly property int fixedWidth: 280

    Plasmoid.backgroundHints: PlasmaCore.Types.NoBackground
    preferredRepresentation: fullRepresentation

    TaskManager.TasksModel {
        id: tasksModel
        filterByVirtualDesktop: false
        filterByScreen: false
        filterByActivity: false
        filterNotMinimized: false
        groupMode: TaskManager.TasksModel.GroupDisabled
    }

    fullRepresentation: Item {
        Layout.minimumWidth: root.fixedWidth
        Layout.preferredWidth: root.fixedWidth

        Row {
            anchors.verticalCenter: parent.verticalCenter
            anchors.left: parent.left
            spacing: root.iconGap

            Repeater {
                model: tasksModel
                delegate: Item {
                    width: root.iconSize
                    height: root.iconSize

                    Kirigami.Icon {
                        anchors.fill: parent
                        source: model.decoration
                    }
                    Rectangle {
                        visible: model.IsActive
                        width: root.iconSize
                        height: 1
                        y: root.iconSize + root.markerOffset - 1
                        color: root.markerColor
                    }
                    MouseArea {
                        anchors.fill: parent
                        onClicked: tasksModel.requestActivate(tasksModel.makeModelIndex(index))
                    }
                }
            }
        }
    }
}
