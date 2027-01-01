import Ui 1.0
import QtQuick

Rectangle {
    id: root

    property string text: "Button"
    property string variant: "filled"
    property bool enabled: true
    property bool toggleable: false
    property bool rounded: false
    property bool lookRounded: ((toggleable && toggled) ? !rounded : rounded)
    property bool toggled: false

    signal clicked()

    implicitWidth: label.implicitWidth + 32
    implicitHeight: Theme.style.control_height



    radius: mouseArea.pressed ? (Theme.style.corner_md * Theme.style.press_corner_ratio) : (lookRounded
    ? Math.min(height / 2, Theme.style.corner_full)
    : Theme.style.corner_md)

    color: variant === "filled"
    ? ((toggleable && !toggled) ? Theme.palette.surface_container_high : Theme.palette.primary)
    : variant === "tonal"
    ? ((toggleable && toggled) ? Theme.palette.on_secondary_container : Theme.palette.secondary_container)
    : variant === "outlined" ? ((toggleable && toggled) ? Theme.palette.on_surface :
    Qt.rgba(
        Theme.palette.on_surface.r,
        Theme.palette.on_surface.g,
        Theme.palette.on_surface.b,
        0
    )) :
    ((mouseArea.containsMouse || (toggleable && toggled)) ? Theme.palette.surface_container_high : Qt.rgba(
        Theme.palette.surface_container_high.r,
        Theme.palette.surface_container_high.g,
        Theme.palette.surface_container_high.b,
        0
    )) // "text" variant. Technically there is no such thing as a toggleable text button, but it works here so why not.
    // doing this qt.rgba trickery to prevent a black flash when using "transparent"

    border.width: (variant === "outlined" && (toggleable && !toggled || !toggleable))
    ? Theme.style.border_width : 0

    border.color: Theme.palette.outline

    Text {
        id: label
        anchors.centerIn: parent

        text: root.text

        color: root.variant === "filled"
        ? ((toggleable && !toggled) ? Theme.palette.on_surface : Theme.palette.on_primary)
        : root.variant === "tonal"
        ? ((toggleable && toggled) ? Theme.palette.secondary_container : Theme.palette.on_secondary_container)
        : root.variant === "outlined" ? ((toggleable && toggled) ? Theme.palette.surface_container : Theme.palette.on_surface) :
        Theme.palette.primary // "text" variant

        font.family: Theme.style.font_family
        font.pixelSize: Theme.style.font_size
        font.weight: Theme.style.font_weight_medium
        font.variableAxes: Theme.style.body_axes
    }

    MouseArea {
        id: mouseArea

        anchors.fill: parent
        hoverEnabled: true
        enabled: root.enabled
        cursorShape: Qt.PointingHandCursor

        onClicked: {

            root.clicked();

            if (root.toggleable) {
                root.toggled = !root.toggled
            }

        }

    }

    scale: mouseArea.pressed
    ? Theme.motion.press_scale
    : mouseArea.containsMouse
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

    Behavior on radius {
        enabled: Theme.motion.enabled && Theme.motion.animate_radius

        NumberAnimation {
            duration: Theme.motion.tiny_duration
            easing.type: Easing.OutCubic // The word "Sundance" popped into my head while writing this
        }
    }

    Behavior on color {
        enabled: Theme.motion.enabled && Theme.motion.animate_button_color
        ColorAnimation {
            duration: Theme.motion.short_duration
            easing.type: Easing.OutCubic
        }
    }

    Behavior on border.width {
        NumberAnimation {
            duration: Theme.motion.short_duration
            easing.type: Easing.OutCubic
        }
    }
}
