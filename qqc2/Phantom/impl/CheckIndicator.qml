// Copyright (C) 2017 The Qt Company Ltd.
// SPDX-License-Identifier: LicenseRef-Qt-Commercial OR LGPL-3.0-only OR GPL-2.0-only OR GPL-3.0-only
// Qt-Security score:significant reason:default

import QtQuick
import QtQuick.Controls.impl
import Phantom

Rectangle {
    id: indicator

    property Item control

    readonly property color pressedColor: Phantom.mergedColors(control.palette.base,
                                                               control.palette.windowText, 85)
    readonly property color checkMarkColor: control.enabled
                                            ? control.palette.buttonText
                                            : Phantom.disabledText(control.palette)

    implicitWidth: 14
    implicitHeight: 14

    radius: 1
    color: control.down ? indicator.pressedColor : control.palette.base
    border.width: 1
    border.color: !control.enabled ? Phantom.disabledOutline(control.palette)
                : control.visualFocus ? Phantom.highlightedOutline(control.palette)
                                      : Phantom.outline(control.palette)

    ColorImage {
        x: (parent.width - width) / 2
        y: (parent.height - height) / 2
        color: Color.transparent(indicator.checkMarkColor, 210 / 255)
        source: "../images/checkmark.png"
        visible: indicator.control.checkState === Qt.Checked
                 || (indicator.control.checked && indicator.control.checkState === undefined)
    }

    Rectangle {
        x: 3
        y: 3
        width: parent.width - 6
        height: parent.height - 6
        radius: 1
        color: Color.transparent(indicator.checkMarkColor, 160 / 255)
        visible: indicator.control.checkState === Qt.PartiallyChecked
    }
}
