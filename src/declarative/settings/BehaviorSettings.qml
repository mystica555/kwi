// SPDX-FileCopyrightText: 2026 Eike Hein <hein@kde.org>
// SPDX-License-Identifier: GPL-2.0-only OR GPL-3.0-only OR LicenseRef-KDE-Accepted-GPL

import QtQuick
import QtQuick.Layouts
import QtQuick.Controls as Controls
import org.kde.ki18n
import org.kde.kirigami.forms as Forms
import org.kde.kwi

SettingsPage {
    id: root

    required property AppSettings appSettings
    property bool showWindowSettings: true

    objectName: "behaviorSettings"
    title: KI18n.i18nc("@title:window", "Behavior")
    defaultsVisible: true
    defaultsEnabled: root.appSettings.canResetBehavior

    onRestoreDefaultsRequested: {
        root.appSettings.resetBehaviorDefaults();
        root.appSettings.save();
    }

    Forms.Form {
        Forms.FormGroup {
            title: KI18n.i18nc("@title:group", "Windows")
            visible: root.showWindowSettings

            Forms.FormEntry {
                title: KI18n.i18nc("@label:listbox", "When opened by other applications:")

                contentItem: Controls.ComboBox {
                    objectName: "openNewInstancesInTabsSetting"
                    Layout.fillWidth: true
                    Layout.minimumWidth: 0
                    enabled: !root.appSettings.isOpenNewInstancesInTabsImmutable
                    model: [KI18n.i18nc("@item:inlistbox", "Open a new window"), KI18n.i18nc("@item:inlistbox", "Open a new tab")]
                    currentIndex: root.appSettings.openNewInstancesInTabs ? 1 : 0

                    onActivated: index => {
                        root.appSettings.openNewInstancesInTabs = index === 1;
                        root.appSettings.save();
                    }
                }
            }

            Forms.FormEntry {
                contentItem: Controls.CheckBox {
                    objectName: "useCustomWindowSizeSetting"
                    Layout.fillWidth: true
                    text: KI18n.i18nc("@option:check", "Use custom size for new windows")
                    enabled: !root.appSettings.isUseCustomWindowSizeImmutable
                    checked: root.appSettings.useCustomWindowSize

                    onToggled: {
                        root.appSettings.useCustomWindowSize = checked;
                        root.appSettings.save();
                    }
                }
            }

            Forms.FormEntry {
                title: KI18n.i18nc("@label:spinbox", "Columns:")
                enabled: root.appSettings.useCustomWindowSize && !root.appSettings.isWindowColumnsImmutable

                contentItem: Controls.SpinBox {
                    objectName: "windowColumnsSetting"
                    editable: true
                    from: 2
                    to: 999
                    value: root.appSettings.windowColumns

                    onValueModified: {
                        root.appSettings.windowColumns = value;
                        root.appSettings.save();
                    }
                }
            }

            Forms.FormEntry {
                title: KI18n.i18nc("@label:spinbox", "Rows:")
                enabled: root.appSettings.useCustomWindowSize && !root.appSettings.isWindowRowsImmutable

                contentItem: Controls.SpinBox {
                    objectName: "windowRowsSetting"
                    editable: true
                    from: 1
                    to: 999
                    value: root.appSettings.windowRows

                    onValueModified: {
                        root.appSettings.windowRows = value;
                        root.appSettings.save();
                    }
                }
            }
        }

        Forms.FormGroup {
            title: KI18n.i18nc("@title:group", "Confirmations")

            Forms.FormEntry {
                contentItem: Controls.CheckBox {
                    Layout.fillWidth: true
                    objectName: "confirmCloseRunningSetting"
                    text: KI18n.i18nc("@option:check", "Confirm quit when a command is running")
                    enabled: !root.appSettings.isConfirmCloseRunningImmutable
                    checked: root.appSettings.confirmCloseRunning

                    onToggled: {
                        root.appSettings.confirmCloseRunning = checked;
                        root.appSettings.save();
                    }
                }
            }

            Forms.FormEntry {
                contentItem: Controls.CheckBox {
                    Layout.fillWidth: true
                    objectName: "confirmMultilinePasteSetting"
                    text: KI18n.i18nc("@option:check", "Confirm pasting multiple lines")
                    enabled: !root.appSettings.isConfirmMultilinePasteImmutable
                    checked: root.appSettings.confirmMultilinePaste

                    onToggled: {
                        root.appSettings.confirmMultilinePaste = checked;
                        root.appSettings.save();
                    }
                }
            }
        }

        Forms.FormGroup {
            title: KI18n.i18nc("@title:group", "Clipboard")

            Forms.FormEntry {
                subtitle: KI18n.i18nc("@info", "Middle-click paste also works with this option off.")

                contentItem: Controls.CheckBox {
                    Layout.fillWidth: true
                    objectName: "copyOnSelectSetting"
                    text: KI18n.i18nc("@option:check", "Copy mouse-selected text to clipboard")
                    enabled: !root.appSettings.isCopyOnSelectImmutable
                    checked: root.appSettings.copyOnSelect

                    onToggled: {
                        root.appSettings.copyOnSelect = checked;
                        root.appSettings.save();
                    }
                }
            }
        }

        Forms.FormGroup {
            title: KI18n.i18nc("@title:group", "Mouse Pointer")

            Forms.FormEntry {
                title: KI18n.i18nc("@label:listbox", "Pointer style:")
                subtitle: KI18n.i18nc("@info", "When app changes are allowed, mouse-tracking TUIs switch to an arrow and OSC 22 cursor requests are honored.")

                contentItem: Controls.ComboBox {
                    objectName: "mousePointerStyleSetting"
                    enabled: !root.appSettings.isMousePointerStyleImmutable
                    model: [
                        KI18n.i18nc("@item:inlistbox mouse pointer style", "I-beam (allow app changes)"),
                        KI18n.i18nc("@item:inlistbox mouse pointer style", "Arrow (allow app changes)"),
                        KI18n.i18nc("@item:inlistbox mouse pointer style", "Always I-beam (ignore app changes)"),
                        KI18n.i18nc("@item:inlistbox mouse pointer style", "Always arrow (ignore app changes)")
                    ]
                    currentIndex: root.appSettings.mousePointerStyle

                    onActivated: index => {
                        root.appSettings.mousePointerStyle = index;
                        root.appSettings.save();
                    }
                }
            }

            Forms.FormEntry {
                subtitle: KI18n.i18nc("@info", "Switches to an I-beam while dragging to select text, or immediately on click when holding Ctrl.")

                contentItem: Controls.CheckBox {
                    objectName: "useIBeamWhileSelectingSetting"
                    Layout.fillWidth: true
                    text: KI18n.i18nc("@option:check", "Use I-beam pointer while selecting text")
                    enabled: !root.appSettings.isUseIBeamWhileSelectingImmutable && root.appSettings.mousePointerStyle !== AppSettings.IBeamForced
                    checked: root.appSettings.useIBeamWhileSelecting

                    onToggled: {
                        root.appSettings.useIBeamWhileSelecting = checked;
                        root.appSettings.save();
                    }
                }
            }
        }

        Forms.FormGroup {
            title: KI18n.i18nc("@title:group", "Links")

            Forms.FormEntry {
                contentItem: Controls.CheckBox {
                    objectName: "requireCtrlForLinksSetting"
                    Layout.fillWidth: true
                    text: KI18n.i18nc("@option:check", "Require Ctrl when clicking links")
                    enabled: !root.appSettings.isRequireCtrlForLinksImmutable
                    checked: root.appSettings.requireCtrlForLinks

                    onToggled: {
                        root.appSettings.requireCtrlForLinks = checked;
                        root.appSettings.save();
                    }
                }
            }

            Forms.FormEntry {
                subtitle: KI18n.i18nc("@info", "Applies regardless of the selected mouse pointer style.")

                contentItem: Controls.CheckBox {
                    objectName: "linkHandCursorSetting"
                    Layout.fillWidth: true
                    text: KI18n.i18nc("@option:check", "Show hand pointer on links")
                    enabled: !root.appSettings.isLinkHandCursorImmutable
                    checked: root.appSettings.linkHandCursor

                    onToggled: {
                        root.appSettings.linkHandCursor = checked;
                        root.appSettings.save();
                    }
                }
            }

            Forms.FormEntry {
                title: KI18n.i18nc("@label:listbox", "Hand pointer trigger:")
                enabled: root.appSettings.linkHandCursor && !root.appSettings.isLinkHandCursorModeImmutable

                contentItem: Controls.ComboBox {
                    objectName: "linkHandCursorModeSetting"
                    model: [
                        KI18n.i18nc("@item:inlistbox link hand cursor trigger", "When holding Ctrl"),
                        KI18n.i18nc("@item:inlistbox link hand cursor trigger", "On hover")
                    ]
                    currentIndex: root.appSettings.linkHandCursorMode

                    onActivated: index => {
                        root.appSettings.linkHandCursorMode = index;
                        root.appSettings.save();
                    }
                }
            }
        }
    }
}
