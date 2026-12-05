// Copyright (C) 2017 The Qt Company Ltd.
// SPDX-License-Identifier: LicenseRef-Qt-Commercial OR LGPL-3.0-only OR GPL-2.0-only OR GPL-3.0-only
// Qt-Security score:significant reason:default

import QtQuick
import QtQuick.Templates as T
import QtQuick.Controls.impl
import Phantom

T.TabButton {
    id: control

    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitContentHeight + topPadding + bottomPadding)

    padding: 2
    horizontalPadding: 4
    spacing: 6

    icon.width: 16
    icon.height: 16

    z: control.checked ? 1 : 0

    contentItem: IconLabel {
        spacing: control.spacing
        mirrored: control.mirrored
        display: control.display

        icon: control.icon
        text: control.text
        font: control.font
        color: control.enabled ? control.palette.buttonText : Phantom.disabledText(control.palette)
    }

    background: Rectangle {
        y: control.checked || control.TabBar.position !== T.TabBar.Header ? 0 : 2
        implicitHeight: 21
        height: control.height - (control.checked ? 0 : 2)

        radius: 0
        border.width: 1
        border.color: !control.enabled ? Phantom.disabledOutline(control.palette)
                    : control.visualFocus ? Phantom.highlightedOutline(control.palette)
                                          : Phantom.outline(control.palette)
        color: !control.enabled ? Phantom.disabledButtonColor(control.palette)
             : control.checked ? Phantom.tabFrameColor(control.palette)
             : control.hovered ? Phantom.buttonColor(control.palette, false, false, true)
                               : Qt.darker(Phantom.tabFrameColor(control.palette), 1.08)

        Rectangle {
            x: 1
            y: control.TabBar.position === T.TabBar.Footer ? parent.height - height : 0
            width: parent.width - 2
            height: 3
            color: Phantom.highlight(control.palette)
            visible: control.checked
        }
    }
}
