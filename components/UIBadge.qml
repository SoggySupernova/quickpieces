import Ui 1.0
import QtQuick

Rectangle {
    id: root

    property string text: "New"
    property string tone: "primary"

    property bool outlined: false
    property bool small: false

    function backgroundColor() {
        switch (tone) {
            case "secondary":
                return Theme.palette.secondary_container
            case "tertiary":
                return Theme.palette.tertiary_container
            case "error":
                return Theme.palette.error_container
            case "neutral":
                return Theme.palette.surface_container_highest
            default:
                return Theme.palette.primary_container
        }
    }

    function foregroundColor() {
        switch (tone) {
            case "secondary":
                return Theme.palette.on_secondary_container
            case "tertiary":
                return Theme.palette.on_tertiary_container
            case "error":
                return Theme.palette.on_error_container
            case "neutral":
                return Theme.palette.on_surface_variant
            default:
                return Theme.palette.on_primary_container
        }
    }

    implicitWidth: label.implicitWidth + (small ? 12 : 18)
    implicitHeight: small ? 20 : 26

    radius: Theme.style.pill_buttons
    ? height / 2
    : Theme.style.corner_xs

    color: outlined ? "transparent" : backgroundColor()

    border.width: outlined
    ? Theme.style.border_width : 0

    border.color: tone === "error"
    ? Theme.palette.error
    : Theme.palette.outline

    Text {
        id: label

        anchors.centerIn: parent

        text: root.text

        color: root.foregroundColor()

        font.family: Theme.style.font_family
        font.pixelSize: root.small
        ? Theme.style.font_size_small
        : Theme.style.font_size

        font.weight: Theme.style.font_weight_medium
        font.variableAxes: Theme.style.body_axes
    }
}
