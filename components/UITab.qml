import Ui 1.0
import QtQuick

Item {
    id: root

    property string text: ""
    property bool selected: false
    property bool enabled: true

    property string indicatorStyle: "pill"

    signal clicked()

    implicitWidth: label.implicitWidth + 24
    implicitHeight: 48

    Rectangle {
        anchors.fill: parent

        radius: indicatorStyle === "pill"
        ? Theme.style.corner_full
        : Theme.style.corner_sm

        color: root.selected
        ? Theme.palette.secondary_container
        : mouse.containsMouse
        ? Theme.palette.surface_container_high
        : "transparent"

        Behavior on color {
            enabled: Theme.motion.enabled

            ColorAnimation {
                duration: Theme.motion.short_duration
            }
        }
    }

    Text {
        id: label

        anchors.centerIn: parent

        text: root.text

        color: root.selected
        ? Theme.palette.on_secondary_container
        : Theme.palette.on_surface_variant

        font.family: Theme.style.font_family
        font.pixelSize: Theme.style.font_size
        font.weight: root.selected
        ? Theme.style.font_weight_medium
        : Theme.style.font_weight_normal
        font.variableAxes: Theme.style.body_axes
    }

    Rectangle {
        visible: root.selected &&
        root.indicatorStyle === "underline"

        width: parent.width * 0.65
        height: 3

        radius: 2

        color: Theme.palette.primary

        anchors.bottom: parent.bottom
        anchors.horizontalCenter: parent.horizontalCenter
    }

    MouseArea {
        id: mouse

        anchors.fill: parent

        hoverEnabled: true
        enabled: root.enabled

        cursorShape: Qt.PointingHandCursor

        onClicked: root.clicked()
    }

    opacity: enabled ? 1 : 0.38
}
