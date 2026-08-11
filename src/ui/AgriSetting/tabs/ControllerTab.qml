import QtQuick 2.12
import QtQuick.Layouts 1.12
import QtQuick.Controls 2.12

Rectangle {
    id: root
    anchors.fill: parent   // QUAN TRỌNG: đảm bảo tab luôn chiếm hết không gian được cấp,
                            // không phụ thuộc nơi gọi có set kích thước hay không.
    color: "#FFFFFF"

    // ==========================================
    // Chuẩn hoá font & spacing - CHỈ CẦN SỬA Ở ĐÂY
    // để đổi kích cỡ toàn bộ tab thay vì sửa từng Text.
    // ==========================================
    readonly property int fontSmall: 13
    readonly property int fontMedium: 15
    readonly property int fontLarge: 17
    readonly property int fontTitle: 19

    readonly property int spacingBase: 20      // khoảng cách giữa các section
    readonly property int paddingBase: 20      // lề trong các khối
    readonly property int controlHeight: 44    // chiều cao chuẩn cho Button/ComboBox

    // ==========================================
    // State cục bộ / Properties
    // ==========================================
    property string stickMode: "Mode 2"
    property string l1Action: "Obstacle Avoidance"
    property string l2Action: "Spotlight Switch"
    property string l3Action: "Tilt Down/Recenter Gimbal"
    property string c3Action: "Map/FPV Switch"

    ScrollView {
        anchors.fill: parent
        contentWidth: availableWidth
        clip: true

        ColumnLayout {
            width: root.width
            spacing: root.spacingBase
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.leftMargin: root.paddingBase
            anchors.rightMargin: root.paddingBase
            anchors.topMargin: root.paddingBase

            // ==========================================
            // 1. STICK MODE SECTION
            // ==========================================
            SectionTitle { title: "Stick Mode"; font.pixelSize: root.fontTitle }

            SegmentedRow {
                Layout.fillWidth: true
                Layout.preferredHeight: root.controlHeight
                options: ["Mode 1", "Mode 2", "Mode 3"]
                currentValue: root.stickMode
                onSelected: (val) => root.stickMode = val
            }

            // Stick Visual Diagrams
            RowLayout {
                Layout.fillWidth: true
                spacing: root.paddingBase

                // Left Stick Box
                Rectangle {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 220
                    color: "#F8F9FA"
                    radius: 8
                    border.color: "#E0E0E0"

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: root.paddingBase

                        Text {
                            text: "Left Stick"
                            font.pixelSize: root.fontMedium
                            font.bold: true
                            color: "#333333"
                        }

                        Item {
                            Layout.fillWidth: true
                            Layout.fillHeight: true

                            Text { text: "▲\nAscend"; font.pixelSize: root.fontSmall; horizontalAlignment: Text.AlignHCenter; anchors.top: parent.top; anchors.horizontalCenter: parent.horizontalCenter; color: "#00A86B" }
                            Text { text: "▼\nDescend"; font.pixelSize: root.fontSmall; horizontalAlignment: Text.AlignHCenter; anchors.bottom: parent.bottom; anchors.horizontalCenter: parent.horizontalCenter; color: "#00A86B" }
                            Text { text: "◄ Yaw Left"; font.pixelSize: root.fontSmall; anchors.left: parent.left; anchors.verticalCenter: parent.verticalCenter; color: "#00A86B" }
                            Text { text: "Yaw Right ►"; font.pixelSize: root.fontSmall; anchors.right: parent.right; anchors.verticalCenter: parent.verticalCenter; color: "#00A86B" }

                            Rectangle {
                                width: 60; height: 60; radius: 30
                                color: "#E0E0E0"
                                anchors.centerIn: parent
                                Rectangle { width: 20; height: 20; radius: 10; color: "#757575"; anchors.centerIn: parent }
                            }
                        }
                    }
                }

                // Right Stick Box
                Rectangle {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 220
                    color: "#F8F9FA"
                    radius: 8
                    border.color: "#E0E0E0"

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: root.paddingBase

                        Text {
                            text: "Right Stick"
                            font.pixelSize: root.fontMedium
                            font.bold: true
                            color: "#333333"
                        }

                        Item {
                            Layout.fillWidth: true
                            Layout.fillHeight: true

                            Text { text: "▲\nForward"; font.pixelSize: root.fontSmall; horizontalAlignment: Text.AlignHCenter; anchors.top: parent.top; anchors.horizontalCenter: parent.horizontalCenter; color: "#00A86B" }
                            Text { text: "▼\nBackward"; font.pixelSize: root.fontSmall; horizontalAlignment: Text.AlignHCenter; anchors.bottom: parent.bottom; anchors.horizontalCenter: parent.horizontalCenter; color: "#00A86B" }
                            Text { text: "◄ Left"; font.pixelSize: root.fontSmall; anchors.left: parent.left; anchors.verticalCenter: parent.verticalCenter; color: "#00A86B" }
                            Text { text: "Right ►"; font.pixelSize: root.fontSmall; anchors.right: parent.right; anchors.verticalCenter: parent.verticalCenter; color: "#00A86B" }

                            Rectangle {
                                width: 60; height: 60; radius: 30
                                color: "#E0E0E0"
                                anchors.centerIn: parent
                                Rectangle { width: 20; height: 20; radius: 10; color: "#757575"; anchors.centerIn: parent }
                            }
                        }
                    }
                }
            }

            // ==========================================
            // 2. CALIBRATION SECTION
            // ==========================================
            RowLayout {
                Layout.fillWidth: true
                Layout.topMargin: 12

                SectionTitle { title: "Remote Controller Calibration"; font.pixelSize: root.fontTitle }

                Item { Layout.fillWidth: true }

                Button {
                    text: "Calibrate"
                    Layout.preferredWidth: 110
                    Layout.preferredHeight: root.controlHeight
                    background: Rectangle {
                        border.color: "#00A86B"
                        border.width: 1
                        radius: 4
                        color: parent.down ? "#E8F5E9" : "transparent"
                    }
                    contentItem: Text {
                        text: parent.text
                        font.bold: true
                        font.pixelSize: root.fontMedium
                        color: "#00A86B"
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }
                    onClicked: console.log("Calibrate clicked")
                }
            }

            // Calibration Display Panels
            RowLayout {
                Layout.fillWidth: true
                spacing: root.paddingBase

                // Left Dial & Stick
                Rectangle {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 170
                    color: "#F8F9FA"
                    radius: 8
                    border.color: "#E0E0E0"

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: root.paddingBase

                        RowLayout {
                            Layout.fillWidth: true
                            Text { text: "Left Dial"; font.pixelSize: root.fontMedium; font.bold: true; color: "#555" }
                            Item { Layout.fillWidth: true }
                            Text { text: "0%  ───  0%"; font.pixelSize: root.fontSmall; color: "#666" }
                        }

                        Item { Layout.fillHeight: true }

                        ColumnLayout {
                            Layout.alignment: Qt.AlignHCenter
                            Text { text: "Left Stick"; font.pixelSize: root.fontMedium; font.bold: true; color: "#555"; Layout.alignment: Qt.AlignHCenter }
                            Text { text: "0%"; font.pixelSize: root.fontSmall; Layout.alignment: Qt.AlignHCenter }
                            Text { text: "0%  ┼  0%"; font.pixelSize: root.fontSmall; Layout.alignment: Qt.AlignHCenter }
                            Text { text: "0%"; font.pixelSize: root.fontSmall; Layout.alignment: Qt.AlignHCenter }
                        }
                    }
                }

                // Right Dial & Stick
                Rectangle {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 170
                    color: "#F8F9FA"
                    radius: 8
                    border.color: "#E0E0E0"

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: root.paddingBase

                        RowLayout {
                            Layout.fillWidth: true
                            Text { text: "Right Dial"; font.pixelSize: root.fontMedium; font.bold: true; color: "#555" }
                            Item { Layout.fillWidth: true }
                            Text { text: "0%  ───  0%"; font.pixelSize: root.fontSmall; color: "#666" }
                        }

                        Item { Layout.fillHeight: true }

                        ColumnLayout {
                            Layout.alignment: Qt.AlignHCenter
                            Text { text: "Right Stick"; font.pixelSize: root.fontMedium; font.bold: true; color: "#555"; Layout.alignment: Qt.AlignHCenter }
                            Text { text: "0%"; font.pixelSize: root.fontSmall; Layout.alignment: Qt.AlignHCenter }
                            Text { text: "0%  ┼  0%"; font.pixelSize: root.fontSmall; Layout.alignment: Qt.AlignHCenter }
                            Text { text: "0%"; font.pixelSize: root.fontSmall; Layout.alignment: Qt.AlignHCenter }
                        }
                    }
                }
            }

            // ==========================================
            // 3. BUTTONS OVERVIEW & CUSTOM BUTTON
            // ==========================================
            SectionTitle { title: "Buttons Overview"; font.pixelSize: root.fontTitle }

            SectionTitle { title: "Custom Button"; font.pixelSize: root.fontMedium; Layout.topMargin: 8 }

            // Custom Button Mappings (L1, L2, L3, C3)
            ColumnLayout {
                Layout.fillWidth: true
                spacing: 14

                RowLayout {
                    Layout.fillWidth: true
                    Text { text: "L1"; font.pixelSize: root.fontMedium; font.bold: true; Layout.preferredWidth: 60 }
                    ComboBox {
                        Layout.fillWidth: true
                        Layout.preferredHeight: root.controlHeight
                        font.pixelSize: root.fontMedium
                        model: ["Obstacle Avoidance", "Spotlight Switch", "Undefined"]
                        currentIndex: model.indexOf(root.l1Action)
                        onActivated: (index) => root.l1Action = model[index]
                    }
                }

                RowLayout {
                    Layout.fillWidth: true
                    Text { text: "L2"; font.pixelSize: root.fontMedium; font.bold: true; Layout.preferredWidth: 60 }
                    ComboBox {
                        Layout.fillWidth: true
                        Layout.preferredHeight: root.controlHeight
                        font.pixelSize: root.fontMedium
                        model: ["Spotlight Switch", "Obstacle Avoidance", "Undefined"]
                        currentIndex: model.indexOf(root.l2Action)
                        onActivated: (index) => root.l2Action = model[index]
                    }
                }

                RowLayout {
                    Layout.fillWidth: true
                    Text { text: "L3"; font.pixelSize: root.fontMedium; font.bold: true; Layout.preferredWidth: 60 }
                    ComboBox {
                        Layout.fillWidth: true
                        Layout.preferredHeight: root.controlHeight
                        font.pixelSize: root.fontMedium
                        model: ["Tilt Down/Recenter Gimbal", "Spotlight Switch", "Undefined"]
                        currentIndex: model.indexOf(root.l3Action)
                        onActivated: (index) => root.l3Action = model[index]
                    }
                }

                RowLayout {
                    Layout.fillWidth: true
                    Text { text: "C3"; font.pixelSize: root.fontMedium; font.bold: true; Layout.preferredWidth: 60 }
                    ComboBox {
                        Layout.fillWidth: true
                        Layout.preferredHeight: root.controlHeight
                        font.pixelSize: root.fontMedium
                        model: ["Map/FPV Switch", "Undefined"]
                        currentIndex: model.indexOf(root.c3Action)
                        onActivated: (index) => root.c3Action = model[index]
                    }
                }
            }

            Item { Layout.preferredHeight: 30 } // Bottom padding
        }
    }
}