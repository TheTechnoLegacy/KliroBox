# KliroBox

Re-creates the look of older Android system interfaces (status bar, notification panel, Quick Settings,
navigation bar, lock screen, Recents, volume panel) on a newer phone. It draws its own overlays through an
accessibility service.

## Themes

| Android version | Folder under `themes/` |
|---|---|
| 1.0-1.1 | `petitfour` |
| 1.5-1.6 | `cupcake` |
| 2.0-2.2 | `eclair` |
| 2.3 | `gingerbread` |
| 3.2 | `honeycomb` |
| 4.0 | `icecreamsandwich` |
| 4.1 | `icsmr` |
| 4.2-4.3 | `jellybean` |
| 4.4 | `keylimepie` |
| 5.1 | `lollipop` |

Not every theme has every part, and the themes are at different levels of completeness.

## Requirements

- Android 5.1 (API 22) or newer.
- The KliroBox accessibility service; notification access for the notification panel.
- Some features need one extra permission:
  `adb shell pm grant com.techno.technoui android.permission.WRITE_SECURE_SETTINGS`
- Root is optional (for example, Recents thumbnails). An LSPosed module entry is included for the system bar.

## Building

The app is maintained as an [apktool](https://apktool.org) project (apktool 2.9.3): `smali/` and `res/` are
what gets built.

```sh
tools/build.sh                         # unsigned APK in dist/
KEYSTORE=my.jks tools/build.sh         # aligned and signed
```

## Repository layout

```
AndroidManifest.xml  apktool.yml       apktool project
assets/  res/  smali/
java/                                  Java sources (not all classes have one)
tools/                                 build scripts, 5.1 panel porting pipeline, compile stubs
docs/ARCHITECTURE.md                   how the code is organised and edited
CHANGELOG.md                           development notes
```

## License

GNU General Public License v3, see [LICENSE](LICENSE). Parts taken from the Android Open Source Project are
under the Apache License 2.0, see [NOTICE](NOTICE).

Android is a trademark of Google LLC. This app is not affiliated with or endorsed by Google.
