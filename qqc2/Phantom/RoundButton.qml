// Copyright (C) 2017 The Qt Company Ltd.
// SPDX-License-Identifier: LicenseRef-Qt-Commercial OR LGPL-3.0-only OR GPL-2.0-only OR GPL-3.0-only
// Qt-Security score:significant reason:default

import QtQuick
import QtQuick.Templates as T
import QtQuick.Controls.impl
import Phantom
import Phantom.impl

T.RoundButton {
    id: control

    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitContentHeight + topPadding + bottomPadding)

    padding: 6
    spacing: 6

    icon.width: 16
    icon.height: 16

    contentItem: IconLabel {
        spacing: control.spacing
        mirrored: control.mirrored
        display: control.display

        icon: control.icon
        defaultIconColor: !control.enabled ? Phantom.disabledText(control.palette)
            : control.flat && !control.down && !control.checked && !control.highlighted
                ? (control.visualFocus ? control.palette.highlight : control.palette.windowText)
                : control.palette.buttonText
        text: control.text
        font: control.font
        color: control.enabled ? control.palette.buttonText
                               : Phantom.disabledText(control.palette)
    }

    background: Rectangle {
        implicitWidth: 32
        implicitHeight: 32
        visible: !control.flat || control.down || control.checked || control.highlighted
            || control.visualFocus || (control.enabled && control.hovered)

        radius: control.radius
        color: control.enabled
               ? Phantom.buttonColor(control.palette, control.highlighted,
                                     control.down || control.checked,
                                     control.enabled && control.hovered)
               : Phantom.disabledButtonColor(control.palette)
        border.width: 1
        border.color: Phantom.buttonOutline(control.palette,
                                            control.highlighted || control.visualFocus,
                                            control.enabled)
    }
}
