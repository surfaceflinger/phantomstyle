# Phantom Qt Quick Controls style

This directory contains a Qt Quick Controls style that ports the Phantom look
to QML. It is based on Qt's Fusion style and keeps the original Qt license
headers on the derived files.

## Usage

Point `QML2_IMPORT_PATH` at this directory and select the style:

```sh
QML2_IMPORT_PATH=/path/to/phantomstyle/qqc2 \
QT_QUICK_CONTROLS_STYLE=Phantom \
qml qqc2/demo/Main.qml
```

The flake exposes the same files as `phantomstyle-qqc2`, installed under the
Qt QML prefix as `Phantom`.

## Coverage

Most standard Qt Quick Controls are implemented: buttons, check boxes, radio
buttons, switches, tabs, menus, combo boxes, spin boxes, sliders, progress
bars, scroll bars, text fields and delegates.

`BusyIndicator` and `Dial` are not reimplemented yet. They fall back to the
Fusion style through the `import QtQuick.Controls.Fusion auto` line in the
style's `qmldir`.

Kirigami-specific components are not part of Qt Quick Controls and are not
covered by this style. They use `Kirigami.Theme` and custom QML, so they need
to be themed through the KDE color scheme or application-specific QML.

## Demo

`demo/Main.qml` is a small manual test scene. It expects the style to be
available on the QML import path.
