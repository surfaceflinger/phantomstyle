pragma Singleton

import QtQuick

QtObject {
    readonly property bool highContrast: false
    readonly property color lightShade: Qt.rgba(1, 1, 1, 90 / 255)
    readonly property color darkShade: Qt.rgba(0, 0, 0, 60 / 255)
    readonly property color topShadow: Qt.rgba(0, 0, 0, 18 / 255)
    readonly property color innerContrastLine: Qt.rgba(1, 1, 1, 30 / 255)

    function highlight(palette) {
        return palette ? palette.highlight : "transparent";
    }

    function highlightedText(palette) {
        return palette ? palette.highlightedText : "transparent";
    }

    function isLightPalette(palette) {
        return !palette || palette.window.hsvValue > 0.5;
    }

    function activePalette(palette) {
        return palette && palette.active ? palette.active : palette;
    }

    function disabledText(palette) {
        var active = activePalette(palette);
        return active ? mergedColors(active.windowText, palette.window, 50)
                      : "transparent";
    }

    function disabledOutline(palette) {
        var active = activePalette(palette);
        return active ? mergedColors(active.windowText, palette.window, 55)
                      : "transparent";
    }

    function disabledButtonColor(palette) {
        var active = activePalette(palette);
        return active ? mergedColors(active.button, palette.window, 55)
                      : "transparent";
    }

    function outline(palette) {
        if (!palette)
            return "transparent";
        return isLightPalette(palette)
                ? Qt.darker(palette.window, 1.4)
                : Qt.lighter(palette.window, 1.15);
    }

    function highlightedOutline(palette) {
        if (!palette)
            return "transparent";
        var color = Qt.darker(palette.highlight, 1.25);
        if (color.hsvValue > 160 / 255)
            color = Qt.hsva(color.hsvHue < 0 ? 0 : color.hsvHue,
                            color.hsvSaturation, 160 / 255, color.a);
        return color;
    }

    function tabFrameColor(palette) {
        if (!palette)
            return "transparent";
        return Qt.lighter(buttonColor(palette, false, false, true), 1.04);
    }

    function buttonColor(palette, highlighted, down, hovered) {
        if (!palette)
            return "transparent";
        var color = palette.button;
        var value = Math.round((color.r * 255 * 11
                                + color.g * 255 * 16
                                + color.b * 255 * 5) / 32);
        color = Qt.lighter(color, 1 + Math.max(1, (180 - value) / 6) / 100);
        color = Qt.hsva(color.hsvHue < 0 ? 0 : color.hsvHue,
                        color.hsvSaturation * 0.75, color.hsvValue, color.a);
        if (highlighted)
            color = mergedColors(color, Qt.lighter(highlightedOutline(palette), 1.3), 90);
        if (!hovered)
            color = Qt.darker(color, 1.04);
        if (down)
            color = Qt.darker(color, 1.10);
        return color;
    }

    function buttonOutline(palette, highlighted, enabled) {
        if (!palette)
            return "transparent";
        var color = enabled && highlighted ? highlightedOutline(palette) : outline(palette);
        return enabled ? color : Qt.lighter(color, 1.15);
    }

    function gradientStart(baseColor) {
        return baseColor;
    }

    function gradientStop(baseColor) {
        return baseColor;
    }

    function mergedColors(colorA, colorB, factor) {
        var a = Qt.color(colorA);
        var b = Qt.color(colorB);
        return Qt.rgba((a.r * factor + b.r * (100 - factor)) / 100,
                       (a.g * factor + b.g * (100 - factor)) / 100,
                       (a.b * factor + b.b * (100 - factor)) / 100,
                       (a.a * factor + b.a * (100 - factor)) / 100);
    }

    function grooveColor(palette) {
        if (!palette)
            return "transparent";
        return Qt.darker(buttonColor(palette, false, false, true), 1.10);
    }
}
