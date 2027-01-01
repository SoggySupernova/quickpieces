import Quickshell
import Ui 1.0
import QtQuick

FloatingWindow {
    id: root

    width: 1050
    height: 1000

    color: Theme.palette.background

    property int selectedTab: 0

    Component.onCompleted: {
        Theme.useM3Expressive()
    }

    Rectangle {
        anchors.fill: parent
        color: Theme.palette.background

        Behavior on color {
            enabled: Theme.motion.enabled

            ColorAnimation {
                duration: Theme.motion.medium_duration
            }
        }
    }

    Flickable {
        anchors.fill: parent

        contentWidth: width
        contentHeight: mainColumn.implicitHeight + 48
        acceptedButtons: Qt.NoButton // stop flicking, only keep scrolling

        clip: true

        Column {
            id: mainColumn

            width: parent.width

            padding: 24
            spacing: 20

            // Header
            Row {
                width: parent.width
                spacing: 16

                Column {
                    spacing: 4

                    UILabel {
                        text: "Quickshell thing"
                        typography: "display"
                    }

                    UILabel {
                        text: "Secondard text"
                        secondaryText: true
                    }
                }

                Item {
                    width: 1
                    height: 1
                }

                UIBadge {
                    text: "This is a badge"
                    tone: "tertiary"
                }
            }

            UIDivider {}

            // Theme configuration
            UICard {
                width: parent.width

                tone: "surface_container"

                Column {
                    width: parent.width
                    spacing: 16

                    UILabel {
                        text: "Example confliguration menu"
                        typography: "title"
                    }

                    // Presets
                    Row {
                        spacing: 8

                        UIButton {
                            text: "All M3 Expressive"
                            variant: "filled"
                            rounded: true

                            onClicked: Theme.useM3Expressive()
                        }

                        UIButton {
                            text: "All Boxy"
                            variant: "tonal"
                            rounded: true

                            onClicked: Theme.useBoxy()
                        }
                        UIButton {
                            text: "M3 Palette"

                            variant: Theme.palette === Theme.m3DarkPalette
                            ? "filled" : "outlined"

                            onClicked: {
                                Theme.palette = Theme.m3DarkPalette
                            }
                        }

                        UIButton {
                            text: "Boxy Palette"

                            variant: Theme.palette === Theme.boxyDarkPalette
                            ? "filled" : "outlined"

                            onClicked: {
                                Theme.palette = Theme.boxyDarkPalette
                            }
                        }
                        UIButton {
                            text: "M3 Style"

                            variant: Theme.style === Theme.m3Style
                            ? "filled" : "outlined"

                            onClicked: {
                                Theme.style = Theme.m3Style
                            }
                        }

                        UIButton {
                            text: "Boxy Style"

                            variant: Theme.style === Theme.boxyStyle
                            ? "filled" : "outlined"

                            onClicked: {
                                Theme.style = Theme.boxyStyle
                            }
                        }
                        UIButton {
                            text: "Expressive Anims"

                            variant: Theme.motion === Theme.m3Motion
                            ? "filled" : "outlined"

                            onClicked: {
                                Theme.motion = Theme.m3Motion
                            }
                        }

                        UIButton {
                            text: "Standard Anims"

                            variant: Theme.motion === Theme.standardMotion
                            ? "filled" : "outlined"

                            onClicked: {
                                Theme.motion = Theme.standardMotion
                            }
                        }

                        UIButton {
                            text: "No Anims"

                            variant: Theme.motion === Theme.noMotion
                            ? "filled" : "outlined"

                            onClicked: {
                                Theme.motion = Theme.noMotion
                            }
                        }


                    }


                    Row {
                        spacing: 8







                    }








                }
            }

            // Main component showcase
            Row {
                width: parent.width
                spacing: 16

                // Controls
                UICard {
                    width: (parent.width - 16) * 0.55
                    height: 1000

                    Column {
                        width: parent.width
                        spacing: 14

                        UILabel {
                            text: "Components"
                            typography: "title"
                        }

                        UILabel {
                            text: "Buttons"
                            secondaryText: true
                        }

                        Column {
                            spacing: 8
                            Row {
                                 spacing: 8
                            UIButton {
                                text: "Filled button"
                                variant: "filled"
                            }
                            UIButton {
                                text: "Filled rounded"
                                variant: "filled"
                                rounded: true
                            }
                            }
                            Row {
                                spacing: 8
                            UIButton {
                                text: "Tonal button"
                                variant: "tonal"
                            }
                            UIButton {
                                text: "Tonal rounded"
                                variant: "tonal"
                                rounded: true
                            }
                            }
                            Row {
                                spacing: 8
                            UIButton {
                                text: "Outlined button"
                                variant: "outlined"
                            }
                            UIButton {
                                text: "Outlined rounded"
                                variant: "outlined"
                                rounded: true
                            }
                            }
                            Row {
                                spacing: 8
                            UIButton {
                                text: "Text button"
                                variant: "text"
                            }
                            UIButton {
                                text: "Text button rounded"
                                variant: "text"
                                rounded: true
                            }
                            }

                            Row {
                                spacing: 8
                                Column {
                                    spacing: 8
                            UIButton {
                                text: "Filled toggle button"

                                toggleable: true

                                variant: "filled"


                            }
                            UIButton {
                                text: "Tonal toggle button"

                                toggleable: true

                                variant: "tonal"

                                onClicked: {
                                    Theme.palette = Theme.m3DarkPalette
                                }
                            }
                            UIButton {
                                text: "Outlined toggle button"

                                toggleable: true

                                variant: "outlined"

                                onClicked: {
                                    Theme.palette = Theme.m3DarkPalette
                                }
                            }
                            UIButton {
                                text: "toggle text button"

                                toggleable: true

                                variant: "text"

                                onClicked: {
                                    Theme.palette = Theme.m3DarkPalette
                                }
                            }
                                }
                                Column {
                                    spacing: 8
                            UIButton {
                                text: "Filled toggle rounded"

                                toggleable: true
                                rounded: true

                                variant: "filled"

                                onClicked: {
                                    Theme.palette = Theme.m3DarkPalette
                                }
                            }

                            UIButton {
                                text: "Tonal toggle rounded"

                                toggleable: true
                                rounded: true

                                variant: "tonal"

                                onClicked: {
                                    Theme.palette = Theme.m3DarkPalette
                                }
                            }
                            UIButton {
                                text: "Outlined toggle rounded"

                                toggleable: true
                                rounded: true

                                variant: "outlined"

                                onClicked: {
                                    Theme.palette = Theme.m3DarkPalette
                                }
                            }

                            UIButton {
                                text: "toggle rounded text button"

                                toggleable: true
                                rounded: true

                                variant: "text"

                                onClicked: {
                                    Theme.palette = Theme.m3DarkPalette
                                }
                            }
                            }}
                        }

                        Row {
                            spacing: 8



                            UIIconButton {
                                icon: "⋮"
                                variant: "outlined"
                            }

                            UIIconButton {
                                icon: "★"
                                variant: "filled"
                            }
                        }

                        UIDivider {
                            width: parent.width
                        }

                        UILabel {
                            text: "Text fields"
                            secondaryText: true
                        }

                        UITextField {
                            width: parent.width

                            label: "Display name"
                            placeholderText: "Enter your name"
                        }

                        UITextField {
                            width: parent.width

                            placeholderText: "Search"
                            showClearButton: true
                            text: "Quickshell UI"
                        }

                        UIDivider {
                            width: parent.width
                        }

                        UILabel {
                            text: "Selection controls"
                            secondaryText: true
                        }

                        UISwitch {
                            text: "Enable notifications"
                            checked: true
                        }

                        UISwitch {
                            text: "Ambient animations"
                        }

                        UICheckbox {
                            text: "Remember preferences"
                            checked: true
                        }

                        UIDivider {
                            width: parent.width
                        }

                        UILabel {
                            id: firstslider
                            text: "Slider value: 68"
                            secondaryText: true
                        }

                        UISlider {
                            width: parent.width - 8
                            from: 0
                            to: 100
                            value: 68
                            onMoved: {
                                firstslider.text = "Slider value: "+value
                            }
                        }

                        UILabel {
                            id: sliderthing
                            text: "Slider with tick marks (Value: 68)"
                            secondaryText: true
                        }

                        UISlider {
                            width: parent.width - 8
                            from: 0
                            to: 100
                            value: 68
                            stepSize: 4
                            showTickMarks: true
                            onMoved: {
                                sliderthing.text = "Slider with tick marks (Value: "+value+")"
                            }
                        }

                        UILabel {
                            id: anothersliderthing
                            text: "Slider without tick marks (Value: 68)"
                            secondaryText: true
                        }
                        UILabel {
                            text: "Notice how the stops are in different places."
                            secondaryText: true
                        }

                        UISlider {
                            width: parent.width - 8
                            from: 0
                            to: 100
                            value: 68
                            stepSize: 4
                            onMoved: {
                                anothersliderthing.text = "Slider without tick marks (Value: "+value+")"
                            }
                        }

                        UILabel {
                            text: "slider with end mark"
                            secondaryText: true
                        }

                        UISlider {
                            width: parent.width - 8
                            from: 0
                            to: 100
                            value: 68
                            stepSize: 4
                            showEndMarks: true

                        }


                        Row {
                            spacing: 8

                            UIBadge {
                                text: "Connected"
                                tone: "primary"
                            }

                            UIBadge {
                                text: "Experimental"
                                tone: "tertiary"
                            }

                            UIBadge {
                                text: "Error"
                                tone: "error"
                            }
                        }

                        UIProgressBar {
                            width: parent.width
                            value: 0.65
                        }
                    }
                }

                // Tabs and palette
                UICard {
                    width: (parent.width - 16) * 0.45
                    height: 1000

                    Column {
                        width: parent.width
                        spacing: 14

                        UILabel {
                            text: "Navigation"
                            typography: "title"
                        }

                        UITabBar {
                            width: parent.width

                            model: [
                                "General",
                                "Display",
                                "About"
                            ]

                            currentIndex: root.selectedTab

                            onActivated: index => {
                                root.selectedTab = index
                            }
                        }

                        UIDivider {
                            width: parent.width
                        }

                        UILabel {
                            text: "Semantic colors"
                            typography: "title"
                        }

                        Repeater {
                            model: [
                                ["primary", "on_primary"],
                                ["secondary", "on_secondary"],
                                ["tertiary", "on_tertiary"],
                                ["error", "on_error"],
                                ["primary_container", "on_primary_container"],
                                ["secondary_container", "on_secondary_container"],
                                ["tertiary_container", "on_tertiary_container"],
                                ["error_container", "on_error_container"],
                                ["surface", "on_surface"],
                                ["surface_variant", "on_surface_variant"]
                            ]

                            delegate: Row {
                                required property var modelData

                                width: parent.width
                                height: 30

                                spacing: 10

                                Rectangle {
                                    width: 38
                                    height: 26

                                    radius: Theme.style.corner_xs

                                    color: Theme.palette[modelData[0]]

                                    border.width: 1
                                    border.color: Theme.palette.outline_variant

                                    Text {
                                        anchors.centerIn: parent

                                        text: "Aa"

                                        color: Theme.palette[modelData[1]]

                                        font.family: Theme.style.font_family
                                        font.pixelSize: 12
                                    }
                                }

                                UILabel {
                                    text: modelData[0]
                                    secondaryText: true
                                    typography: "body"

                                    anchors.verticalCenter: parent.verticalCenter
                                }
                            }
                        }
                    }
                }
            }

            // Footer
            UIDivider {}

            Row {
                spacing: 8

                UILabel {
                    text: "Palette:"
                    secondaryText: true
                }

                UILabel {
                    text: Theme.palette === Theme.m3DarkPalette
                    ? "M3 Dark"
                    : "Boxy Dark"
                }

                UILabel {
                    text: "·"
                    secondaryText: true
                }

                UILabel {
                    text: "Style:"
                    secondaryText: true
                }

                UILabel {
                    text: Theme.style === Theme.m3Style
                    ? "M3 Expressive"
                    : "Boxy"
                }

                UILabel {
                    text: "·"
                    secondaryText: true
                }

                UILabel {
                    text: "Motion:"
                    secondaryText: true
                }

                UILabel {
                    text: Theme.motion === Theme.m3Motion
                    ? "Expressive"
                    : Theme.motion === Theme.noMotion
                    ? "None"
                    : "Standard"
                }
            }
        }
    }
}
