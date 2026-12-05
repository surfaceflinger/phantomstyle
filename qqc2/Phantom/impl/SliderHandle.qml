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

    radius: 0
    color: handle.enabled
           ? Phantom.buttonColor(handle.palette, handle.visualFocus,
                                 handle.pressed, handle.hovered)
           : Phantom.disabledButtonColor(handle.palette)
    border.width: 1
    border.color: !handle.enabled
                  ? Phantom.disabledOutline(handle.palette)
                  : handle.visualFocus ? Phantom.highlightedOutline(handle.palette)
                                       : Phantom.outline(handle.palette)
}
