// Copyright (C) 2017 The Qt Company Ltd.
// SPDX-License-Identifier: LicenseRef-Qt-Commercial OR LGPL-3.0-only OR GPL-2.0-only OR GPL-3.0-only
// Qt-Security score:significant reason:default

import QtQuick
import QtQuick.Templates as T
import Phantom

Rectangle {
    id: indicator

    property T.AbstractButton control

    implicitWidth: 40
    implicitHeight: 16

    radius: 2
    color: control.enabled ? Phantom.grooveColor(control.palette)
                           : Phantom.disabledButtonColor(control.palette)
    border.width: 1
    border.color: control.enabled ? Phantom.outline(control.palette)
                                  : Phantom.disabledOutline(control.palette)

    Rectangle {
        x: indicator.control.mirrored ? handle.x : 0
        width: indicator.control.mirrored ? parent.width - handle.x : handle.x + handle.width
        height: parent.height

        radius: 2
        color: Phantom.highlight(indicator.control.palette)
        border.width: indicator.control.enabled ? 1 : 0
        border.color: Qt.darker(Phantom.highlightedOutline(indicator.control.palette), 1.1)
        visible: indicator.control.checked
    }

    Rectangle {
        id: handle
        x: Math.max(0, Math.min(parent.width - width,
                                indicator.control.visualPosition * parent.width - (width / 2)))
        y: (parent.height - height) / 2
        width: 20
        height: 16
        radius: 2
        color: indicator.control.enabled
               ? Phantom.buttonColor(indicator.control.palette,
                                     indicator.control.visualFocus,
                                     indicator.control.pressed,
                                     indicator.enabled && indicator.control.hovered)
               : Phantom.disabledButtonColor(indicator.control.palette)
        border.width: 1
        border.color: !indicator.control.enabled
                      ? Phantom.disabledOutline(indicator.control.palette)
                      : indicator.control.visualFocus
                        ? Phantom.highlightedOutline(indicator.control.palette)
                        : Phantom.outline(indicator.control.palette)
    }
}
