import Ui 1.0
import QtQuick

Item {
    id: root

    property string icon: "•"
    property string variant: "standard"
    property bool enabled: true
    property bool checked: false
    property string tooltip: ""

    signal clicked()

    implicitWidth: Theme.style.control_height
    implicitHeight: Theme.style.control_height

    Rectangle {
        id: background

        anchors.fill: parent

        radius: Theme.style.pill_buttons
        ? width / 2
        : Theme.style.corner_md

        color: {
            if (root.variant === "filled")
                return Theme.palette.primary

                if (root.variant === "tonal")
                    return Theme.palette.secondary_container

                    if (root.variant === "outlined")
                        return mouse.containsMouse
                        ? Theme.palette.surface_container_high
                        : "transparent"

                        return mouse.containsMouse || root.checked
                        ? Theme.palette.surface_container_high
                        : "transparent"
        }

        border.width: root.variant === "outlined"
        ? Theme.style.border_width : 0

        border.color: Theme.palette.outline

        Behavior on color {
            enabled: Theme.motion.enabled
            ColorAnimation {
                duration: Theme.motion.short_duration
            }
        }
    }

    Text {
        anchors.centerIn: parent

        text: root.icon

        color: {
            if (root.variant === "filled")
                return Theme.palette.on_primary

                if (root.variant === "tonal")
                    return Theme.palette.on_secondary_container

                    return Theme.palette.on_surface
        }

        font.family: Theme.style.font_family
        font.pixelSize: Theme.style.icon_size
        font.weight: Theme.style.font_weight_medium
    }

    MouseArea {
        id: mouse

        anchors.fill: parent

        enabled: root.enabled
        hoverEnabled: true

        cursorShape: enabled
        ? Qt.PointingHandCursor : Qt.ArrowCursor

        onClicked: {
            root.clicked()
        }
    }

    scale: mouse.pressed
    ? Theme.motion.press_scale
    : mouse.containsMouse
    ? Theme.motion.hover_scale
    : 1

    Behavior on scale {
        enabled: Theme.motion.enabled

        SpringAnimation {
            spring: Theme.motion.spring
            damping: Theme.motion.damping
            mass: Theme.motion.mass
            epsilon: Theme.motion.epsilon
        }
    }

    opacity: enabled ? 1 : 0.38
}
