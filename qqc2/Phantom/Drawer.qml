// Copyright (C) 2017 The Qt Company Ltd.
// SPDX-License-Identifier: LicenseRef-Qt-Commercial OR LGPL-3.0-only OR GPL-2.0-only OR GPL-3.0-only
// Qt-Security score:significant reason:default

import QtQuick
import QtQuick.Templates as T
import QtQuick.Controls.impl
import Phantom
import Phantom.impl

T.Drawer {
    id: control

    parent: T.Overlay.overlay

    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitContentHeight + topPadding + bottomPadding)

    topPadding: SafeArea.margins.top + (control.edge === Qt.BottomEdge ? 1 : 0)
    leftPadding: SafeArea.margins.left + (control.edge === Qt.RightEdge ? 1 : 0)
    rightPadding: SafeArea.margins.right + (control.edge === Qt.LeftEdge ? 1 : 0)
    bottomPadding: SafeArea.margins.bottom + (control.edge === Qt.TopEdge ? 1 : 0)

    enter: Transition { SmoothedAnimation { velocity: 5 } }
    exit: Transition { SmoothedAnimation { velocity: 5 } }

    background: Rectangle {
        id: backgroundRect
        readonly property bool horizontal: control.edge === Qt.LeftEdge || control.edge === Qt.RightEdge
        color: control.palette.window
        Rectangle {
            width: backgroundRect.horizontal ? 1 : parent.width
            height: backgroundRect.horizontal ? parent.height : 1
            color: Phantom.outline(control.palette)
            x: control.edge === Qt.LeftEdge ? parent.width - 1 : 0
            y: control.edge === Qt.TopEdge ? parent.height - 1 : 0
        }
        Rectangle {
            width: backgroundRect.horizontal ? 1 : parent.width
            height: backgroundRect.horizontal ? parent.height : 1
            color: control.palette.shadow
            opacity: 0.2
            x: control.edge === Qt.LeftEdge ? parent.width : (control.edge === Qt.RightEdge ? -1 : 0)
            y: control.edge === Qt.TopEdge ? parent.height : (control.edge === Qt.BottomEdge ? -1 : 0)
        }
    }

    T.Overlay.modal: Rectangle {
        color: Qt.rgba(0, 0, 0, 18 / 255)
    }

    T.Overlay.modeless: Rectangle {
        color: Qt.rgba(0, 0, 0, 18 / 255)
    }
}
