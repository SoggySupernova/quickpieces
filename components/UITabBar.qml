import QtQuick
import Ui 1.0

Item {
    id: root

    property var model: []
    property int currentIndex: 0
    property string indicatorStyle: "pill"

    signal activated(int index)

    implicitWidth: tabs.implicitWidth
    implicitHeight: 48

    Row {
        id: tabs
        spacing: Theme.style.spacing_xs

        Repeater {
            model: root.model

            delegate: UITab {
                required property var modelData
                required property int index

                text: typeof modelData === "string"
                ? modelData
                : modelData.text

                selected: index === root.currentIndex
                indicatorStyle: root.indicatorStyle

                onClicked: {
                    root.currentIndex = index
                    root.activated(index)
                }
            }
        }
    }
}
