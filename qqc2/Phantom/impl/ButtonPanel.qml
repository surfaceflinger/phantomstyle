// Copyright (C) 2017 The Qt Company Ltd.
// SPDX-License-Identifier: LicenseRef-Qt-Commercial OR LGPL-3.0-only OR GPL-2.0-only OR GPL-3.0-only
// Qt-Security score:significant reason:default

import QtQuick
import Phantom

Rectangle {
    id: panel

    property Item control
    property bool highlighted: control.highlighted

    visible: !control.flat || control.down || control.checked

    implicitWidth: 80
    implicitHeight: 24

    radius: 2
    color: control.enabled
           ? Phantom.buttonColor(control.palette, panel.highlighted,
                                 control.down || control.checked,
                                 enabled && control.hovered)
           : Phantom.disabledButtonColor(control.palette)
    border.width: 1
    border.color: control.enabled
                  ? Phantom.buttonOutline(control.palette,
                                          panel.highlighted || control.visualFocus,
                                          true)
                  : Phantom.disabledOutline(control.palette)
}
