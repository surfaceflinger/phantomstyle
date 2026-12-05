// Copyright (C) 2017 The Qt Company Ltd.
// SPDX-License-Identifier: LicenseRef-Qt-Commercial OR LGPL-3.0-only OR GPL-2.0-only OR GPL-3.0-only
// Qt-Security score:significant reason:default

import QtQuick
import Phantom

Rectangle {
    id: groove

    property Item control
    property real offset
    property real progress
    property real visualProgress

    x: control.horizontal ? 0 : (control.availableWidth - width) / 2
    y: control.horizontal ? (control.availableHeight - height) / 2 : 0

    implicitWidth: control.horizontal ? 160 : 5
    implicitHeight: control.horizontal ? 5 : 160
    width: control.horizontal ? control.availableWidth : implicitWidth
    height: control.horizontal ? implicitHeight : control.availableHeight

    radius: 2
    color: groove.control.enabled ? Phantom.grooveColor(groove.control.palette)
                                  : Phantom.disabledButtonColor(groove.control.palette)
    border.width: 1
    border.color: groove.control.enabled ? Phantom.outline(groove.control.palette)
                                         : Phantom.disabledOutline(groove.control.palette)
    scale: groove.control.horizontal && groove.control.mirrored ? -1 : 1

    Rectangle {
        x: groove.control.horizontal ? groove.offset * parent.width : 0
        y: groove.control.horizontal ? 0 : groove.visualProgress * parent.height
        width: groove.control.horizontal ? groove.progress * parent.width - groove.offset * parent.width : 5
        height: groove.control.horizontal ? 5 : groove.progress * parent.height - groove.offset * parent.height

        radius: 2
        color: groove.control.enabled ? Phantom.highlight(groove.control.palette)
                                      : Phantom.disabledButtonColor(groove.control.palette)
        border.width: 1
        border.color: groove.control.enabled
                      ? Qt.darker(Phantom.highlightedOutline(groove.control.palette), 1.1)
                      : Phantom.disabledOutline(groove.control.palette)
    }
}
