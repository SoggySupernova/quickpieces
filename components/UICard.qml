import Ui 1.0
import QtQuick

Rectangle {
    id: root

    default property alias content: body.data

        property string tone: "surface_container_low"
        property bool outlined: false
        property real cardPadding: Theme.style.spacing_lg

        color: Theme.palette[tone] || Theme.palette.surface_container_low

        radius: Theme.style.corner_lg

        border.width: outlined
        ? Theme.style.border_width : 0

        border.color: Theme.palette.outline_variant

        implicitWidth: body.childrenRect.width + cardPadding * 2
        implicitHeight: body.childrenRect.height + cardPadding * 2

        Item {
            id: body

            anchors.fill: parent
            anchors.margins: root.cardPadding
        }
}
