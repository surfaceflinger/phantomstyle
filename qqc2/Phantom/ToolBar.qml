// Copyright (C) 2017 The Qt Company Ltd.
// SPDX-License-Identifier: LicenseRef-Qt-Commercial OR LGPL-3.0-only OR GPL-2.0-only OR GPL-3.0-only
// Qt-Security score:significant reason:default

import QtQuick
import QtQuick.Templates as T
import QtQuick.Controls.impl
import Phantom
import Phantom.impl

T.ToolBar {
    id: control

    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitContentHeight + topPadding + bottomPadding)

    leftPadding: SafeArea.margins.left + 6
    rightPadding: SafeArea.margins.right + 6

    topPadding: SafeArea.margins.top
        + (control.position === T.ToolBar.Footer ? 1 : 0)
    bottomPadding: SafeArea.margins.bottom
        + (control.position === T.ToolBar.Header ? 1 : 0)

    background: Rectangle {
        implicitHeight: 26
        color: control.palette.window

        Rectangle {
            width: parent.width
            height: 1
            visible: control.position === T.ToolBar.Footer
            color: Phantom.outline(control.palette)
        }

        Rectangle {
            y: parent.height - height
            width: parent.width
            height: 1
            visible: control.position === T.ToolBar.Header
            color: Phantom.outline(control.palette)
        }
    }
}
