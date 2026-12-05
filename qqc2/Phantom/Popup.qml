// Copyright (C) 2017 The Qt Company Ltd.
// SPDX-License-Identifier: LicenseRef-Qt-Commercial OR LGPL-3.0-only OR GPL-2.0-only OR GPL-3.0-only
// Qt-Security score:significant reason:default

import QtQuick
import QtQuick.Templates as T
import QtQuick.Controls.impl
import Phantom
import Phantom.impl

T.Popup {
    id: control

    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitContentHeight + topPadding + bottomPadding)

    padding: 6

    background: Rectangle {
        color: control.palette.window
        border.color: Phantom.outline(control.palette)
        radius: 2
    }

    T.Overlay.modal: Rectangle {
        color: Qt.rgba(0, 0, 0, 18 / 255)
    }

    T.Overlay.modeless: Rectangle {
        color: Qt.rgba(0, 0, 0, 18 / 255)
    }
}
