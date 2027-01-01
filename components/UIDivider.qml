import Ui 1.0
import QtQuick

Rectangle {
    id: root

    property bool vertical: false
    property bool subtle: false

    implicitWidth: vertical ? 1 : 100
    implicitHeight: vertical ? 100 : 1

    width: vertical ? 1 : parent ? parent.width : implicitWidth
    height: vertical ? parent ? parent.height : implicitHeight : 1

    color: subtle
    ? Theme.palette.surface_container_highest
    : Theme.palette.outline_variant
}
