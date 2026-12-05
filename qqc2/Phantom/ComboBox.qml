// Copyright (C) 2017 The Qt Company Ltd.
// SPDX-License-Identifier: LicenseRef-Qt-Commercial OR LGPL-3.0-only OR GPL-2.0-only OR GPL-3.0-only
// Qt-Security score:significant reason:default

pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Window
import QtQuick.Templates as T
import QtQuick.Controls.impl
import Phantom
import Phantom.impl

T.ComboBox {
    id: control

    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitContentHeight + topPadding + bottomPadding,
                             implicitIndicatorHeight + topPadding + bottomPadding)

    leftPadding: control.padding + (!control.mirrored || !control.indicator || !control.indicator.visible ? 0 : control.indicator.width + control.spacing)
    rightPadding: control.padding + (control.mirrored || !control.indicator || !control.indicator.visible ? 0 : control.indicator.width + control.spacing)

    delegate: MenuItem {
        required property var model
        required property int index

        width: ListView.view.width
        text: model[control.textRole]
        font.weight: control.currentIndex === index ? Font.DemiBold : Font.Normal
        highlighted: control.highlightedIndex === index
        hoverEnabled: control.hoverEnabled
    }

    indicator: ColorImage {
        x: control.mirrored ? control.padding : control.width - width - control.padding
        y: control.topPadding + (control.availableHeight - height) / 2
        color: !control.enabled ? Phantom.disabledText(control.palette)
             : control.editable ? control.palette.text : control.palette.buttonText
        source: "images/arrow.png"
        width: 20
        fillMode: Image.Pad
    }

    contentItem: T.TextField {
        implicitHeight: contentHeight + topPadding + bottomPadding

        topPadding: 4
        leftPadding: 4 - control.padding
        rightPadding: 4 - control.padding
        bottomPadding: 4

        text: control.editable ? control.editText : control.displayText

        enabled: control.editable
        autoScroll: control.editable
        readOnly: control.down
        inputMethodHints: control.inputMethodHints
        validator: control.validator
        selectByMouse: control.selectTextByMouse

        color: !control.enabled ? Phantom.disabledText(control.palette)
             : control.editable ? control.palette.text : control.palette.buttonText
        selectionColor: control.palette.highlight
        selectedTextColor: control.palette.highlightedText
        verticalAlignment: Text.AlignVCenter

        ContextMenu.menu: TextEditingContextMenu {
            editor: parent
        }

        background: PaddedRectangle {
            clip: true
            radius: 2
            padding: 1
            leftPadding: control.mirrored ? -2 : padding
            rightPadding: !control.mirrored ? -2 : padding
            color: control.enabled ? control.palette.base : control.palette.window
            visible: control.editable && !control.flat

            Rectangle {
                x: control.mirrored ? 0 : parent.width - width
                y: 1
                width: 1
                height: parent.height - 2
                color: Phantom.buttonOutline(control.palette, control.activeFocus, control.enabled)
            }
        }
    }

    background: ButtonPanel {
        implicitWidth: 120
        implicitHeight: 24

        control: control
        visible: !control.flat || control.down
        highlighted: control.visualFocus || (control.contentItem ? control.contentItem.activeFocus : false)
    }

    popup: T.Popup {
        width: control.width
        height: control.Window.window
                ? Math.max(0, Math.min(contentItem.implicitHeight + 2, control.Window.height - topMargin - bottomMargin))
                : contentItem.implicitHeight + 2
        topMargin: 6
        bottomMargin: 6
        padding: 1
        font: control.font
        palette: control.palette

        contentItem: ListView {
            clip: true
            implicitHeight: contentHeight
            model: control.delegateModel
            currentIndex: control.highlightedIndex
            highlightRangeMode: ListView.ApplyRange
            highlightMoveDuration: 0

            T.ScrollBar.vertical: ScrollBar { }
        }

        background: Rectangle {
            color: control.popup.palette.base
            border.width: 1
            border.color: Phantom.outline(control.palette)
        }
    }
}
