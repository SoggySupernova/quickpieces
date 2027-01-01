import Ui 1.0
import QtQuick

Item {
    id: root

    property real from: 0
    property real to: 100
    property real value: 50
    property real stepSize: 0

    property bool enabled: true

    property bool showTickMarks: false

    property bool showEndMarks: false

    property bool vertical: false

    property string variant: "standard" // standard, centered, range

    signal moved(real value)

    implicitWidth: 240
    implicitHeight: 40

    focus: true

    readonly property real range: to - from

    readonly property bool usePartitionedSliders: (Theme.style.slider_partition_gap > 0) // switch to the m3 slider mode

    readonly property real pgap: Theme.style.slider_partition_gap


    readonly property real normalizedValue:
    range === 0 ? 0 :
    Math.max(0, Math.min(1, (value - from) / range))

    readonly property real thumbWidth:
    Theme.style.slider_thumb_width

    readonly property real thumbHeight:
    Theme.style.slider_thumb_height

    readonly property real padding:
    Theme.style.slider_padding

    readonly property real trackWidth:
    Math.max(0, width - thumbWidth)

    readonly property bool discrete: (stepSize !== 0 && showTickMarks)

    readonly property real thumbX:
    (normalizedValue === 0 || normalizedValue === 1 || discrete === false) ? (thumbWidth / 2 + trackWidth * normalizedValue) : (
        thumbWidth / 2 + ((trackWidth - padding * 2) * (normalizedValue) + padding)) // Extremely hacky: The tick marks have been shrunk inwards by the padding, so we need to match those positions, EXCEPT for the left and right boundaries to line up with the left and right edge of the slider. I don't know how Google solves this.



    function setValue(newValue) {
        let next = Math.max(from, Math.min(to, newValue))

        if (stepSize > 0) {
            next = from +
            Math.round((next - from) / stepSize) * stepSize
        }

        next = Math.max(from, Math.min(to, next))

        if (next !== value) {
            value = next
            moved(value)
        }
    }

    function updateFromPosition(px) {
        if (trackWidth <= 0)
            return

            let ratio = Math.max(
                0,
                Math.min(1, (px - thumbWidth / 2) / trackWidth)
            )

            setValue(from + ratio * range)
    }

    function betterUpdateFromPosition(px) {
        if (!discrete) {
            updateFromPosition(px)
            return
        }
        if (trackWidth <= 0)
            return

            let ratio = Math.max(
                0,
                Math.min(1, (px - thumbWidth / 2) / trackWidth)
            )

            if (px < padding / 2 || px > trackWidth - padding / 2) {
                updateFromPosition(px < padding / 2 ? 0 : trackWidth + thumbWidth / 2) // stick to the edges
            } else {
                let ratio = Math.max(
                    0,
                    Math.min(1, (((trackWidth + padding * 2) * ((px) / trackWidth) - padding)) / trackWidth)
                )

                setValue(from + ratio * range)
 // Widen it
            }

            // Do we need to somehow fix these values for the value calculation? I was afraid this would rarely cause moments where the value lands in between the steps.
            // I think this whole thing needs to be rewritten from scratch. I'm keeping it for now as it's only noticeable in extreme cases.

    }

    // Inactive track
    Rectangle {
        id: inactiveTrack

        x: root.thumbWidth / 2 + root.usePartitionedSliders * (activeTrack.width + 2*pgap)
        width: root.trackWidth - (activeTrack.width + 2*pgap) * root.usePartitionedSliders

        height: Theme.style.slider_track_height
        y: (root.height - height) / 2



        color: Theme.palette.surface_container_highest

        topRightRadius: Theme.style.slider_radius
        bottomRightRadius: Theme.style.slider_radius
        topLeftRadius: usePartitionedSliders ? (activeTrack.width < 1 ? Theme.style.slider_radius : Theme.style.slider_partition_radius) : Theme.style.slider_radius
        bottomLeftRadius: usePartitionedSliders ? (activeTrack.width < 1 ? Theme.style.slider_radius : Theme.style.slider_partition_radius) : Theme.style.slider_radius
    }

    // Active track
    Rectangle {
        id: activeTrack

        x: root.thumbWidth / 2  // detatch from inactive track x

        width: ((root.normalizedValue === 0 || root.normalizedValue === 1 || discrete === false) ? root.trackWidth * root.normalizedValue : padding + (root.trackWidth - padding * 2) * root.normalizedValue) - pgap // same thing here

        height: Theme.style.slider_active_track_height
        y: (root.height - height) / 2



        color: Theme.palette.primary

        topLeftRadius: Theme.style.slider_radius
        bottomLeftRadius: Theme.style.slider_radius
        topRightRadius: usePartitionedSliders ? (inactiveTrack.width < 1 ? Theme.style.slider_radius : Theme.style.slider_partition_radius) : Theme.style.slider_radius
        bottomRightRadius: usePartitionedSliders ? (inactiveTrack.width < 1 ? Theme.style.slider_radius : Theme.style.slider_partition_radius) : Theme.style.slider_radius

        Behavior on width {
            enabled: Theme.motion.enabled && Theme.motion.slider_animation && root.stepSize > 0
            NumberAnimation {
                duration: Theme.motion.short_duration
                easing.type: Easing.OutCirc
            }
        }
    }

    // Tick marks
    Repeater {
        model: root.showTickMarks && root.stepSize > 0
        ? Math.floor(root.range / root.stepSize) + 1
        : 0

        delegate: Rectangle {
            required property int index

            width: Theme.style.slider_tick_size
            height: width * (Math.abs(x - thumb.x) > (root.thumbWidth / 2 + root.pgap)) // hide dots that are close to the thumb, no idea what the distance should be

            radius: Theme.style.slider_radius // reuse the slider radius, I hope nobody will care

            x: padding + root.thumbWidth / 2 +
            (root.trackWidth - padding * 2) *
            (root.range === 0 ? 0 :
            (index * root.stepSize / root.range)) -
            width / 2

            y: (root.height - height) / 2

            color: x < // changed from <=
            thumb.x
            ? Theme.palette.on_primary
            : Theme.palette.on_surface_variant

            z: 2
        }
    }

    // Left end mark
    Rectangle {


        width: Theme.style.slider_tick_size * root.showEndMarks * (root.variant == "centered")
        height: width * (Math.abs(x - thumb.x) > (root.thumbWidth / 2 + root.pgap)) // hide dots that are close to the thumb, no idea what the distance should be

        radius: Theme.style.slider_radius // reuse the slider radius, I hope nobody will care

        x: padding + root.thumbWidth / 2 /*+
        (root.trackWidth - padding * 2) *
        (root.range === 0 ? 0 :
        (index * root.stepSize / root.range)) -
        width / 2*/

        y: (root.height - height) / 2

        color: x < // changed from <=
        thumb.x
        ? Theme.palette.on_primary
        : Theme.palette.on_surface_variant

        z: 2
    }

    // Right end mark
    Rectangle {


        width: Theme.style.slider_tick_size * root.showEndMarks
        height: width * (Math.abs(x - thumb.x) > (root.thumbWidth / 2 + root.pgap + root.padding)) // hide dots that are close to the thumb, no idea what the distance should be

        radius: Theme.style.slider_radius // reuse the slider radius, I hope nobody will care

        x: root.trackWidth - (padding - root.thumbWidth / 4) // why are we subrtacing this? no idea
        /*+
        (root.trackWidth - padding * 2) *
        (root.range === 0 ? 0 :
        (index * root.stepSize / root.range)) -
        width / 2*/

        y: (root.height - height) / 2

        color: x < // changed from <=
        thumb.x
        ? Theme.palette.on_primary
        : Theme.palette.on_surface_variant

        z: 2
    }

    // Thumb
    Rectangle {
        id: thumb

        width: root.thumbWidth
        height: root.thumbHeight

        x: root.thumbX - width / 2
        y: (root.height - height) / 2

        radius: Theme.style.slider_thumb_radius

        color: Theme.palette.primary

        border.width: 2
        border.color: Theme.palette.surface

        z: 3

        Behavior on x {
            enabled: Theme.motion.enabled && Theme.motion.slider_animation && root.stepSize > 0

            NumberAnimation {
                duration: Theme.motion.short_duration
                easing.type: Easing.OutCirc
            }

        }
    }

    // Focus / interaction halo
    Rectangle {
        anchors.centerIn: thumb

        width: root.thumbWidth + Theme.style.slider_halo_grow
        height: root.thumbHeight + Theme.style.slider_halo_grow

        radius: Theme.style.slider_halo_radius

        color: Theme.palette.primary
        opacity: mouseArea.containsMouse || mouseArea.pressed ? 0.2 : 0

        z: 2

        Behavior on opacity {
            enabled: Theme.motion.enabled

            NumberAnimation {
                duration: Theme.motion.tiny_duration
            }
        }
    }

    MouseArea {
        id: mouseArea

        anchors.fill: parent

        enabled: root.enabled

        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor

        onPressed: {
            root.forceActiveFocus()
            root.betterUpdateFromPosition(mouse.x)
        }

        onPositionChanged: {
            if (pressed)
                root.betterUpdateFromPosition(mouse.x)
        }
    }

    Keys.onLeftPressed: {
        root.setValue(root.value - root.stepSize)
    }

    Keys.onRightPressed: {
        root.setValue(root.value + root.stepSize)
    }

    Keys.onDownPressed: {
        root.setValue(root.value - root.stepSize)
    }

    Keys.onUpPressed: {
        root.setValue(root.value + root.stepSize)
    }

    opacity: enabled ? 1 : 0.45
}
