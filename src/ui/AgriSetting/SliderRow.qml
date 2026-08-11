import QtQuick 2.12
import QtQuick.Layouts 1.12
import QtQuick.Controls 2.12

ColumnLayout {
    id: root
    property string label: ""
    property string unit: ""
    property real from: 0
    property real to: 100
    property real value: 0
    signal valueChanged_(real val)

    Layout.fillWidth: true
    spacing: 4

    RowLayout {
        Layout.fillWidth: true
        Text {
            text: root.label
            font.pixelSize: 14
            color: "#333333"
            Layout.fillWidth: true
        }
        Text {
            text: slider.value.toFixed(0) + " " + root.unit
            font.pixelSize: 14
            color: "#1565C0"
            font.bold: true
        }
    }

    Slider {
        id: slider
        Layout.fillWidth: true
        from: root.from
        to: root.to
        value: root.value
        onMoved: root.valueChanged_(value)
    }
}