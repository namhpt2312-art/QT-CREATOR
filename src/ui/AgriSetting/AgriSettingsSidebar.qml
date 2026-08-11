import QtQuick 2.12
import QtQuick.Layouts 1.12

Rectangle {
    id: sidebar
    color: "#FFFFFF"
    border.color: "#E0E0E0"
    border.width: 1

    property int currentIndex: 0
    signal tabSelected(int index)

    readonly property var tabModel: [
        { name: "Fly",        icon: "qrc:/AgriSetting/icons/fly.svg" },
        { name: "Sprayer",    icon: "qrc:/AgriSetting/icons/sprayer.svg" },
        { name: "Controller", icon: "qrc:/AgriSetting/icons/controller.svg" },
        { name: "RTK",        icon: "qrc:/AgriSetting/icons/rtk.svg" },
        { name: "Battery",    icon: "qrc:/AgriSetting/icons/battery.svg" },
        { name: "HD",         icon: "qrc:/AgriSetting/icons/hd.svg" },
        { name: "Display",    icon: "qrc:/AgriSetting/icons/display.svg" }
    ]

    ColumnLayout {
        anchors.fill: parent
        anchors.topMargin: 20
        spacing: 4

        Repeater {
            model: sidebar.tabModel

            delegate: Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 64
                color: sidebar.currentIndex === index ? "#F0F0F0" : "transparent"

                ColumnLayout {
                    anchors.centerIn: parent
                    spacing: 4

                    Image {
                        source: modelData.icon
                        Layout.preferredWidth: 32
                        Layout.preferredHeight: 32
                        Layout.alignment: Qt.AlignHCenter
                        opacity: sidebar.currentIndex === index ? 1.0 : 0.7
                    }

                    Text {
                        text: modelData.name
                        color: sidebar.currentIndex === index ? "#000000" : "#555555"
                        font.pixelSize: 14
                        Layout.alignment: Qt.AlignHCenter
                    }
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: sidebar.tabSelected(index)
                }
            }
        }
    }
}