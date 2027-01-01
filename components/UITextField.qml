import Ui 1.0
import QtQuick

Rectangle {
    id: root

    property alias text: input.text

    property string label: ""
    property string placeholderText: ""
    property string supportingText: ""

    property bool enabled: true
    property bool readOnly: false
    property bool error: false
    property bool showClearButton: false

    signal accepted()

    implicitWidth: 280
    implicitHeight: Theme.style.field_height

    radius: Theme.style.outlined_text_fields
    ? Theme.style.corner_sm
    : Theme.style.corner_md

    color: Theme.style.outlined_text_fields
    ? "transparent"
    : Theme.palette.surface_container_highest

    border.width: input.activeFocus
    ? Theme.style.focus_border_width
    : Theme.style.border_width

    border.color: error
    ? Theme.palette.error
    : input.activeFocus
    ? Theme.palette.primary
    : Theme.palette.outline

    Behavior on border.color {
        enabled: Theme.motion.enabled
        ColorAnimation {
            duration: Theme.motion.short_duration
        }
    }

    opacity: enabled ? 1 : 0.45

    Column {
        anchors.fill: parent
        anchors.leftMargin: 14
        anchors.rightMargin: 12
        anchors.topMargin: root.label ? 6 : 0
        anchors.bottomMargin: root.label ? 4 : 0



        spacing: 0

        Text {
            visible: root.label !== ""

            text: root.label

            color: root.error
            ? Theme.palette.error
            : input.activeFocus
            ? Theme.palette.primary
            : Theme.palette.on_surface_variant

            font.family: Theme.style.font_family
            font.pixelSize: Theme.style.font_size_small
            font.weight: Theme.style.font_weight_medium
        }

        Row {
            width: parent.width
            height: parent.height -
            (root.label ? 22 : 0)

            spacing: 4

            TextInput {
                id: input

                width: parent.width -
                (root.showClearButton && text.length > 0 ? 30 : 0)

                height: parent.height

                verticalAlignment: TextInput.AlignVCenter

                color: Theme.palette.on_surface
                selectionColor: Theme.palette.primary
                selectedTextColor: Theme.palette.on_primary

                font.family: Theme.style.font_family
                font.pixelSize: Theme.style.font_size

                enabled: root.enabled
                readOnly: root.readOnly

                clip: true

                onAccepted: root.accepted()

                Text {
                    anchors.fill: parent

                    text: root.placeholderText

                    color: Theme.palette.on_surface_variant
                    opacity: 0.75

                    font: input.font


                    verticalAlignment: Text.AlignVCenter

                    visible: !input.text && !input.activeFocus
                }
            }

            Item {
                width: 28
                height: parent.height

                visible: root.showClearButton &&
                input.text.length > 0

                Text {
                    anchors.centerIn: parent

                    text: "×"

                    color: Theme.palette.on_surface_variant
                    font.pixelSize: 22
                }

                MouseArea {
                    anchors.fill: parent
                    cursorShape: Qt.PointingHandCursor

                    onClicked: input.clear()
                }
            }
        }
    }

    Keys.forwardTo: [input]

    Rectangle {
        anchors.bottom: parent.bottom
        anchors.horizontalCenter: parent.horizontalCenter

        width: input.activeFocus && Theme.style.outlined_text_fields
        ? parent.width * 0.35 : 0

        height: 2

        color: Theme.palette.primary

        visible: Theme.style.outlined_text_fields

        Behavior on width {
            enabled: Theme.motion.enabled

            NumberAnimation {
                duration: Theme.motion.short_duration
            }
        }
    }
}
