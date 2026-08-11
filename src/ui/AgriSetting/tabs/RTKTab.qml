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
    readonly property int fontSmall: 13
    readonly property int fontMedium: 15
    readonly property int fontTitle: 19
    readonly property int paddingBase: 20
    readonly property int controlHeight: 44

    // ==========================================
    // Signals để backend/MAVLink kết nối sau
    // ==========================================
    signal rtkPositioningToggled(bool value)
    signal signalSourceSelected(string value)
    signal customNetworkEditRequested()
    signal rtkDiagnosticsRequested()

    // ==========================================
    // State cục bộ (mock UI)
    // ==========================================
    property bool rtkPositioningEnabled: true
    property string signalSource: "Custom Network RTK"
    property bool customNetworkExpanded: true

    // Thông tin cấu hình mạng RTK - placeholder, KHÔNG dùng dữ liệu thật
    property string ntripHost: "ntrip.example.com"
    property string ntripPort: "2101"
    property string ntripUser: "user"
    property string ntripPassword: "••••••••"
    property string mountPoint: "MOUNT_POINT"

    // Trạng thái Aircraft (dữ liệu telemetry - mock, sẽ bind thật sau)
    property string connectStatus: "Disconnected"
    property string orientation: "-"
    property string positioning: "-"
    property string latitude: "-"
    property string longitude: "-"
    property string altitude: "-"
    property string courseAngle: "-"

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

            // ================== 1. RTK Positioning ==================
            ToggleRow {
                Layout.fillWidth: true
                Layout.preferredHeight: root.controlHeight
                label: "RTK Positioning"
                checked: root.rtkPositioningEnabled
                onToggled: (value) => {
                    root.rtkPositioningEnabled = value
                    root.rtkPositioningToggled(value)
                }
            }

            // Toàn bộ phần dưới chỉ hiện khi RTK Positioning bật (đúng theo ảnh 2)
            ColumnLayout {
                Layout.fillWidth: true
                spacing: root.paddingBase
                visible: root.rtkPositioningEnabled

                // ================== 2. RTK Signal Source ==================
                RowLayout {
                    Layout.fillWidth: true
                    Text {
                        text: "RTK Signal Source"
                        font.pixelSize: root.fontMedium
                        font.bold: true
                        color: "#333333"
                        Layout.fillWidth: true
                    }
                    ComboBox {
                        Layout.preferredWidth: 220
                        Layout.preferredHeight: root.controlHeight
                        font.pixelSize: root.fontMedium
                        model: ["D-RTK 2 Mobile Station", "Custom Network RTK"]
                        currentIndex: model.indexOf(root.signalSource)
                        onActivated: (index) => {
                            root.signalSource = model[index]
                            root.signalSourceSelected(root.signalSource)
                        }
                    }
                }

                Text {
                    visible: root.signalSource === "Custom Network RTK"
                    text: "Make sure network connection is working"
                    font.pixelSize: root.fontSmall
                    color: "#999999"
                }

                // ================== 3. Custom Network RTK (thu gọn/mở rộng) ==================
                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 0
                    visible: root.signalSource === "Custom Network RTK"

                    MouseArea {
                        Layout.fillWidth: true
                        height: root.controlHeight
                        onClicked: root.customNetworkExpanded = !root.customNetworkExpanded

                        RowLayout {
                            anchors.fill: parent
                            Text {
                                text: "Custom Network RTK"
                                font.pixelSize: root.fontMedium
                                font.bold: true
                                color: "#333333"
                                Layout.fillWidth: true
                            }
                            Text {
                                text: "Configured"
                                font.pixelSize: root.fontMedium
                                color: "#666666"
                            }
                            Text {
                                text: root.customNetworkExpanded ? "\u2303" : "\u2304"
                                font.pixelSize: root.fontMedium
                                color: "#333333"
                            }
                        }
                    }

                    ColumnLayout {
                        Layout.fillWidth: true
                        spacing: 12
                        visible: root.customNetworkExpanded
                        Layout.topMargin: 8

                        RowLayout {
                            Layout.fillWidth: true
                            Text { text: "NTRIP Host"; font.pixelSize: root.fontMedium; color: "#333333"; Layout.fillWidth: true }
                            Text { text: root.ntripHost; font.pixelSize: root.fontMedium; color: "#333333" }
                        }
                        RowLayout {
                            Layout.fillWidth: true
                            Text { text: "Port"; font.pixelSize: root.fontMedium; color: "#333333"; Layout.fillWidth: true }
                            Text { text: root.ntripPort; font.pixelSize: root.fontMedium; color: "#333333" }
                        }
                        RowLayout {
                            Layout.fillWidth: true
                            Text { text: "User"; font.pixelSize: root.fontMedium; color: "#333333"; Layout.fillWidth: true }
                            Text { text: root.ntripUser; font.pixelSize: root.fontMedium; color: "#333333" }
                        }
                        RowLayout {
                            Layout.fillWidth: true
                            Text { text: "Password"; font.pixelSize: root.fontMedium; color: "#333333"; Layout.fillWidth: true }
                            Text { text: root.ntripPassword; font.pixelSize: root.fontMedium; color: "#333333" }
                        }
                        RowLayout {
                            Layout.fillWidth: true
                            Text { text: "Mount Point"; font.pixelSize: root.fontMedium; color: "#333333"; Layout.fillWidth: true }
                            Text { text: root.mountPoint; font.pixelSize: root.fontMedium; color: "#333333" }
                        }

                        Button {
                            text: "Edit"
                            Layout.fillWidth: true
                            Layout.preferredHeight: root.controlHeight
                            onClicked: root.customNetworkEditRequested()
                        }
                    }
                }

                // ================== 4. Aircraft (trạng thái RTK trên máy bay) ==================
                Rectangle {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 40
                    color: "#F5F5F5"
                    radius: 4

                    Text {
                        anchors.centerIn: parent
                        text: "Aircraft"
                        font.pixelSize: root.fontMedium
                        font.bold: true
                        color: "#333333"
                    }
                }

                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 12

                    RowLayout {
                        Layout.fillWidth: true
                        Text { text: "Connect"; font.pixelSize: root.fontMedium; color: "#333333"; Layout.fillWidth: true }
                        Text { text: root.connectStatus; font.pixelSize: root.fontMedium; color: "#666666" }
                    }
                    RowLayout {
                        Layout.fillWidth: true
                        Text { text: "Orientation"; font.pixelSize: root.fontMedium; color: "#333333"; Layout.fillWidth: true }
                        Text { text: root.orientation; font.pixelSize: root.fontMedium; color: "#666666" }
                    }
                    RowLayout {
                        Layout.fillWidth: true
                        Text { text: "Positioning"; font.pixelSize: root.fontMedium; color: "#333333"; Layout.fillWidth: true }
                        Text { text: root.positioning; font.pixelSize: root.fontMedium; color: "#666666" }
                    }
                    RowLayout {
                        Layout.fillWidth: true
                        Text { text: "Latitude"; font.pixelSize: root.fontMedium; color: "#333333"; Layout.fillWidth: true }
                        Text { text: root.latitude; font.pixelSize: root.fontMedium; color: "#666666" }
                    }
                    RowLayout {
                        Layout.fillWidth: true
                        Text { text: "Longitude"; font.pixelSize: root.fontMedium; color: "#333333"; Layout.fillWidth: true }
                        Text { text: root.longitude; font.pixelSize: root.fontMedium; color: "#666666" }
                    }
                    RowLayout {
                        Layout.fillWidth: true
                        Text { text: "Altitude"; font.pixelSize: root.fontMedium; color: "#333333"; Layout.fillWidth: true }
                        Text { text: root.altitude; font.pixelSize: root.fontMedium; color: "#666666" }
                    }
                    RowLayout {
                        Layout.fillWidth: true
                        Text { text: "Course Angle"; font.pixelSize: root.fontMedium; color: "#333333"; Layout.fillWidth: true }
                        Text { text: root.courseAngle; font.pixelSize: root.fontMedium; color: "#666666" }
                    }
                }

                // ================== 5. RTK Diagnostics ==================
                MouseArea {
                    Layout.fillWidth: true
                    height: root.controlHeight
                    onClicked: root.rtkDiagnosticsRequested()

                    RowLayout {
                        anchors.fill: parent
                        Text {
                            text: "RTK Diagnostics"
                            font.pixelSize: root.fontMedium
                            font.bold: true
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
            }

            Item { Layout.preferredHeight: 30 }
        }
    }
}