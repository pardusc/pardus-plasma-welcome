/*
 * SPDX-FileCopyrightText: 2026 Pardus KDE Community
 * SPDX-License-Identifier: GPL-3.0-or-later
 */

import QtQuick
import QtQuick.Controls as QQC2
import QtQuick.Layouts

import org.kde.kirigami as Kirigami
import org.kde.plasma.welcome

GenericPage {
    heading: i18ndc("pardus-plasma-welcome", "@title", "Pardus KDE Community")
    description: i18ndc("pardus-plasma-welcome", "@info",
        "Pardus KDE is a community-maintained edition of Pardus, built by volunteers and supported by people like you.")

    Kirigami.Icon {
        anchors.centerIn: parent
        width: Kirigami.Units.gridUnit * 24
        height: width
        source: "emblem-pardus"
        opacity: 0.05
        z: -100
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: Kirigami.Units.gridUnit
        spacing: Kirigami.Units.largeSpacing

        RowLayout {
            Layout.fillWidth: true
            spacing: Kirigami.Units.smallSpacing

            Kirigami.Icon {
                implicitWidth: Kirigami.Units.iconSizes.medium
                implicitHeight: implicitWidth
                source: "system-users"
            }

            Kirigami.Heading {
                Layout.fillWidth: true
                level: 2
                text: i18ndc("pardus-plasma-welcome", "@title", "Maintainers")
            }
        }

        GridLayout {
            Layout.fillWidth: true
            columns: 2
            columnSpacing: Kirigami.Units.smallSpacing
            rowSpacing: Kirigami.Units.smallSpacing

            Repeater {
                model: ListModel {
                    ListElement { name: "Kerem Durgut"; initials: "KD"; handle: "KeremDurgut" }
                    ListElement { name: "Aliberk Sandıkçı"; initials: "AS"; handle: "asandikci" }
                    ListElement { name: "Edip Hazuri"; initials: "EH"; handle: "Vilez0" }
                    ListElement { name: "Fatih Altun"; initials: "FA"; handle: "fthaltun" }
                    ListElement { name: "Yunus Erdem Ergül"; initials: "YE"; handle: "qewer33" }
                    ListElement { name: "Yusuf Düzgün"; initials: "YD"; handle: "ysfduzgun" }
                }

                delegate: Kirigami.AbstractCard {
                    Layout.fillWidth: true

                    contentItem: RowLayout {
                        spacing: Kirigami.Units.smallSpacing

                        Rectangle {
                            Layout.preferredWidth: Kirigami.Units.gridUnit * 2.2
                            Layout.preferredHeight: width
                            radius: width / 2
                            color: Kirigami.Theme.highlightColor

                            QQC2.Label {
                                anchors.centerIn: parent
                                text: model.initials
                                color: Kirigami.Theme.highlightedTextColor
                                font.bold: true
                                font.pixelSize: Kirigami.Units.gridUnit * 0.8
                            }
                        }

                        QQC2.Label {
                            Layout.fillWidth: true
                            text: model.name
                            font.bold: true
                            wrapMode: Text.WordWrap
                            maximumLineCount: 2
                            elide: Text.ElideRight
                        }
                    }

                    HoverHandler {
                        id: hoverHandler
                        cursorShape: Qt.PointingHandCursor
                    }

                    TapHandler {
                        onTapped: Qt.openUrlExternally("https://github.com/" + model.handle)
                    }

                    QQC2.ToolTip.visible: hoverHandler.hovered
                    QQC2.ToolTip.delay: Kirigami.Units.toolTipDelay
                    QQC2.ToolTip.text: i18ndc("pardus-plasma-welcome", "@info:tooltip", "Open GitHub profile")
                }
            }
        }

        Kirigami.AbstractCard {
            Layout.fillWidth: true

            contentItem: RowLayout {
                spacing: Kirigami.Units.smallSpacing

                Kirigami.Icon {
                    implicitWidth: Kirigami.Units.iconSizes.large
                    implicitHeight: implicitWidth
                    source: "get-hot-new-stuff"
                }

                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: Kirigami.Units.smallSpacing

                    QQC2.Label {
                        Layout.fillWidth: true
                        text: i18ndc("pardus-plasma-welcome", "@title", "Support the project")
                        font.bold: true
                    }

                    QQC2.Label {
                        Layout.fillWidth: true
                        wrapMode: Text.WordWrap
                        text: i18ndc("pardus-plasma-welcome", "@info",
                            "You can help by testing new builds, reporting bugs, improving translations, writing documentation, designing, and contributing code. If you would like to become a maintainer, open an issue or join the discussion on GitHub.")
                    }

                    Flow {
                        Layout.fillWidth: true
                        spacing: Kirigami.Units.smallSpacing

                        QQC2.Button {
                            text: i18ndc("pardus-plasma-welcome", "@action:button", "GitHub repository")
                            onClicked: Qt.openUrlExternally("https://github.com/pardusc/pardus-plasma-welcome")
                        }

                        QQC2.Button {
                            text: i18ndc("pardus-plasma-welcome", "@action:button", "Report an issue")
                            onClicked: Qt.openUrlExternally("https://github.com/pardusc/pardus-plasma-welcome/issues")
                        }

                        QQC2.Button {
                            text: i18ndc("pardus-plasma-welcome", "@action:button", "Contributing guide")
                            onClicked: Qt.openUrlExternally("https://github.com/pardusc/pardus-plasma-welcome/blob/master/CONTRIBUTING.md")
                        }
                    }
                }
            }
        }

        Item {
            Layout.fillHeight: true
        }
    }
}
