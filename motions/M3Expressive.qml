import QtQuick

QtObject {
    property bool enabled: true

    // Spring physics
    property real spring: 5.0
    property real damping: 0.2
    property real mass: 1.0
    property real epsilon: 0.25

    // General animation timing
    property int tiny_duration: 80
    property int short_duration: 150
    property int medium_duration: 300
    property int long_duration: 500

    // Interaction feedback
    property real press_scale: 1.0
    property real hover_scale: 1.0

    // Transition behavior
    property bool springy: true
    property bool overshoot: true
    property bool animate_radius: true
    property bool animate_button_color: true
    property bool switch_press_animation: true
    property bool slider_animation: true
}
