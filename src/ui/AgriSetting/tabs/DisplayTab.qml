import QtQuick 2.12
import QtQuick.Layouts 1.12
import QtQuick.Controls 2.12

Rectangle {
    id: root
    anchors.fill: parent
    color: "#FFFFFF"

    readonly property int fontSmall: 13
    readonly property int fontMedium: 15
    readonly property int fontTitle: 19
    readonly property int paddingBase: 20
    readonly property int controlHeight: 44

    // ============ Signals cho backend kết nối sau ============
    signal mapTypeSelected(string value)
    signal overlayHdMapUrlRequested()
    signal toggleChanged(string featureName, bool value)
    signal visualAidsChanged(var selectedList)

    // ============ State mock ============
    property string mapType: "Satellite"

    property bool rotateMap: false
    property bool past3DaysFlightPaths: true
    property bool showFieldsNearby: true
    property bool multitask: true
    property bool routeVisualization: true

    property bool horizonEnabled: true
    property bool orientationEnabled: true
    property bool gridEnabled: true

    property bool arAircraftShadow: true
    property bool arNavigation: true
    property bool arAssistWaypoints: true
    property bool highlightPeopleVehicles: false
    property bool obstacleHighlights: true

    property string mapStandardImage: "qrc:/qml/AgriSetting/icons/mapStandardImage.png"
    property string mapSatelliteImage: "qrc:/qml/AgriSetting/icons/mapSatelliteImage.png"
    property string routeVisualizationImage: "qrc:/qml/AgriSetting/icons/routeVisualizationImage.png"
    property string horizonImage: "qrc:/qml/AgriSetting/icons/Horizon.png"
    property string orientationImage: "qrc:/qml/AgriSetting/icons/Oprientation.png"
    property string gridImage: "qrc:/qml/AgriSetting/icons/Grid.png"
    property string arAircraftShadowImage: "qrc:/qml/AgriSetting/icons/arAircraftShadowImage.png"
    property string arNavigationImage: "qrc:/qml/AgriSetting/icons/arNavigationImage.png"
    property string arAssistWaypointsImage: "qrc:/qml/AgriSetting/icons/arAssistWaypointsImage.png"
    property string highlightPeopleVehiclesImage: "qrc:/qml/AgriSetting/icons/highlightPeopleVehiclesImage.png"
    property string obstacleHighlightsImage: "qrc:/qml/AgriSetting/icons/obstacleHighlightsImage.png"

    function toggleVisualAid(name, current) {
        if (name === "horizon") root.horizonEnabled = !current
        else if (name === "orientation") root.orientationEnabled = !current
        else if (name === "grid") root.gridEnabled = !current
        root.visualAidsChanged({
            horizon: root.horizonEnabled,
            orientation: root.orientationEnabled,
            grid: root.gridEnabled
        })
    }

    // Component dùng chung cho khối preview ảnh - tự động fallback về placeholder xám
    // nếu source rỗng hoặc ảnh chưa load được.
    component PreviewBox: Rectangle {
        property alias source: img.source
        property string fallbackText: "[ Preview ]"
        color: "#DDDDDD"
        radius: 4
        clip: true

        Image {
            id: img
            anchors.fill: parent
            fillMode: Image.PreserveAspectCrop
            visible: source !== "" && status === Image.Ready
        }
        Text {
            anchors.centerIn: parent
            visible: img.source === "" || img.status !== Image.Ready
            text: fallbackText
            font.pixelSize: 10
            color: "#888888"
        }
    }

    ScrollView {
        anchors.fill: parent
        contentWidth: availableWidth
        clip: true

        ColumnLayout {
            width: root.width
            spacing: root.paddingBase
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.leftMargin: root.paddingBase
            anchors.rightMargin: root.paddingBase
            anchors.topMargin: root.paddingBase

            // ================== 1. Map Type ==================
            Text { text: "Map Type"; font.pixelSize: root.fontTitle; font.bold: true; color: "#333333" }

            RowLayout {
                Layout.fillWidth: true
                spacing: 12

                // --- Standard ---
                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 6
                    Rectangle {
                        Layout.fillWidth: true
                        Layout.preferredHeight: 110
                        radius: 8
                        color: "#EDEDED"
                        border.color: root.mapType === "Standard" ? "#00A86B" : "#DDDDDD"
                        border.width: root.mapType === "Standard" ? 2 : 1

                        PreviewBox {
                            anchors.fill: parent
                            anchors.margins: 1
                            source: root.mapStandardImage
                            fallbackText: "[ Standard map preview ]"
                        }

                        // Dấu tick khi được chọn - dùng Rectangle riêng, KHÔNG dùng Text.background
                        Rectangle {
                            visible: root.mapType === "Standard"
                            width: 20; height: 20; radius: 4
                            color: "#00A86B"
                            anchors.top: parent.top
                            anchors.right: parent.right
                            anchors.margins: 6
                            Text {
                                anchors.centerIn: parent
                                text: "\u2713"
                                color: "white"
                                font.bold: true
                                font.pixelSize: 12
                            }
                        }

                        MouseArea {
                            anchors.fill: parent
                            onClicked: { root.mapType = "Standard"; root.mapTypeSelected("Standard") }
                        }
                    }
                    Text {
                        text: "Standard"
                        Layout.alignment: Qt.AlignHCenter
                        color: root.mapType === "Standard" ? "#00A86B" : "#333333"
                        font.pixelSize: root.fontMedium
                        font.bold: root.mapType === "Standard"
                    }
                }

                // --- Satellite ---
                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 6
                    Rectangle {
                        Layout.fillWidth: true
                        Layout.preferredHeight: 110
                        radius: 8
                        color: "#EDEDED"
                        border.color: root.mapType === "Satellite" ? "#00A86B" : "#DDDDDD"
                        border.width: root.mapType === "Satellite" ? 2 : 1

                        PreviewBox {
                            anchors.fill: parent
                            anchors.margins: 1
                            source: root.mapSatelliteImage
                            fallbackText: "[ Satellite map preview ]"
                        }

                        Rectangle {
                            visible: root.mapType === "Satellite"
                            width: 20; height: 20; radius: 4
                            color: "#00A86B"
                            anchors.top: parent.top
                            anchors.right: parent.right
                            anchors.margins: 6
                            Text {
                                anchors.centerIn: parent
                                text: "\u2713"
                                color: "white"
                                font.bold: true
                                font.pixelSize: 12
                            }
                        }

                        MouseArea {
                            anchors.fill: parent
                            onClicked: { root.mapType = "Satellite"; root.mapTypeSelected("Satellite") }
                        }
                    }
                    Text {
                        text: "Satellite"
                        Layout.alignment: Qt.AlignHCenter
                        color: root.mapType === "Satellite" ? "#00A86B" : "#333333"
                        font.pixelSize: root.fontMedium
                        font.bold: root.mapType === "Satellite"
                    }
                }
            }

            // ================== 2. Overlay HD Map ==================
            RowLayout {
                Layout.fillWidth: true
                Text {
                    text: "Overlay HD Map"
                    font.pixelSize: root.fontMedium
                    font.bold: true
                    color: "#00A86B"
                    Layout.fillWidth: true
                }
                MouseArea {
                    width: urlRow.implicitWidth
                    height: urlRow.implicitHeight
                    onClicked: root.overlayHdMapUrlRequested()
                    RowLayout {
                        id: urlRow
                        spacing: 4
                        Text { text: "URL Link"; font.pixelSize: root.fontMedium; color: "#00A86B" }
                        Text { text: "\uD83D\uDD17"; font.pixelSize: root.fontMedium; color: "#00A86B" }
                    }
                }
            }

            // ================== 3. Toggle đơn ==================
            ToggleRow {
                Layout.fillWidth: true
                Layout.preferredHeight: root.controlHeight
                label: "Rotate Map"
                checked: root.rotateMap
                onToggled: (v) => { root.rotateMap = v; root.toggleChanged("RotateMap", v) }
            }

            ToggleRow {
                Layout.fillWidth: true
                Layout.preferredHeight: root.controlHeight
                label: "Past 3 days flight paths"
                checked: root.past3DaysFlightPaths
                onToggled: (v) => { root.past3DaysFlightPaths = v; root.toggleChanged("Past3DaysFlightPaths", v) }
            }

            ToggleRow {
                Layout.fillWidth: true
                Layout.preferredHeight: root.controlHeight
                label: "Show Fields Nearby"
                checked: root.showFieldsNearby
                onToggled: (v) => { root.showFieldsNearby = v; root.toggleChanged("ShowFieldsNearby", v) }
            }

            ToggleRow {
                Layout.fillWidth: true
                Layout.preferredHeight: root.controlHeight
                label: "Multitask"
                checked: root.multitask
                onToggled: (v) => { root.multitask = v; root.toggleChanged("Multitask", v) }
            }

            // ================== 4. Route Visualization (M+) ==================
            ToggleRow {
                Layout.fillWidth: true
                Layout.preferredHeight: root.controlHeight
                label: "Route Visualization (M+)"
                checked: root.routeVisualization
                onToggled: (v) => { root.routeVisualization = v; root.toggleChanged("RouteVisualization", v) }
            }

            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 110
                visible: root.routeVisualization
                color: "#F8F9FA"
                radius: 8
                border.color: "#E0E0E0"

                RowLayout {
                    anchors.fill: parent
                    anchors.margins: 12
                    spacing: 12

                    Text {
                        Layout.fillWidth: true
                        wrapMode: Text.WordWrap
                        text: "When enabled and in M+ Route mode, visualized flight route will be displayed on both sides of aircraft based on set route spacing"
                        font.pixelSize: root.fontSmall
                        color: "#555555"
                    }

                    PreviewBox {
                        Layout.preferredWidth: 140
                        Layout.preferredHeight: 80
                        source: root.routeVisualizationImage
                    }
                }
            }

            // ================== 5. Visual Aids (chọn nhiều) ==================
            Text { text: "Visual Aids"; font.pixelSize: root.fontTitle; font.bold: true; color: "#333333" }

            RowLayout {
                Layout.fillWidth: true
                spacing: 12

                // --- Horizon ---
                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 6
                    Rectangle {
                        Layout.fillWidth: true
                        Layout.preferredHeight: 90
                        radius: 8
                        color: "#EDEDED"
                        border.color: root.horizonEnabled ? "#00A86B" : "#DDDDDD"
                        border.width: root.horizonEnabled ? 2 : 1
                        PreviewBox { anchors.fill: parent; anchors.margins: 1; source: root.horizonImage; fallbackText: "[ Horizon preview ]" }
                        MouseArea { anchors.fill: parent; onClicked: root.toggleVisualAid("horizon", root.horizonEnabled) }
                    }
                    Text { text: "Horizon"; Layout.alignment: Qt.AlignHCenter; color: root.horizonEnabled ? "#00A86B" : "#333333"; font.pixelSize: root.fontMedium; font.bold: root.horizonEnabled }
                }

                // --- Orientation ---
                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 6
                    Rectangle {
                        Layout.fillWidth: true
                        Layout.preferredHeight: 90
                        radius: 8
                        color: "#EDEDED"
                        border.color: root.orientationEnabled ? "#00A86B" : "#DDDDDD"
                        border.width: root.orientationEnabled ? 2 : 1
                        PreviewBox { anchors.fill: parent; anchors.margins: 1; source: root.orientationImage; fallbackText: "[ Orientation preview ]" }
                        MouseArea { anchors.fill: parent; onClicked: root.toggleVisualAid("orientation", root.orientationEnabled) }
                    }
                    Text { text: "Orientation"; Layout.alignment: Qt.AlignHCenter; color: root.orientationEnabled ? "#00A86B" : "#333333"; font.pixelSize: root.fontMedium; font.bold: root.orientationEnabled }
                }

                // --- Grid ---
                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 6
                    Rectangle {
                        Layout.fillWidth: true
                        Layout.preferredHeight: 90
                        radius: 8
                        color: "#EDEDED"
                        border.color: root.gridEnabled ? "#00A86B" : "#DDDDDD"
                        border.width: root.gridEnabled ? 2 : 1
                        PreviewBox { anchors.fill: parent; anchors.margins: 1; source: root.gridImage; fallbackText: "[ Grid preview ]" }
                        MouseArea { anchors.fill: parent; onClicked: root.toggleVisualAid("grid", root.gridEnabled) }
                    }
                    Text { text: "Grid"; Layout.alignment: Qt.AlignHCenter; color: root.gridEnabled ? "#00A86B" : "#333333"; font.pixelSize: root.fontMedium; font.bold: root.gridEnabled }
                }
            }

            // ================== 6. AR Features ==================
            Text { text: "AR Features"; font.pixelSize: root.fontTitle; font.bold: true; color: "#333333"; Layout.topMargin: 8 }

            // --- AR Aircraft Shadow ---
            ToggleRow {
                Layout.fillWidth: true
                Layout.preferredHeight: root.controlHeight
                label: "AR Aircraft Shadow"
                checked: root.arAircraftShadow
                onToggled: (v) => { root.arAircraftShadow = v; root.toggleChanged("ARAircraftShadow", v) }
            }
            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 90
                color: "#F8F9FA"
                radius: 8
                border.color: "#E0E0E0"
                RowLayout {
                    anchors.fill: parent
                    anchors.margins: 12
                    spacing: 12
                    Text {
                        Layout.fillWidth: true
                        wrapMode: Text.WordWrap
                        text: "Displays AR shadow of aircraft in camera view when aircraft is nearing ground"
                        font.pixelSize: root.fontSmall
                        color: "#555555"
                    }
                    PreviewBox { Layout.preferredWidth: 130; Layout.preferredHeight: 66; source: root.arAircraftShadowImage }
                }
            }

            // --- AR Navigation ---
            ToggleRow {
                Layout.fillWidth: true
                Layout.preferredHeight: root.controlHeight
                label: "AR Navigation"
                checked: root.arNavigation
                onToggled: (v) => { root.arNavigation = v; root.toggleChanged("ARNavigation", v) }
            }
            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 90
                color: "#F8F9FA"
                radius: 8
                border.color: "#E0E0E0"
                RowLayout {
                    anchors.fill: parent
                    anchors.margins: 12
                    spacing: 12
                    Text {
                        Layout.fillWidth: true
                        wrapMode: Text.WordWrap
                        text: "Display virtual bypass in camera view during bypassing"
                        font.pixelSize: root.fontSmall
                        color: "#555555"
                    }
                    PreviewBox { Layout.preferredWidth: 130; Layout.preferredHeight: 66; source: root.arNavigationImage }
                }
            }

            // --- AR Assist Waypoints ---
            ToggleRow {
                Layout.fillWidth: true
                Layout.preferredHeight: root.controlHeight
                label: "AR Assist Waypoints"
                checked: root.arAssistWaypoints
                onToggled: (v) => { root.arAssistWaypoints = v; root.toggleChanged("ARAssistWaypoints", v) }
            }
            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 90
                color: "#F8F9FA"
                radius: 8
                border.color: "#E0E0E0"
                RowLayout {
                    anchors.fill: parent
                    anchors.margins: 12
                    spacing: 12
                    Text {
                        Layout.fillWidth: true
                        wrapMode: Text.WordWrap
                        text: "When enabled, key waypoints during task operation will be displayed"
                        font.pixelSize: root.fontSmall
                        color: "#555555"
                    }
                    PreviewBox { Layout.preferredWidth: 130; Layout.preferredHeight: 66; source: root.arAssistWaypointsImage }
                }
            }

            // ================== 7. Highlight People & Vehicles ==================
            ToggleRow {
                Layout.fillWidth: true
                Layout.preferredHeight: root.controlHeight
                label: "Highlight People & Vehicles"
                checked: root.highlightPeopleVehicles
                onToggled: (v) => { root.highlightPeopleVehicles = v; root.toggleChanged("HighlightPeopleVehicles", v) }
            }
            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 90
                color: "#F8F9FA"
                radius: 8
                border.color: "#E0E0E0"
                RowLayout {
                    anchors.fill: parent
                    anchors.margins: 12
                    spacing: 12
                    Text {
                        Layout.fillWidth: true
                        wrapMode: Text.WordWrap
                        text: "When enabled, people, vehicles, and other obstacles detected by aircraft will be highlighted in camera view"
                        font.pixelSize: root.fontSmall
                        color: "#555555"
                    }
                    PreviewBox { Layout.preferredWidth: 130; Layout.preferredHeight: 66; source: root.highlightPeopleVehiclesImage }
                }
            }

            // ================== 8. Obstacle Highlights ==================
            ToggleRow {
                Layout.fillWidth: true
                Layout.preferredHeight: root.controlHeight
                label: "Obstacle Highlights"
                checked: root.obstacleHighlights
                onToggled: (v) => { root.obstacleHighlights = v; root.toggleChanged("ObstacleHighlights", v) }
            }
            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 90
                color: "#F8F9FA"
                radius: 8
                border.color: "#E0E0E0"
                RowLayout {
                    anchors.fill: parent
                    anchors.margins: 12
                    spacing: 12
                    Text {
                        Layout.fillWidth: true
                        wrapMode: Text.WordWrap
                        text: "When enabled, poles, power lines, and other obstacles detected by aircraft will be highlighted in camera view"
                        font.pixelSize: root.fontSmall
                        color: "#555555"
                    }
                    PreviewBox { Layout.preferredWidth: 130; Layout.preferredHeight: 66; source: root.obstacleHighlightsImage }
                }
            }

            Item { Layout.preferredHeight: 30 }
        }
    }
}
