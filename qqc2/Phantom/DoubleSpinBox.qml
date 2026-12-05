// Copyright (C) 2025 The Qt Company Ltd.
// SPDX-License-Identifier: LicenseRef-Qt-Commercial OR LGPL-3.0-only OR GPL-2.0-only OR GPL-3.0-only
// Qt-Security score:significant reason:default

import QtQuick
import QtQuick.Templates as T
import QtQuick.Controls.impl
import Phantom
import Phantom.impl

T.DoubleSpinBox {
    id: control

    // Note: the width of the indicators are calculated into the padding
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitContentHeight + topPadding + bottomPadding,
                             up.implicitIndicatorHeight + down.implicitIndicatorHeight)

    padding: 4
    leftPadding: padding + (control.mirrored ? (up.indicator ? up.indicator.width : 0) : 0)
    rightPadding: padding + (!control.mirrored ? (up.indicator ? up.indicator.width : 0) : 0)

    validator: DoubleValidator {
        locale: control.locale.name
        bottom: Math.min(control.from, control.to)
        top: Math.max(control.from, control.to)
        decimals: control.decimals
    }

    contentItem: TextInput {
        z: 2
        text: control.displayText

        font: control.font
        color: control.enabled ? control.palette.text : Phantom.disabledText(control.palette)
        selectionColor: control.palette.highlight
        selectedTextColor: control.palette.highlightedText
        horizontalAlignment: Qt.AlignHCenter
        verticalAlignment: Qt.AlignVCenter

        readOnly: !control.editable
        validator: control.validator
        inputMethodHints: control.inputMethodHints
        clip: width < implicitWidth

        ContextMenu.menu: TextEditingContextMenu {
            editor: parent
        }
    }

    up.indicator: Rectangle {
        x: control.mirrored ? 1 : control.width - width - 1
        y: 1
        height: control.height / 2 - 1
        implicitWidth: 16
        implicitHeight: 10

        color: control.up.pressed ? Phantom.buttonColor(control.palette, false, true, true) : "transparent"

        ColorImage {
            scale: -1
            width: parent.width
            height: parent.height
            color: control.enabled && parent.enabled ? control.palette.buttonText : Phantom.disabledText(control.palette)
            source: "images/arrow.png"
            fillMode: Image.Pad
        }
    }

    down.indicator: Rectangle {
        x: control.mirrored ? 1 : control.width - width - 1
        y: control.height - height - 1
        height: control.height / 2 - 1
        implicitWidth: 16
        implicitHeight: 10

        color: control.down.pressed ? Phantom.buttonColor(control.palette, false, true, true) : "transparent"

        ColorImage {
            width: parent.width
            height: parent.height
            color: control.enabled && parent.enabled ? control.palette.buttonText : Phantom.disabledText(control.palette)
            source: "images/arrow.png"
            fillMode: Image.Pad
        }
    }

    background: Rectangle {
        implicitWidth: 120
        implicitHeight: 24

        radius: 0
        color: control.enabled ? control.palette.base : control.palette.window
        border.width: 1
        border.color: !control.enabled ? Phantom.disabledOutline(control.palette)
                    : control.activeFocus ? Phantom.highlightedOutline(control.palette)
                                          : Phantom.outline(control.palette)

        Rectangle {
            x: control.mirrored ? 1 : parent.width - width - 1
            y: 1
            width: Math.max(control.up.indicator ? control.up.indicator.width : 0,
                            control.down.indicator ? control.down.indicator.width : 0) + 1
            height: parent.height - 2

            color: control.enabled
                   ? Phantom.buttonColor(control.palette, control.visualFocus, false,
                                         control.up.hovered || control.down.hovered)
                   : Phantom.disabledButtonColor(control.palette)

            Rectangle {
                x: control.mirrored ? parent.width - 1 : 0
                height: parent.height
                width: 1
                color: control.enabled ? Phantom.outline(control.palette)
                                       : Phantom.disabledOutline(control.palette)
            }
        }
    }
}
