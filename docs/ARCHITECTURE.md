# Architecture

## Packages (`com/techno/technoui/`, the same in `smali/` and `java/`)

- root: `UiAccessibilityService`, `UiNotificationListener`, `R`
- `main/`: main menu
- `settings/`: `interfaces/`, `customfont/`, `backup/`, `about/`
- `themes/<version>/`: the theme class and its helpers, plus one folder per feature (`statusbar`,
  `navigationbar`, `notification`, `quicksettings`, `recents`, `volume`, `systembar`, `lockscreen`,
  `glowpad`, `assist`) where the theme has it
- `themes/common/<feature>/`: code used by several versions

`themes/lollipop/panel/` is the AOSP 5.1.1 notification shade and Quick Settings, kept in its original layout.

## Editing

`smali/` is the source of truth: it is what gets built. Many classes exist only there. Where a class also has
a Java file in `java/`, compare the two before rebuilding, because some were edited in smali only.

To rebuild classes from Java (needs `ANDROID_JAR`, `D2J` (dex-tools) and apktool):

```sh
tools/buildjava.sh java/com/techno/technoui/settings/about/AboutActivity.java
tools/buildlock.sh        # lock screen, glow pad and assistant classes
```

This compiles against the current app and replaces the smali of those classes.

## 5.1 panel pipeline (`tools/p51/`)

Scripts that generate `themes/lollipop/panel` and the `p51_*` / `p51c_*` resources from AOSP 5.1.1 sources.
They expect to run from `/tmp/p51` with the AOSP trees in `/tmp/aosp51` and `/tmp/aosp51core`; adjust the paths
at the top of each script for another setup.

## Debugging

A failure while starting the 5.1 panel shows a red box with the cause chain; tapping closes it and the full
stack trace is on the clipboard.
