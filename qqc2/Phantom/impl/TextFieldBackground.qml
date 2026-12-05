// Copyright (C) 2025 The Qt Company Ltd.
// SPDX-License-Identifier: LicenseRef-Qt-Commercial OR LGPL-3.0-only OR GPL-2.0-only OR GPL-3.0-only

import QtQuick
import Phantom

Rectangle {
    implicitWidth: 120
    implicitHeight: 24

    required property Item control

    radius: 0
    color: control.enabled ? control.palette.base : control.palette.window
    border.width: 1
    border.color: !control.enabled ? Phantom.disabledOutline(control.palette)
                : control.activeFocus ? Phantom.highlightedOutline(control.palette)
                                      : Phantom.outline(control.palette)
}
