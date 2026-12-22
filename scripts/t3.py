"""Portable T3 preferences shared by sync and the public-file check."""

import re

SERVER = ".t3/userdata/settings.json"
CLIENT = ".t3/userdata/client-settings.json"
KEYS = ".t3/userdata/keybindings.json"
FILES = {SERVER, CLIENT, KEYS}

FIELDS = {
    SERVER: "defaultAppearance defaultTheme idleCompaction autoResumeLimitedThreads",
    CLIENT: """
        appearanceContrast boringSidebarEnabled boringSidebarMultilineRows chatWidth
        composerRichTextEnabled diffColorScheme diffFilesCollapsed diffIgnoreWhitespace
        diffLayout effortDisplay followUpBehavior fontFamilyCode fontFamilyComposer
        fontFamilySans fontFamilyTerminal fontSizeCode fontSizeInterface fontSizePrompt
        fontSizeTerminal fontSmoothing glassOpacity htmlPreviewWidth language
        mathRenderingEnabled panelAnimationDurationMs sendShortcut sharedPanelWidth
        showSkillsInSlashMenu sidebarProjectGroupingMode sidebarProjectSortOrder
        sidebarThreadGroupTint sidebarThreadSortOrder sidebarWorkingShelfEnabled
        threadDetailsUsageEnabled threadPopoutWindowsEnabled timestampFormat
        toolCallVisibility wordWrap
    """,
}


def portable(name, data):
    if name == KEYS:
        if not isinstance(data, list):
            raise ValueError("Expected T3 keyboard shortcuts")
        for item in data:
            if (
                not isinstance(item, dict)
                or item.keys() - {"key", "command", "when"}
                or not all(isinstance(value, str) for value in item.values())
                or not item.get("key")
                or not re.fullmatch(r"[a-zA-Z0-9._-]+", item.get("command", ""))
            ):
                raise ValueError("Unexpected T3 shortcut")
        return data

    if not isinstance(data, dict):
        raise ValueError("Expected T3 settings")

    saved = {
        key: data[key]
        for key in FIELDS[name].split()
        if type(data.get(key)) in (bool, int, float, str)
    }
    if name == SERVER:
        for key in (
            "defaultModelSelection",
            "fallbackModelSelection",
            "textGenerationModelSelection",
        ):
            model = data.get(key)
            if not isinstance(model, dict) or model.get("instanceId") not in (
                "codex",
                "opencode",
                "antigravity",
            ):
                continue
            if not isinstance(model.get("model"), str) or not re.fullmatch(
                r"[\w./:-]+", model["model"]
            ):
                continue
            selection = {"instanceId": model["instanceId"], "model": model["model"]}
            options = [
                {"id": option["id"], "value": option["value"]}
                for option in model.get("options", [])
                if isinstance(option, dict)
                and option.get("id") in ("variant", "reasoningEffort", "serviceTier")
                and isinstance(option.get("value"), str)
                and re.fullmatch(r"[\w:-]+", option["value"])
            ]
            if options:
                selection["options"] = options
            saved[key] = selection
    return saved
