import QtQuick 2.12
import QtQuick.Layouts 1.12
import QtQuick.Controls 2.12

Rectangle {
    id: root
    anchors.fill: parent
    color: "#FFFFFF"

    // ==========================================
    // Chuẩn hoá font & spacing
    // ==========================================
    readonly property int fontMedium: 15
    readonly property int paddingBase: 20
    readonly property int controlHeight: 44

    // ==========================================
    // Signal để điều hướng sang màn hình con
    // ==========================================
    signal directTransmissionChannelRequested()

    ColumnLayout {
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.top: parent.top
        anchors.margins: root.paddingBase
        spacing: 0

        MouseArea {
            Layout.fillWidth: true
            height: root.controlHeight
            onClicked: root.directTransmissionChannelRequested()

            RowLayout {
                anchors.fill: parent
                Text {
                    text: "Direct Transmission Channel Settings"
                    font.pixelSize: root.fontMedium
                    color: "#333333"
                    Layout.fillWidth: true
                }
                Text {
                    text: "\u276F"
                    font.pixelSize: root.fontMedium
                    color: "#333333"
                }
            }
        }

        Rectangle {
            Layout.fillWidth: true
            height: 1
            color: "#E0E0E0"
        }
    }
}