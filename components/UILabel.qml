import Ui 1.0
import QtQuick

Text {
    id: root

    property string role: "on_surface"
    property string typography: "label"

    property bool secondaryText: false

    color: secondaryText
    ? Theme.palette.on_surface_variant
    : (Theme.palette[root.role] || Theme.palette.on_surface)

    font.family: Theme.style.font_family

    font.pixelSize: {
        switch (typography) {
            case "small":
                return Theme.style.font_size_small
            case "title":
                return Theme.style.font_size_title
            case "display":
                return Theme.style.font_size_display
            default:
                return Theme.style.font_size
        }
    }

    font.weight: typography === "title" ||
    typography === "display"
    ? Theme.style.font_weight_medium
    : Theme.style.font_weight_normal

    font.variableAxes: {
        switch (typography) {
            case "small":
                return Theme.style.small_axes
            case "title":
                return Theme.style.title_axes
            case "display":
                return Theme.style.display_axes
            case "body":
                return Theme.style.body_axes
            default:
                return Theme.style.label_axes
        }
    }

    verticalAlignment: Text.AlignVCenter

    renderType: Text.NativeRendering
}
