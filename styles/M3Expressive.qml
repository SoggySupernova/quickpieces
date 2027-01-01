import QtQuick

QtObject {
    // Typography
    property string font_family: "Google Sans Flex"
    property real font_size: 14
    property real font_size_small: 12
    property real font_size_title: 22
    property real font_size_display: 32
    // google sans flex stuff
    property var display_axes: ({
        "wght": 950,
        "wdth": 150,
        "ROND": 100,
        "slnt": -10
    })
    property var label_axes: ({
        "wght": 810,
        "slnt": -5,
        "wdth": 50,
        "ROND": 100
    })
    property var title_axes: ({
        "wght": 850,
        "wdth": 120,
        "ROND": 63
    })
    property var body_axes: ({
        "wght": 400,
        "wdth": 100,
        "ROND": 100
    })
    property var small_axes: ({
        "wght": 410,
        "wdth": 110,
        "ROND": 100
    })

    property real font_weight_normal: Font.Normal
    property real font_weight_medium: Font.Medium
    property real font_weight_bold: Font.Bold

    // Shapes
    property real corner_xs: 4
    property real corner_sm: 8
    property real corner_md: 12
    property real corner_lg: 20
    property real corner_xl: 28
    property real corner_full: 999
    property real press_corner_ratio: 0.7

    // Borders
    property real border_width: 1
    property real focus_border_width: 2

    // Dimensions
    property real control_height: 48
    property real field_height: 56
    property real icon_size: 20

    // Slider
    property real slider_track_height: 16
    property real slider_active_track_height: 16
    property real slider_thumb_radius: 10
    property real slider_thumb_width: 8
    property real slider_thumb_height: 48
    property real slider_tick_size: 4
    property real slider_halo_grow: 0 // turn off the halo
    property real slider_halo_radius: 16
    property real slider_padding: 9
    property real slider_radius: 8
    property real slider_partition_gap: 9 // the m3 sliders
    property real slider_partition_radius: 4

    // Switch
    property real switch_width: 52
    property real switch_height: 32
    property real switch_thumb_size: 24

    // Spacing
    property real spacing_xs: 4
    property real spacing_sm: 8
    property real spacing_md: 12
    property real spacing_lg: 16
    property real spacing_xl: 24

    // Elevation
    property real elevation_0: 0
    property real elevation_1: 1
    property real elevation_2: 3
    property real elevation_3: 6

    // Component preferences

    property bool outlined_text_fields: false
    property bool uppercase_labels: false
    property bool toggled_button_shape_inversion: true
}
