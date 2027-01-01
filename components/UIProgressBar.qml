import Ui 1.0
import QtQuick

Item {
    id: root

    property real value: 0.5
    property bool indeterminate: false

    property real trackHeight: 6

    implicitWidth: 240
    implicitHeight: 12

    Rectangle {
        anchors.verticalCenter: parent.verticalCenter

        width: parent.width
        height: root.trackHeight

        radius: Theme.style.pill_buttons
        ? height / 2 : Theme.style.corner_xs

        color: Theme.palette.surface_container_highest
    }

    Item {
        id: clipArea

        anchors.verticalCenter: parent.verticalCenter

        width: parent.width
        height: root.trackHeight

        clip: true

        Rectangle {
            id: indicator

            width: root.indeterminate
            ? clipArea.width * 0.35
            : clipArea.width *
            Math.max(0, Math.min(1, root.value))

            height: parent.height

            radius: Theme.style.pill_buttons
            ? height / 2 : Theme.style.corner_xs

            color: Theme.palette.primary

            x: root.indeterminate
            ? -width
            : 0

            SequentialAnimation on x {
                running: root.indeterminate &&
                Theme.motion.enabled

                loops: Animation.Infinite

                NumberAnimation {
                    from: -indicator.width
                    to: clipArea.width

                    duration: Theme.motion.long_duration
                }
            }
        }
    }

    Behavior on opacity {
        enabled: Theme.motion.enabled

        NumberAnimation {
            duration: Theme.motion.short_duration
        }
    }
}
