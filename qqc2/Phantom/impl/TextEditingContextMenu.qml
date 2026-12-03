// Copyright (C) 2025 The Qt Company Ltd.
// SPDX-License-Identifier: LicenseRef-Qt-Commercial OR LGPL-3.0-only OR GPL-2.0-only OR GPL-3.0-only
// Qt-Security score:significant reason:default

import QtQuick
import Phantom
import Phantom.impl as PhantomImpl

Menu {
    id: menu
    popupType: Qt.platform.pluginName !== "wayland" ? Popup.Window : Popup.Item

    required property Item editor

    PhantomImpl.UndoAction {
        editor: menu.editor
    }
    PhantomImpl.RedoAction {
        editor: menu.editor
    }

    MenuSeparator {}

    PhantomImpl.CutAction {
        editor: menu.editor
    }
    PhantomImpl.CopyAction {
        editor: menu.editor
    }
    PhantomImpl.PasteAction {
        editor: menu.editor
    }
    PhantomImpl.DeleteAction {
        editor: menu.editor
    }

    MenuSeparator {}

    PhantomImpl.SelectAllAction {
        editor: menu.editor
    }
}
