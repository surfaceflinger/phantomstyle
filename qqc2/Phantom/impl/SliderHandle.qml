// Copyright (C) 2017 The Qt Company Ltd.
// SPDX-License-Identifier: LicenseRef-Qt-Commercial OR LGPL-3.0-only OR GPL-2.0-only OR GPL-3.0-only
// Qt-Security score:significant reason:default

import QtQuick
import Phantom

Rectangle {
    id: handle

    property bool pressed
    property bool hovered
    property bool vertical
    property bool visualFocus

    implicitWidth: 13
    implicitHeight: 13

    rotation: handle.vertical ? -90 : 0
    radius: 2
    color: Phantom.buttonColor(handle.palette, handle.visualFocus,
                               handle.pressed, handle.enabled && handle.hovered)
    border.width: 1
    border.color: handle.visualFocus ? Phantom.highlightedOutline(handle.palette)
                                     : Phantom.outline(handle.palette)
}
