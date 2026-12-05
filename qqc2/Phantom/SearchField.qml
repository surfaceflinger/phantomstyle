// Copyright (C) 2025 The Qt Company Ltd.
// SPDX-License-Identifier: LicenseRef-Qt-Commercial OR LGPL-3.0-only OR GPL-2.0-only OR GPL-3.0-only
// Qt-Security score:significant reason:default

pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Templates as T
import QtQuick.Controls.impl
import Phantom
import Phantom.impl

T.SearchField {
    id: control

    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitContentHeight + topPadding + bottomPadding,
                             searchIndicator.implicitIndicatorHeight + topPadding + bottomPadding)

    leftPadding: padding + (control.mirrored
                            ? (!clearIndicator.indicator || !clearIndicator.indicator.visible ? 0 : clearIndicator.indicator.width + spacing)
                            : (!searchIndicator.indicator || !searchIndicator.indicator.visible ? 0 : searchIndicator.indicator.width + spacing))
    rightPadding: padding + (control.mirrored
                             ? (!searchIndicator.indicator || !searchIndicator.indicator.visible ? 0 : searchIndicator.indicator.width + spacing)
                             : (!clearIndicator.indicator || !clearIndicator.indicator.visible ? 0 : clearIndicator.indicator.width + spacing))

    delegate: MenuItem {
        id: delegate

        required property var model
        required property int index

        width: ListView.view.width
        highlighted: control.highlightedIndex === delegate.index
        hoverEnabled: control.hoverEnabled

        contentItem: Text {
            text: control.textRole ? delegate.model[control.textRole] : delegate.model.modelData
            font.weight: control.currentIndex === delegate.index ? Font.DemiBold : Font.Normal
            color: delegate.highlighted ? delegate.palette.highlightedText : delegate.palette.text
            elide: Text.ElideRight
            verticalAlignment: Text.AlignVCenter
        }
    }

    searchIndicator.indicator: Rectangle {
        implicitWidth: 22
        implicitHeight: 20
        height: control.height - 2

        x: !control.mirrored ? 1 : control.width - width - 1
        y: 1

        color: control.searchIndicator.pressed ? Phantom.buttonColor(control.palette, false, true, true) : "transparent"

        ColorImage {
            x: (parent.width - width) / 2
            y: (parent.height - height) / 2
            width: 18
            height: 18
            color: control.enabled && parent.enabled ? control.palette.buttonText : Phantom.disabledText(control.palette)
            source: "images/search-magnifier.png"
        }
    }

    clearIndicator.indicator: Rectangle {
        implicitWidth: 22
        implicitHeight: 20
        height: control.height - 2

        x: control.mirrored ? 1 : control.width - width - 1
        y: 1
        visible: control.text.length > 0

        color: control.clearIndicator.pressed ? Phantom.buttonColor(control.palette, false, true, true) : "transparent"

        ColorImage {
            x: (parent.width - width) / 2
            y: (parent.height - height) / 2
            width: 18
            height: 18
            color: control.enabled && parent.enabled ? control.palette.buttonText : Phantom.disabledText(control.palette)
            source: "images/close_circle.png"
        }
    }

    contentItem: T.TextField {
        id: textField
        implicitHeight: Math.max(contentHeight + topPadding + bottomPadding,
                                 placeholder.implicitHeight + topPadding + bottomPadding)

        leftPadding: 6
        rightPadding: 6

        text: control.text
        placeholderText: control.placeholderText
        selectByMouse: control.selectTextByMouse
        color: control.enabled ? control.palette.text : Phantom.disabledText(control.palette)
        selectionColor: control.palette.highlight
        selectedTextColor: control.palette.highlightedText
        verticalAlignment: TextInput.AlignVCenter

        ContextMenu.menu: TextEditingContextMenu {
            editor: textField
        }

        PlaceholderText {
            id: placeholder
            x: textField.leftPadding
            y: textField.topPadding
            width: textField.width - textField.leftPadding - textField.rightPadding
            height: textField.height - textField.topPadding - textField.bottomPadding

            text: control.placeholderText
            font: textField.font
            color: control.palette.placeholderText
            visible: !textField.length && !textField.preeditText && (!textField.activeFocus || textField.horizontalAlignment !== Qt.AlignHCenter)
            verticalAlignment: textField.verticalAlignment
            elide: Text.ElideRight
            renderType: textField.renderType
        }
    }

    background: Rectangle {
        implicitWidth: 120
        implicitHeight: 24

        radius: 0
        color: control.enabled ? control.palette.base : control.palette.window
        border.width: 1
        border.color: !control.enabled ? Phantom.disabledOutline(control.palette)
                    : control.activeFocus ? Phantom.highlightedOutline(control.palette)
                                          : Phantom.outline(control.palette)

        Rectangle {
            x: !control.mirrored ? 1 : parent.width - width - 1
            y: 1
            visible: Boolean(control.searchIndicator.indicator && control.searchIndicator.indicator.visible)
            width: visible ? control.searchIndicator.indicator.width + 1 : 0
            height: parent.height - 2

            color: control.enabled
                   ? Phantom.buttonColor(control.palette, control.visualFocus, false, control.searchIndicator.hovered)
                   : Phantom.disabledButtonColor(control.palette)

            Rectangle {
                x: !control.mirrored ? parent.width - 1 : 0
                width: 1
                height: parent.height
                color: control.enabled ? Phantom.outline(control.palette)
                                       : Phantom.disabledOutline(control.palette)
            }
        }

        Rectangle {
            x: control.mirrored ? 1 : parent.width - width - 1
            y: 1
            visible: Boolean(control.clearIndicator.indicator && control.clearIndicator.indicator.visible)
            width: visible ? control.clearIndicator.indicator.width + 1 : 0
            height: parent.height - 2

            color: control.enabled
                   ? Phantom.buttonColor(control.palette, control.visualFocus, false, control.clearIndicator.hovered)
                   : Phantom.disabledButtonColor(control.palette)

            Rectangle {
                x: control.mirrored ? parent.width - 1 : 0
                width: 1
                height: parent.height
                color: control.enabled ? Phantom.outline(control.palette)
                                       : Phantom.disabledOutline(control.palette)
            }
        }
    }

    popup: T.Popup {
        y: control.height
        width: control.width
        height: control.Window.window
                ? Math.max(0, Math.min(contentItem.implicitHeight + 2, control.Window.height - topMargin - bottomMargin))
                : contentItem.implicitHeight + 2
        topMargin: 6
        bottomMargin: 6
        padding: 1
        palette: control.palette

        contentItem: ListView {
            clip: true
            implicitHeight: contentHeight
            model: control.delegateModel
            currentIndex: control.highlightedIndex
            highlightMoveDuration: 0

            T.ScrollIndicator.vertical: ScrollIndicator { }
        }

        background: Rectangle {
            color: control.popup.palette.base
            border.width: 1
            border.color: Phantom.outline(control.palette)
        }
    }
}
