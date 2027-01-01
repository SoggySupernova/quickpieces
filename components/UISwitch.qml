import Ui 1.0
import QtQuick

Item {
    id: root

    property string text: ""
    property bool checked: false
    property bool enabled: true

    signal toggled(bool checked)

    implicitWidth: track.width +
    (text !== "" ? label.implicitWidth + 12 : 0)

    implicitHeight: Math.max(
        track.height,
        label.implicitHeight
    )

    Row {
        anchors.fill: parent
        spacing: 12

        Item {
            id: track

            width: Theme.style.switch_width
            height: Theme.style.switch_height

            anchors.verticalCenter: parent.verticalCenter

            Rectangle {
                anchors.fill: parent

                radius: Theme.style.corner_full > 0
                ? Theme.style.switch_height / 2
                : Theme.style.corner_sm

                color: root.checked
                ? Theme.palette.primary
                : Theme.palette.surface_container_highest

                border.width: root.checked
                ? 0 : Theme.style.border_width

                border.color: Theme.palette.outline

                Behavior on color {
                    enabled: Theme.motion.enabled
                    ColorAnimation {
                        duration: Theme.motion.short_duration
                    }
                }
            }

            Rectangle {
                id: thumb

                width: (root.checked
                ? Theme.style.switch_thumb_size
                : Theme.style.switch_thumb_size * 0.75) + mouseArea.pressed * 3 * Theme.motion.switch_press_animation

                property var otherwidth: (root.checked
                ? Theme.style.switch_thumb_size
                : Theme.style.switch_thumb_size * 0.75) + mouseArea.pressed * 2 * Theme.motion.switch_press_animation// somehow fixes a bug where width would animate first and then the x. also looks nicer on the right side

                height: width

                radius: Theme.style.corner_full > 0
                ? width / 2 : Theme.style.corner_xs

                y: (parent.height - height) / 2

                x: root.checked
                ? parent.width - otherwidth - 4
                : 6

                color: root.checked
                ? Theme.palette.on_primary
                : Theme.palette.outline

                Behavior on x {
                    enabled: Theme.motion.enabled

                    NumberAnimation {
                        duration: Theme.motion.short_duration
                        easing.type: Easing.OutCirc
                    }
                }

                Behavior on width {
                    enabled: Theme.motion.enabled && Theme.motion.switch_press_animation

                    NumberAnimation {
                        duration: Theme.motion.short_duration
                        easing.type: Easing.OutCirc
                    }
                }


            }
        }

        Text {
            id: label

            visible: root.text !== ""

            text: root.text

            color: Theme.palette.on_surface

            font.family: Theme.style.font_family
            font.pixelSize: Theme.style.font_size
            font.variableAxes: Theme.style.body_axes

            anchors.verticalCenter: parent.verticalCenter
        }
    }

    MouseArea {
        id: mouseArea
        anchors.fill: parent

        enabled: root.enabled

        cursorShape: Qt.PointingHandCursor

        onClicked: {
            root.checked = !root.checked
            root.toggled(root.checked)
        }
    }

    opacity: enabled ? 1 : 0.38
}
