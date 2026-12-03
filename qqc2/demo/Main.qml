import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ApplicationWindow {
    id: window
    visible: true
    width: 1000
    height: 760
    title: "Phantom QQC2"

    color: palette.window

    menuBar: MenuBar {
        Menu {
            title: "File"
            MenuItem { text: "New" }
            MenuItem { text: "Open" }
            MenuSeparator { }
            MenuItem { text: "Quit"; onTriggered: Qt.quit() }
        }
        Menu {
            title: "Edit"
            MenuItem { text: "Cut" }
            MenuItem { text: "Copy" }
            MenuItem { text: "Paste" }
        }
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 16
        spacing: 14

        Label {
            text: "Phantom Qt Quick Controls"
            font.pixelSize: 22
            font.bold: true
        }

        GroupBox {
            title: "Buttons and indicators"
            Layout.fillWidth: true

            ColumnLayout {
                anchors.fill: parent
                spacing: 8

                RowLayout {
                    spacing: 16

                    Button { text: "Normal" }
                    Button { text: "Default"; highlighted: true }
                    Button { text: "Disabled"; enabled: false }
                    CheckBox { text: "Checked"; checked: true }
                    CheckBox { text: "Tristate"; tristate: true; checkState: Qt.PartiallyChecked }
                    RadioButton { text: "Radio"; checked: true }
                    Switch { text: "Switch"; checked: true }
                }

                RowLayout {
                    spacing: 16

                    CheckBox { text: "Disabled check"; checked: true; enabled: false }
                    RadioButton { text: "Disabled radio"; checked: true; enabled: false }
                    Switch { text: "Disabled switch"; checked: true; enabled: false }
                }
            }
        }

        GroupBox {
            title: "Tabs and inputs"
            Layout.fillWidth: true

            ColumnLayout {
                anchors.fill: parent
                spacing: 10

                TabBar {
                    TabButton { text: "One" }
                    TabButton { text: "Two" }
                    TabButton { text: "Three" }
                }

                RowLayout {
                    spacing: 12
                    ComboBox {
                        model: ["Alpha", "Bravo", "Charlie", "Delta"]
                        currentIndex: 1
                    }
                    SpinBox { value: 40 }
                    TextField { placeholderText: "Text field"; Layout.preferredWidth: 220 }
                }

                Slider {
                    Layout.fillWidth: true
                    value: 0.4
                }

                ProgressBar {
                    Layout.fillWidth: true
                    value: 0.4
                }
            }
        }

        GroupBox {
            title: "Scrollable content"
            Layout.fillWidth: true
            Layout.fillHeight: true

            ScrollView {
                anchors.fill: parent
                clip: true

                TextArea {
                    text: Array.from({ length: 40 }, (_, i) => "Line " + (i + 1)).join("\n")
                    readOnly: true
                    wrapMode: TextArea.NoWrap
                }
            }
        }
    }
}
