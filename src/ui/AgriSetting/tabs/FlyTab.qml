import QtQuick 2.12
import QtQuick.Layouts 1.12
import QtQuick.Controls 2.12

Rectangle {
    id: root
    color: "#FFFFFF"

    // Property lưu trạng thái
    property string selectedScenario: "Flatland"
    property bool obstacleAvoidance: false
    property string spotlightMode: "Auto"

    ScrollView {
        anchors.fill: parent
        contentWidth: availableWidth
        clip: true

        ColumnLayout {
            width: root.width
            spacing: 16
            anchors.margins: 16
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.leftMargin: 16
            anchors.rightMargin: 16
            anchors.topMargin: 12

            // ==========================================
            // 1. WARNING BANNER (Chưa kết nối máy bay)
            // ==========================================
            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 64
                color: "#FFF8E7"
                radius: 6

                RowLayout {
                    anchors.fill: parent
                    anchors.margins: 12
                    spacing: 12

                    // Icon Warning (!)
                    Rectangle {
                        width: 24; height: 24; radius: 12
                        color: "#FFA000"
                        Text {
                            text: "!"
                            color: "white"
                            font.bold: true
                            font.pixelSize: 14
                            anchors.centerIn: parent
                        }
                    }

                    // Text cảnh báo
                    Text {
                        Layout.fillWidth: true
                        text: "Aircraft not connected. Link to or power on Aircraft to continue"
                        font.pixelSize: 13
                        color: "#333333"
                        wrapMode: Text.WordWrap
                    }

                    // Nút Linking màu xanh
                    Rectangle {
                        width: 75; height: 32
                        color: "#00A86B"
                        radius: 4

                        Text {
                            text: "Linking"
                            color: "white"
                            font.bold: true
                            font.pixelSize: 13
                            anchors.centerIn: parent
                        }

                        MouseArea {
                            anchors.fill: parent
                            onClicked: console.log("Linking clicked")
                        }
                    }
                }
            }

            // ==========================================
            // 2. SCENARIO SECTION
            // ==========================================
            Text {
                text: "Scenario"
                font.pixelSize: 15
                font.bold: true
                color: "#222222"
            }

            // Segmented Button Choice (Flatland | Hill/Orchard | Above water)
            SegmentedRow {
                Layout.fillWidth: true
                options: ["Flatland", "Hill/Orchard", "Above water"]
                currentValue: root.selectedScenario
                onSelected: (val) => root.selectedScenario = val
            }

            // ==========================================
            // 3. MULTIDIRECTIONAL OBSTACLE AVOIDANCE
            // ==========================================
            RowLayout {
                Layout.fillWidth: true

                Text {
                    text: "Multidirectional Obstacle Avoidance"
                    font.pixelSize: 15
                    font.bold: true
                    color: "#222222"
                    Layout.fillWidth: true
                }

                Switch {
                    checked: root.obstacleAvoidance
                    onCheckedChanged: root.obstacleAvoidance = checked
                }
            }

            Text {
                Layout.fillWidth: true
                text: "When enabled, aircraft detects obstacles in horizontal directions within 105.0 ft and upward directions within 16.4 ft and brakes to prevent collisions. Downward sensing is used to aid terrain following and altitude stabilization. Sensing effectiveness may differ in different environments or depending on obstacle type and size"
                font.pixelSize: 11
                color: "#666666"
                wrapMode: Text.WordWrap
                lineHeight: 1.2
            }

            Rectangle { Layout.fillWidth: true; height: 1; color: "#EFEFEF" }

            // ==========================================
            // 4. NAVIGATION LIST ITEMS
            // ==========================================
            NavItem {
                title: "Departure & RTH Settings"
                onClicked: console.log("Open Departure & RTH Settings")
            }

            NavItem {
                title: "In-Task Settings"
                onClicked: console.log("Open In-Task Settings")
            }

            // ==========================================
            // 5. UPDATE HOME POINT SECTION
            // ==========================================
            Text {
                text: "Update Home Point"
                font.pixelSize: 15
                font.bold: true
                color: "#222222"
                Layout.topMargin: 4
            }

            RowLayout {
                Layout.fillWidth: true
                spacing: 12

                // Set Aircraft Location Button
                Rectangle {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 40
                    radius: 6
                    border.color: "#DCDCDC"
                    color: "transparent"

                    RowLayout {
                        anchors.centerIn: parent
                        spacing: 6
                        Text { text: "▲"; font.pixelSize: 12; color: "#757575" }
                        Text { text: "Set Aircraft Location"; font.pixelSize: 12; color: "#757575"; font.bold: true }
                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: console.log("Set Aircraft Location")
                    }
                }

                // Set Controller Location Button
                Rectangle {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 40
                    radius: 6
                    border.color: "#DCDCDC"
                    color: "transparent"

                    RowLayout {
                        anchors.centerIn: parent
                        spacing: 6
                        Text { text: "📻"; font.pixelSize: 12; color: "#757575" }
                        Text { text: "Set Controller Location"; font.pixelSize: 12; color: "#757575"; font.bold: true }
                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: console.log("Set Controller Location")
                    }
                }
            }

            // Sub-header category
            Text {
                text: "Other Settings"
                font.pixelSize: 12
                color: "#888888"
                Layout.topMargin: 8
            }

            // ==========================================
            // 6. SPOTLIGHT SECTION
            // ==========================================
            RowLayout {
                Layout.fillWidth: true

                Text {
                    text: "Spotlight"
                    font.pixelSize: 15
                    font.bold: true
                    color: "#222222"
                    Layout.fillWidth: true
                }

                SegmentedRow {
                    Layout.preferredWidth: 200
                    options: ["Auto", "Off", "On"]
                    currentValue: root.spotlightMode
                    onSelected: (val) => root.spotlightMode = val
                }
            }

            Text {
                Layout.fillWidth: true
                text: "Provides illumination for vision sensing and task operation at night"
                font.pixelSize: 11
                color: "#666666"
                wrapMode: Text.WordWrap
            }

            // ==========================================
            // 7. REMAINING NAVIGATION ITEMS
            // ==========================================
            NavItem {
                title: "Flight Optimization"
                onClicked: console.log("Open Flight Optimization")
            }

            NavItem {
                title: "Flight Protection"
                onClicked: console.log("Open Flight Protection")
            }

            NavItem {
                title: "Sensor Data Display & Calibration"
                onClicked: console.log("Open Sensor Data Display")
            }

            // ==========================================
            // 8. BOTTOM ACTION BUTTONS
            // ==========================================
            Item { Layout.preferredHeight: 12 }

            Text {
                text: "Linking"
                font.pixelSize: 16
                font.bold: true
                color: "#00A86B"
                Layout.alignment: Qt.AlignHCenter

                MouseArea {
                    anchors.fill: parent
                    onClicked: console.log("Linking action clicked")
                }
            }

            Item { Layout.preferredHeight: 8 }

            Text {
                text: "Restore Unfinished Task"
                font.pixelSize: 15
                font.bold: true
                color: "#A0D8B6" // Disabled green look
                Layout.alignment: Qt.AlignHCenter

                MouseArea {
                    anchors.fill: parent
                    onClicked: console.log("Restore Task clicked")
                }
            }

            Item { Layout.preferredHeight: 30 } // Space chân trang
        }
    }

    // Component phụ dùng chung cho item danh sách có mũi tên '>'
    component NavItem: Rectangle {
        property string title: ""
        signal clicked()

        Layout.fillWidth: true
        Layout.preferredHeight: 44
        color: "transparent"

        RowLayout {
            anchors.fill: parent

            Text {
                text: title
                font.pixelSize: 15
                font.bold: true
                color: "#222222"
                Layout.fillWidth: true
            }

            Text {
                text: "›"
                font.pixelSize: 22
                color: "#333333"
            }
        }

        Rectangle {
            anchors.bottom: parent.bottom
            anchors.left: parent.left
            anchors.right: parent.right
            height: 1
            color: "#F0F0F0"
        }

        MouseArea {
            anchors.fill: parent
            onClicked: parent.clicked()
        }
    }
}