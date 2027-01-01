import Ui 1.0
import QtQuick

Item {
    id: root

    property string text: ""
    property bool checked: false
    property bool enabled: true

    signal toggled(bool checked)

    implicitWidth: box.width +
    (text !== "" ? label.implicitWidth + 12 : 0)

    implicitHeight: Math.max(24, label.implicitHeight)

    Rectangle {
        id: box

        width: 24
        height: 24

        anchors.left: parent.left
        anchors.verticalCenter: parent.verticalCenter

        radius: Theme.style.corner_xs

        color: root.checked
        ? Theme.palette.primary
        : "transparent"

        border.width: root.checked
        ? 0 : Theme.style.border_width * 2

        border.color: Theme.palette.outline

        Behavior on color {
            enabled: Theme.motion.enabled

            ColorAnimation {
                duration: Theme.motion.short_duration
            }
        }

        Text {
            anchors.centerIn: parent

            text: "✓"

            color: Theme.palette.on_primary

            font.family: Theme.style.font_family
            font.pixelSize: 17
            font.weight: Font.Bold

            visible: root.checked

            scale: visible ? 1 : 0.5

            Behavior on scale {
                enabled: Theme.motion.enabled

                SpringAnimation {
                    spring: Theme.motion.spring
                    damping: Theme.motion.damping
                }
            }
        }
    }

    Text {
        id: label

        anchors.left: box.right
        anchors.leftMargin: 12

        anchors.verticalCenter: parent.verticalCenter

        visible: root.text !== ""

        text: root.text

        color: Theme.palette.on_surface

        font.family: Theme.style.font_family
        font.pixelSize: Theme.style.font_size
    }

    MouseArea {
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
