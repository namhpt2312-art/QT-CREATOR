import QtQuick 2.12
import QtQuick.Layouts 1.12
import QtQuick.Controls 2.12

RowLayout {
    id: root
    property string label: ""
    property bool checked: false
    signal toggled(bool value)

    Layout.fillWidth: true

    Text {
        text: root.label
        font.pixelSize: 14
        color: "#333333"
        Layout.fillWidth: true
        wrapMode: Text.WordWrap
    }

    Switch {
        checked: root.checked
        onToggled: root.toggled(checked)
    }
}