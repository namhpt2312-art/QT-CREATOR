import QtQuick 2.12
import QtQuick.Layouts 1.12

RowLayout {
    id: root
    property var options: []
    property var labels: []   // optional, nếu khác options
    property string currentValue: ""
    signal selected(string value)

    spacing: 0
    Layout.fillWidth: true

    Repeater {
        model: root.options

        delegate: Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 44
            color: root.currentValue === modelData ? "#1565C0" : "#F5F5F5"
            border.color: "#DDDDDD"
            border.width: 1

            Text {
                anchors.centerIn: parent
                text: (root.labels.length > index) ? root.labels[index] : modelData
                color: root.currentValue === modelData ? "white" : "#333333"
                font.pixelSize: 13
            }

            MouseArea {
                anchors.fill: parent
                onClicked: root.selected(modelData)
            }
        }
    }
}