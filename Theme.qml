pragma Singleton
import QtQuick

QtObject {
    // Palettes
    readonly property QtObject m3DarkPalette: M3DarkPalette {}
    readonly property QtObject boxyDarkPalette: BoxyDarkPalette {}

    // Styles
    readonly property QtObject m3Style: M3ExpressiveStyle {}
    readonly property QtObject boxyStyle: BoxyStyle {}

    // Motion
    readonly property QtObject m3Motion: M3ExpressiveMotion {}
    readonly property QtObject standardMotion: StandardMotion {}
    readonly property QtObject noMotion: NoMotion {}

    // Independently replaceable active layers
    property QtObject palette: m3DarkPalette
    property QtObject style: m3Style
    property QtObject motion: m3Motion

    function setPreset(p, s, m) {
        palette = p
        style = s
        motion = m
    }

    function useM3Expressive() {
        setPreset(m3DarkPalette, m3Style, m3Motion)
    }

    function useBoxy() {
        setPreset(boxyDarkPalette, boxyStyle, standardMotion)
    }
}
