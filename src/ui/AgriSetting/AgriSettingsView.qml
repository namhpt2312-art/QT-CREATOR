import QtQuick 2.12
import QtQuick.Layouts 1.12
import QtQuick.Controls 2.12

Item {
    id: root
    anchors.fill: parent

    property int currentTabIndex: 0

    RowLayout {
        anchors.fill: parent
        spacing: 0

        Loader {
            id: sidebarLoader
            Layout.preferredWidth: 100
            Layout.fillHeight: true
            source: "qrc:/qml/AgriSettingsSidebar.qml"

            onLoaded: {
                item.currentIndex = Qt.binding(function() { return root.currentTabIndex })
                item.tabSelected.connect(function(index) { root.currentTabIndex = index })
            }
        }

        StackLayout {
            id: contentStack
            Layout.fillWidth: true
            Layout.fillHeight: true
            currentIndex: root.currentTabIndex

            Loader { source: "qrc:/qml/AgriSetting/FlyTab.qml" }
            Loader { source: "qrc:/qml/AgriSetting/SprayerTab.qml" }
            Loader { source: "qrc:/qml/AgriSetting/ControllerTab.qml" }
            Loader { source: "qrc:/qml/AgriSetting/RTKTab.qml" }
            Loader { source: "qrc:/qml/AgriSetting/BatteryTab.qml" }
            Loader { source: "qrc:/qml/AgriSetting/HDLiveviewTab.qml" }
            Loader { source: "qrc:/qml/AgriSetting/DisplayTab.qml" }
        }
    }
}