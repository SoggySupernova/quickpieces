import QtQuick

QtObject {
    property bool enabled: false

    property real spring: 3.0
    property real damping: 1.0
    property real mass: 1.0
    property real epsilon: 0.25

    property int tiny_duration: 0
    property int short_duration: 0
    property int medium_duration: 0
    property int long_duration: 0

    property real press_scale: 1.0
    property real hover_scale: 1.0

    property bool springy: false
    property bool overshoot: false
    property bool animate_radius: false
    property bool animate_button_color: false
    property bool switch_press_animation: false
    property bool slider_animation: false
}
