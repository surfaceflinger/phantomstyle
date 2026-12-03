// Copyright (C) 2017 The Qt Company Ltd.
// SPDX-License-Identifier: LicenseRef-Qt-Commercial OR LGPL-3.0-only OR GPL-2.0-only OR GPL-3.0-only
// Qt-Security score:significant reason:default

import QtQuick
import QtQuick.Templates as T
import Phantom

T.ScrollBar {
    id: control

    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitContentHeight + topPadding + bottomPadding)

    padding: 0
    visible: control.policy !== T.ScrollBar.AlwaysOff
    minimumSize: orientation === Qt.Horizontal ? height / width : width / height

    contentItem: Rectangle {
        implicitWidth: 8
        implicitHeight: 8

        radius: 2
        color: control.pressed
               ? Phantom.highlight(control.palette)
               : Phantom.buttonColor(control.palette, false, false, control.hovered)
    }

    background: Rectangle {
        implicitWidth: control.orientation === Qt.Vertical ? 8 : 0
        implicitHeight: control.orientation === Qt.Horizontal ? 8 : 0
        color: "transparent"
    }
}
