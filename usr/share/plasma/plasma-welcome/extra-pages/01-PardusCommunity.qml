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
    id: page

    heading: i18ndc("pardus-plasma-welcome", "@title", "Pardus KDE Community")
    description: i18ndc("pardus-plasma-welcome", "@info",
        "Pardus KDE is a community-maintained edition of Pardus, built by volunteers and supported by people like you.")

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: Kirigami.Units.smallSpacing
        spacing: Kirigami.Units.smallSpacing

        Kirigami.Heading {
            Layout.fillWidth: true
            level: 3
            text: i18ndc("pardus-plasma-welcome", "@title", "Maintainers")
        }

        GridLayout {
            Layout.fillWidth: true
            columns: 3
            columnSpacing: Kirigami.Units.smallSpacing
            rowSpacing: Kirigami.Units.smallSpacing

            Repeater {
                model: ListModel {
                    ListElement { name: "Kerem Durgut"; handle: "KeremDurgut" }
                    ListElement { name: "Aliberk Sandıkçı"; handle: "asandikci" }
                    ListElement { name: "Edip Hazuri"; handle: "Vilez0" }
                    ListElement { name: "Fatih Altun"; handle: "fthaltun" }
                    ListElement { name: "Yunus Erdem Ergül"; handle: "qewer33" }
                    ListElement { name: "Yusuf Düzgün"; handle: "ysfduzgun" }
                }

                delegate: Kirigami.UrlButton {
                    Layout.fillWidth: true
                    externalLink: false
                    text: model.name
                    url: "https://github.com/" + model.handle
                }
            }
        }

        Kirigami.Heading {
            Layout.fillWidth: true
            Layout.topMargin: Kirigami.Units.smallSpacing
            level: 3
            text: i18ndc("pardus-plasma-welcome", "@title", "Support the project")
        }

        QQC2.Label {
            Layout.fillWidth: true
            wrapMode: Text.WordWrap
            text: i18ndc("pardus-plasma-welcome", "@info",
                "You can help by testing new builds, reporting bugs, improving translations, writing documentation, designing, and contributing code. If you would like to become a maintainer, open an issue or join the discussion on GitHub.")
        }

        GridLayout {
            Layout.fillWidth: true
            columns: 3
            columnSpacing: Kirigami.Units.smallSpacing

            Kirigami.UrlButton {
                Layout.fillWidth: true
                externalLink: false
                text: i18ndc("pardus-plasma-welcome", "@action:button", "GitHub repository")
                url: "https://github.com/pardusc/pardus-plasma-welcome"
            }

            Kirigami.UrlButton {
                Layout.fillWidth: true
                externalLink: false
                text: i18ndc("pardus-plasma-welcome", "@action:button", "Report an issue")
                url: "https://github.com/pardusc/pardus-plasma-welcome/issues"
            }

            Kirigami.UrlButton {
                Layout.fillWidth: true
                externalLink: false
                text: i18ndc("pardus-plasma-welcome", "@action:button", "Contributing guide")
                url: "https://github.com/pardusc/pardus-plasma-welcome/blob/master/CONTRIBUTING.md"
            }
        }

        Item {
            Layout.fillHeight: true
        }
    }
}
