import QtQuick

QtObject {
    property string font_family: "DM Mono"

    property real font_size: 13
    property real font_size_small: 11
    property real font_size_title: 16
    property real font_size_display: 24

    property var display_axes: ({})
    property var label_axes: ({})
    property var title_axes: ({})
    property var body_axes: ({})
    property var small_axes: ({})

    property real font_weight_normal: Font.Normal
    property real font_weight_medium: Font.DemiBold
    property real font_weight_bold: Font.Bold

    // Square geometry
    property real corner_xs: 0
    property real corner_sm: 0
    property real corner_md: 0
    property real corner_lg: 0
    property real corner_xl: 0
    property real corner_full: 0
    property real press_corner_ratio: 0

    property real border_width: 1
    property real focus_border_width: 2

    property real control_height: 36
    property real field_height: 38
    property real icon_size: 18

    property real slider_track_height: 4
    property real slider_active_track_height: 4
    property real slider_thumb_radius: 0
    property real slider_thumb_width: 14
    property real slider_thumb_height: 14
    property real slider_tick_size: 2
    property real slider_halo_grow: 8
    property real slider_halo_radius: 0
    property real slider_padding: 4
    property real slider_radius: 0
    property real slider_partition_gap: 0
    property real slider_partition_radius: 0

    property real switch_width: 44
    property real switch_height: 24
    property real switch_thumb_size: 12

    property real spacing_xs: 4
    property real spacing_sm: 6
    property real spacing_md: 10
    property real spacing_lg: 14
    property real spacing_xl: 20

    property real elevation_0: 0
    property real elevation_1: 0
    property real elevation_2: 0
    property real elevation_3: 0


    property bool outlined_text_fields: true
    property bool uppercase_labels: false
    property bool toggled_button_shape_inversion: false
}
