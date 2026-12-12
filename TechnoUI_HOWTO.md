# TechnoUI – how it works and how to modify it

Source download (Google Drive): https://drive.google.com/file/d/1CEL8xkv010wAq1WucexZpCtnxORagKHP/view?usp=sharing

TechnoUI (`com.techno.technoui`) is an accessibility-service overlay that re-skins Android's status bar,
notification shade, quick settings (QS), navigation bar, volume panel and Recents to look like older Android
versions. This build is an **apktool-decoded smali project**, edited by hand. Nothing here has been verified on
a device by the author; test every build.

## 1. Layout of the source bundle
```
TechnoUI_source/
  smali/ res/ assets/ AndroidManifest.xml apktool.yml   <- the apktool project (what is actually built)
  java/{qs,rc,xp,ns}/                                    <- Java sources of the newer features (see 4)
  build_java.sh fix_smali.py build_apk.sh                <- helper scripts
```
Smali packages under `smali/com/techno/technoui/`:

| Package | Theme / purpose |
|---|---|
| `ics` | Android 4.0 |
| `jb` | 4.1–4.3 (pref `theme=android_41_43`) |
| `kk` | 4.4 (`android_44`) |
| `fy`, `gb` | 1.0–2.2, 2.3 |
| `l` | 5.1 (`android_51`) |
| `qs` | Quick-settings tile editor (new) |
| `rc` | Recents screen |
| `xp` | System-bar hiding (+ optional Xposed hook) |
| `ns` | Notification "style" card (long-press) |

Each theme has parallel classes (e.g. `JbQuickSettings`, `KkQuickSettings`, `LQuickSettings`, key buttons, panels).
Changes to a shared behaviour usually have to be repeated per theme package.

## 2. Build
From `scratchpad/work` (apktool 2.9.3 + uber-apk-signer in `../tools`):
```
./build_apk.sh 177 QsFix      # apktool b -> sign (debug key) -> ../TechnoUI_v177_QsFix.apk
```
Install over the previous build (same debug signature keeps settings).

## 3. How the app works (short)
- `UiAccessibilityService` draws overlay windows (status bar, panels, nav bar) and forwards events.
- Settings are `PreferenceActivity`s using `res/xml/*.xml`; values are in default SharedPreferences
  (`PreferenceManager.getDefaultSharedPreferences`). Useful keys: `theme`, `use_notification_panel`,
  `system_bar_method` (`root`/…), `recents_use`, `notif_style_direct`, `qs_tiles`, `qs_sys_icons`.
- Root is used via `su -c` for: `cmd statusbar send-disable-flag`, `cmd overlay fabricate`, `am force-stop`,
  `dumpsys activity`, and the notification-channel helper (`ns/RootCh` run through `app_process`).
- Navigation actions go through `jb/JbKeyButton` → `rc/Rc.perform` (Recents) / `performGlobalAction`.

### Feature map
- **Recents**: `rc/RcActivity` (Holo.Wallpaper theme so the wallpaper shows), `RcPanel` (UI, animations, swipe
  dismiss, long-press menu), `RcStore` (task list from `dumpsys`/usage stats, thumbnails from
  `/data/system_ce/0/snapshots`), `Rc` (entry points `perform`, `onEvent`).
- **System bar hiding**: `smali SysBar` → `xp/Flag.set(hide)` (serialized worker: send-disable-flag, colour
  overlays, icon blacklist). `xp/Hook` is an optional LSPosed/Vector module entry (`assets/xposed_init`).
- **Notification style card**: `ns/LongPress.track()` is fed from `ics/IcsSwipeHelper` touch handlers;
  `ns/NotifStyle` shows the Holo dialog; `ns/RootCh` changes channel importance as root.
- **Quick settings tiles (v176+)**: see 5.

## 4. Editing Java-side features (the dex2jar pipeline)
Java is easier than hand-writing smali. Workflow:
1. Edit `java/<module>/src/...`. Compile-only stubs live in `java/<module>/stub` (Xposed API,
   `UiNotificationListener`) and **must not be shipped** – delete them from `out/` before dexing.
2. `./build_java.sh <module>` → produces `<module>/sm` smali (needs `jt/android.jar`, dex-tools in `d2j/`;
   for API 26+ classes compile against `jt/api/android34.jar`).
3. Copy the resulting `com/techno/...` smali into `jbwork/smali/`.
4. **Always** check dex2jar quirks: `fix_smali.py` fixes `const/high16`; `.array-data 4` colour arrays come out
   as byte lists and must be rewritten as 4-byte ints by hand (RcPanel gradient: `0xe0000000`, `0x99000000`).
5. Register new activities in `AndroidManifest.xml`; new resources need entries in `res/values/public.xml`
   (hand-assigned ids) if Java refers to them by number.

## 5. Interface menu and Quick Settings tiles (v176–v181)
Settings tree: Main -> **Interface** (`qs/InterfaceActivity`, `res/xml/interface_preferences.xml`) ->
Notifications / System Bar / **Quick Settings** (`qs/QsMenuActivity`, `quicksettings_preferences.xml`; only on the
4.1–4.3 and 4.4 themes) / Recents (4.1–4.3 only). Quick Settings menu -> **Quick settings tiles**
(`qs/QsSettingsActivity`) and the "Use system icons" checkbox (`qs_sys_icons`).
To add another submenu: add a `<Preference>` with an `<intent targetClass=...>` to `interface_preferences.xml`
and register the activity in the manifest. Hand-assigned resource ids go in `res/values/public.xml`
(xml ids used so far: 0x7f03000a recents, 0x7f03000b interface, 0x7f03000c quicksettings).

**Tile editor** (`QsSettingsActivity`): a pixel-matched preview of the 4.1–4.4 panel (same numbers as
`JbQuickSettings.addTile/mkBasic`: tile height 110dp / 100dp landscape / 124dp if smallest width >= 380dp, 2dp
tile margins, grid margin -2dp, 32dp icon with 27dp top and 17dp bottom margin, 12sp upper-case #CCCCCC label,
tile colours #161616 / pressed #212121, "Me" tile = avatar with a 80% black label bar; same 3/6 per-row grid). If you
change the panel dimensions in smali, change `cp()`/`tile()` in the editor too. Tap a tile -> Move earlier / Move later / Remove; tap "+" -> pick a tile to add; overflow ->
Reset to default. Every change is saved at once to pref `qs_tiles` (comma list of enabled ids, in order).

**Live update**: `QsWatch` (SharedPreferences listener, created in the QuickSettings constructor and kept in the
field `qsw` because SharedPreferences holds listeners weakly) calls the public `rebuild()` of the panel via
reflection. `rebuild()` removes the rows, clears `imgs/txts` and runs `addRows()` + `refresh()`.

**Panel glue** (identical in `JbQuickSettings` and `KkQuickSettings`):
`addRows()` builds rows from `QsCfg.ids()` / `QsCfg.perRow()`; `label()`, `onTile()` and `refresh()->rExtra()`
delegate ids >= 11 to `QsExtra`; `setTile()` asks `QsCfg.icon()` for framework icons when `qs_sys_icons` is on.

**Tile ids**: 0 Me, 1 Brightness, 2 Settings, 3 Wi-Fi, 4 Mobile, 5 Auto Rotate, 6 Battery, 7 Airplane,
8 Bluetooth, 9 Alarm, 10 Location, 11 Flashlight, 12 Sound, 13 Do Not Disturb, 14 Screen timeout, 15 Hotspot,
16 NFC, 17 Mobile data, 18 Screenshot, 19 Lock screen, 20 Power menu.

**Extra tiles** (`QsExtra`): `label(id)`, `click(svc,id,closer)`, `apply(ctx,id,img,txt)` (state, text, icon).
Root (`su -c`) is used for DND (`cmd notification set_dnd`), mobile data (`svc data`) and screen timeout when
WRITE_SETTINGS is missing. Screenshot/Lock/Power use `performGlobalAction`. Icon order: bundled 4.3 drawable
(by name, e.g. `gv_ic_volume`, `jb_qs_signal_4g`) -> `Ico` (white Holo-style line icons drawn with Canvas) ->
framework drawable -> text glyph.

### Add a new tile (example id 21)
1. `QsCfg`: raise `COUNT`, append to `NAMES` and `ICONS` (`{}` if no framework icon); in `QsSettingsActivity`
   add a preview drawable name to `PREVIEW` if id < 11, otherwise `QsExtra.apply` is used automatically.
2. `QsExtra`: extend `label`, `click`, `apply`, the `ICO`/`GLYPH` arrays (they are indexed by `id-11`) and, if you
   want a drawn icon, a `case` in `Ico.draw` (48x48 coordinate space).
3. In both QuickSettings smali files change the loop limits and array sizes `0x15` (= 21) to `0x16`
   (`imgs/txts` size in the constructor, the `0x15` checks in `onTile` and `rExtra`).
4. Rebuild: `build_java.sh qs`, copy `qs/sm/**.smali` into `smali/`, `build_apk.sh`.
Smali tips: `.locals` must cover scratch registers, `invoke` takes max 5 registers, labels must be unique per
method, cross-package constructors must be public.

## 6. Known limitations / debugging
- Diagnostic toasts remain in builds (Root hide/overlay, Recents thumbnails, `Style:` toasts).
- A `VerifyError` toast on startup means a smali method fails verification; the toast names the class/method.
  (v176 had one: a copied `rLoc` pointed at `kk/JbQuickSettings`; fixed in v177.) dex2jar also prints int `.array-data` as bytes; `fix_smali.py` converts them.
- Android 15: `policy_control` is ignored; overlay fabricate accepts only int/bool/colour; status-bar colours
  can't be detected, so "dim for opaque-bar apps" isn't possible reliably.

## 7. Android 5.1 panel (`l/LQuickSettings.smali`)
Built from AOSP android-5.1.1_r1 SystemUI values: panel colour #263238, 8dp top/bottom padding, tile icon 28dp
(top offset 4+14dp), 12dp below icon, 12sp sans-serif-condensed label at 70% white (#B3FFFFFF), normal tile 105.6x88dp,
dual (Wi-Fi/Bluetooth) tile 134.4x112dp with 1dp #29FFFFFF divider and 8dp vertical label padding, rows overlap by 8dp,
horizontal gaps = (width - n*tileWidth)/(n+1). Reference files are the AOSP `QSPanel.java`, `QSTileView.java`,
`values/dimens.xml`, `values/colors.xml`. Compare these when something looks off.

### 5.1 panel fixes made against a real Android 5 screenshot (v183)
- Brightness: container has no vertical padding; the SeekBar has 16dp top/bottom and 20dp side padding (AOSP
  `status_bar_toggle_slider.xml`), so the block is 60dp high. The track is `qs/Track.java` (2dp, 30% white, teal
  `#80CBC4` progress drawn from the drawable level) because the old inset-layer hack rendered nothing.
- Row layout: only the first (dual-tile) row overlaps the next by 8dp; later rows follow at exactly 88dp.
- Labels: `Fonts.apply()` resets typefaces, so `qs/LFix.condense()` re-applies `sans-serif-condensed` afterwards.
- Dual tiles (Wi-Fi, Bluetooth) get the `l_qs_caret` vector as a compound drawable; Bluetooth is labelled "Bluetooth".
- Avatar `l_user_avatar.xml`: cyan `#00BCD4` disc with a white person.

### 4.4 tile icons (v184)
`res/drawable-*/kk_qs_*.png` are the white icons from CyanogenMod 11 (`cm-11.0`, `SystemUI/res/drawable-*/ic_qs_*.png`,
same names without the `kk_` prefix). CM11 has no battery tile icons, so `kk_qs_battery_*` were recoloured
(blue -> white, dark grey -> 30% white, charging bolt -> transparent cut-out). To refresh an icon, download the CM file for
each density and overwrite the same file name; no `public.xml` change is needed.

### Non-transparent system-bar dim (`SysBar.smali`, v185)
`SysBar.bg()` / `onGlobalLayout()` set the static `dim` (= pref `system_bar_transparent` is false). In dim mode `dimWalk`
puts a `LightingColorFilter(0xFFBFBFBF, 0)` (75% brightness = 25% dim) on every ImageView (except views tagged "noTint",
e.g. network arrows) and on TextView paints, and first normalises view alphas in (0.4,1) to 1.0, because the 4.4 bar
already uses 0.65/0.75 alphas which stacked with the filter and made icons far darker than 25%. Switching to transparent
clears the TextView paint filter, and the pref is re-read on every layout so toggling applies without rebuilding the bar.
`KkBatteryView` draws itself in `onDraw` (no drawable), so an ImageView colour filter does nothing; `dimWalk` gives it a
software/hardware layer (`setLayerType(2, paint-with-LightingColorFilter)`) and `walk` resets it to `LAYER_TYPE_NONE` when transparent.
- Mobile signal + connection-type icons (4.4 only): `ColorInd.apply()` is unchanged and shared by every theme. `KkSignalCluster`
  additionally calls `SysBar.kkInd()` right after it: ColorInd on -> views tagged `noTint` (bar tint skips them); off -> tag cleared and
  `SysBar.walk` re-applies the dim/white tint that `ColorInd` just cleared.
- Nav bar icons (4.4): `KkNavigationBar` tags itself `navTint`; `SysBar.onGlobalLayout` then calls `navTint()` which sets a
  `PorterDuffColorFilter(0xFFA2A2A2, SRC_IN)` on every ImageView after the normal walk. Change the colour in `navTint`.
- Pressed nav key (4.4): `KkKeyButton.setPressed()` calls `SysBar.pressTint()`: while pressed the colour filter is cleared (full white, no
  #A2A2A2 dim), on release `navTint()` restores the dim tint.
- Two-finger pull-down -> Quick Settings (4.1–4.4, `flipCheck()` in `JbNotificationPanel` / `KkNotificationPanel`, ported from AOSP
  `NotificationPanelView.onTouchEvent`): on ACTION_DOWN `okFlip = (expandedHeight == 0)`; on ACTION_POINTER_DOWN, if the pointers' Y
  spread is below the handle height the panel flips to settings (`immediate` when still smaller than the handle, animated otherwise).
  v190 removed an extra `expandedVisible` requirement that made the gesture fail when the second finger landed before the shade had
  started to open.


## 4.4 QS battery tile (v191)
`qs/QsBatt.java` is a Drawable port of AOSP 4.4.4 `BatteryMeterView` (22x32dp, 3dp padding, frame 40% white, red <=15%, white charging + bolt, `!` at <=4%). `KkQuickSettings.rBatt()` calls `QsBatt.apply(ctx, imgs[6], level, charging)` after `setTile`, so the PNG battery icons are replaced (skipped when 'framework icons' is on).

## v204 note
This bundle is the v202 project you supplied + v203 (QsBatt battery tile) + v204 (QsRoot public/exit-code/guards).
The Java in `java/qs` predates v202's QsRoot* classes (those exist only as smali: `smali/.../qs/QsRoot*.smali`).
Build: `java -jar apktool.jar (apktool 2.9.3, download separately) b . -o out.apk` then `java -jar uber-apk-signer.jar (download separately) -a out.apk`.

## Android 4.1 theme (v211)
Theme value `android_41` runs the JB classes (`jb/`) in 4.1 mode: `SysBar.v41(ctx)` is the switch, `SysBar.jb(str)` accepts both `android_41` and `android_41_43`.
4.1 differences (from AOSP 4.1.2 `status_bar_expanded*.xml`, `dimens`): `jb/Jb41.java` rebuilds the panel header (clock, date, rotation lock, settings button that opens Settings, spacer, clear-all), uses the 4.1 icon/header drawables (`v41_*`, ids 0x7f0203f0-fb), handle 32dp / underlap 18dp, no Quick Settings (two-finger flip disabled in `JbNotificationPanel.flipCheck`), panel always full height (`jbFull`). Rebuild with `build_java.sh v41`.

## Volume Panel (v221)
VolumePanel is now Java (`java/vp`, compile with stubs for IcsSettings/SysBar/GbVolume, never ship the stubs; VpSeek is in `java/xp`). Prefs: `use_volume_beep` (default true), `use_volume_more` (default false), `volume_default_stream` (auto|2|5|3|4: which stream the keys control).

## 4.1 tablet system bar (v224)
`jb/JbTab` (Java in `java/jt41`, compile with stubs for SysBar/JbNotificationPanel): active when theme = Android 4.1 and smallestScreenWidthDp >= 600. Nav keys 80dp at bottom-left (JbNavigationBar), status window bottom-right (width = screen - 240dp, reordered to [icons][clock][signal..battery] by `JbTab.arrange`), tap on it toggles the panel, panel window = 416dp on the right. Hooks: JbNavigationBar.isLandscape/btnW/midW/outerDp/tabW/windowParams, JbStatusBar.windowParams + ctor end, JbTheme.setWindowHidden + JbTheme$2, JbNotificationPanel ctor + params.x.

## Android 3.2 theme (v225) — package `hc`
Theme value `android_32` (UiAccessibilityService -> `hc/HcTheme`; `SysBar.jb`/`SysBar.v32`). Source: `java/hc` (compile against the stubs in `java/hc/stubs`, never ship stubs). Assets from AOSP tag android-3.2.4_r1 (github.com/aosp-mirror/platform_frameworks_base, sparse: packages/SystemUI, data/fonts): res `hc_*` (nav icons, selectors, status_bar_background), `assets/AndroidClock_Solid.ttf`. Resources are looked up by name (`getIdentifier`), no public ids.
Stage 1 = bar (HcNavBar 3x80dp keys + JbStatusBar re-skinned: solid clock font 40sp #525e79) and `JbTab.on` always true for 3.2. TODO: HC notification popup/settings popup, Recents panel, HC status icons.

## v226 – Android 3.2 system bars (stage 2)
- Real Honeycomb battery icons (hc_stat_sys_battery_*, level-list thresholds + charge animation) applied by HcTheme.hookBattery over the status bar's battery view.
- Notification panel width on 3.2 is 512dp (4.1 tablet stays 416dp) via JbTab.pw.
- Untested on a device. Still to do: HC signal/wifi icons, popups, ticker, Recents panel, lights-out dots.

## v227 – 3.2 phone mode
- Below 600dp the 3.2 theme no longer uses the tablet bar layout: top phone status bar (HC background, 16sp clock) and the normal pull-down panel. JbTab.on() now requires smallestWidth >= 600dp for both 3.2 and 4.1.
- Bar background is the exact SystemUI status_bar_background.9.png from android-3.2.4_r1; not yet compared against a real device. Untested.

## v228 – 3.2 phone clock
- Phone (<600dp) clock is bold white 14sp (system font) like the reference photo; tablet keeps the solid AndroidClock font. Signal/wifi icons still the existing ones. Untested.

## v229 – phone mode = Android 2.3 bars, app renamed LATBox
- HcTheme delegates to GbTheme when smallestWidth < 600dp (2.3 status icons, clock and nav bar). Tablet (>=600dp) keeps the 3.2 system bar.
- app_name is now LATBox (res/values/strings.xml). Package name unchanged. Untested.

## v230 – phone mode uses the Froyo (1.0-2.2) theme
- Reference photo is the Froyo bar (grey signal bars, funnel wifi, bolt battery). HcTheme now delegates to FyTheme below 600dp instead of GbTheme. Untested.

## v231 – HC phone mode with supplied icons
- Reverted the Froyo delegation (v230). Phone (<600dp) uses the Honeycomb phone bar again.
- Icons from hcphoneres.zip copied as hc_* into res/drawable-mdpi (battery levels/charge, signal cdma/evdo, etc.; hdpi battery removed). HcTheme.sigSwap swaps JbSignalCluster.SIG/SIG_FULL ids to hc_stat_sys_signal_N_cdma / evdo_N and restores them on detach. Wifi icons not supplied, unchanged. Untested.

## v232 – nav bar black, 2.3 system icons
- HcNavBar background is solid black.
- JbTab.m(id) remaps jb_* drawable ids to gb_* (2.3) while the 3.2 theme is attached (sGb); calls inserted after the const loads in JbStatusBar/JbSystemIcons/JbSignalCluster (alarm, bluetooth, ringer, gps, data type, flight mode). HcTheme.sigSwap also remaps WIFI/WIFI_ACT/MOBILE_ACT. Signal bars and battery stay the supplied hcphoneres icons. Untested.

## v233 – battery icon fix
- JbStatusBar registers its battery receiver in onAttachedToWindow (after HcTheme), so it overwrote the HC battery icon. HcTheme now applies the HC icon 300 ms after each battery broadcast. Untested.

## v234 – icon size/overlap, full-width black nav on phones
- HcTheme.fixIcons: status cluster/battery ImageViews use natural size (no FIT_XY) and the JB negative wifi margin is removed.
- Phone (<600dp): HcNavBar window is full width, black, keys share the width equally. Untested.

## v235 – status bar restored
- Removed HcTheme.fixIcons (v234): it collapsed the phone status bar (icons jumped left, clock/battery vanished). Nav full-width black stays. Untested.

## v236 – black nav icons
- HcNavBar keys use a black SRC_IN colour filter (user request). Remove the setColorFilter line in HcNavBar to undo. Untested.

## v237 – wifi overlap, safe version
- HcTheme.fixIcons now only sets FIT_CENTER on the signal-cluster icons and removes the negative wifi margin; no LayoutParams size changes (v234 changed them and collapsed the bar). Nav icons stay black (v236). Untested.

## v238 – volume panel: smooth expand, Android 5.1 style
- VolumePanel.animateExtra: the window is enlarged first and the extra rows animate (ValueAnimator) so the 4.x panel is no longer cut off when it grows/shrinks; fade-in on show.
- New pref volume_panel_style (ics|l51). l51: #384248 card, 3dp elevation, 48dp rows, 8dp padding, teal #80cbc4 2dp slider with circle thumb (VpSeek.setL51), top-slide in/out, divider #1fffffff. Zen-mode strip of the real 5.1 panel is not implemented. Untested.

## v239 – volume panel fade cut
- ViewPropertyAnimator runs withEndAction even when cancelled, so a key press during the fade-out removed the panel (visible cut). fadeOut/show now use a generation counter; re-showing a half-faded panel animates back to full instead of snapping. Untested.

## v240 – volume panel: no system window animation
- Likely cause of the flash at the end of the fade: the system plays its own window exit animation when the overlay is removed. params() now sets windowAnimations = android.R.style.Animation (empty) and remove() uses removeViewImmediate at alpha 0. Untested.

## v241 – Battery Style
- New pref battery_style (classic|circular|percent) in Status Bar settings. BatStyle (java/bs) adds a StyleView next to each theme status bar's own battery ImageView (hooked at the end of every *StatusBar constructor, found by reflection on field "battery"); Classic shows the theme's icon, Circular = CM 10.2-style ring (low <=15% red, charging animation), Percentage-only = "NN%" text.
- The old battery_text / battery_text_100 / battery_text_side checkboxes are kept in the XML (the settings activity still looks them up) but hidden with layout pref_hidden. They no longer have any UI. Untested.

## v242 – circular battery now follows CM 10.2 CircleBattery
- Ported from CyanogenMod/android_frameworks_base cm-10.2 statusbar/policy/CircleBattery.java: ring size = opaque height of the wifi icon, stroke = size/6.5 (grey track stroke/3.5), holo blue #0099cc arc, red below 15%, grey ring when status unknown, full ring when full, while charging the arc start rotates 3 deg every 50 ms. Percentage-only text is still our own. Untested.

## v243 – Classic with Percentage, Percentage-only uses the old text
- New style classic_percent. BatStyle.apply now drives the legacy prefs (battery_text, battery_text_side, battery_text_100) so the older themed percentage text is used: Classic with Percentage = icon + old text; Percentage-only = old text only (icon hidden) on 4.0/4.1/4.2-4.3 (themes with batTv), own text fallback on other themes. Untested.

## v244 – CM 11 circle for the 4.4 theme
- On the 4.4 theme (status bar class in .kk.) Circular is ported from CM cm-11.0 BatteryMeterView.CircleBatteryMeterDrawable: 16dp(+6.5/3) circle, stroke size/6.5, #66FFFFFF track, white arc (#FF3300 at <=15%), 70% black bolt while charging, rotating arc. Other themes keep the CM 10.2 ring. Untested.

## v245 – status bar dim
- 5.1 (LStatusBar): removed the 0.65 and 0.9 alpha on the status bar icons (now 1.0, white filter on notification icons kept). 4.4 (KkStatusBar): the 0.65 icon alpha is now 0.75 like the rest, so 4.4 has one uniform 25% dim. Untested.

## v246 – 5.1 never dimmed
- BatStyle.install on the 5.1 status bar (class in .l.) sweeps the view tree at start and again after 1.5 s: any view with 0<alpha<1 gets alpha 1 and any ImageView image alpha <255 gets 255 (alpha-0 hidden views are left alone). Catches dims the static code audit missed. Untested.

## v247 – 4.4 uniform dim
- BatStyle.install on the 4.4 status bar (.kk.): undim sweep, then a global-layout listener sets alpha 0.75 on every ImageView and on clock-row TextViews whose alpha is exactly 1 (so icons added later are dimmed too; views mid-animation are left alone). Untested.

## v248 – everything white on 4.4 and 5.1
- Removed the 4.4 uniform dim (v247) and the static 0.75 alphas in KkStatusBar (icons, battery, cluster, clock, notification icons); the undim sweep now runs for both 4.4 and 5.1. KkBatteryView track raised from #66FFFFFF to #99FFFFFF (it was the grey body in screenshots). Untested.

## v249 – icons white on 4.4/5.1
- Vector status icons (l_/kk_stat_sys_*.xml): the 30% "empty" fill #4dffffff etc. is now #b3ffffff (70%). PNG wifi/signal/data icons: alpha plateau 60-100 raised to 180. Grey PNGs (silent, flight mode, no SIM, roaming, wimax) recoloured pure white. Signal level is still readable but the dim look is much weaker. Untested.

## v250 – Android 5.1 theme rebuilt from AOSP 5.1 source
- The old `smali/.../l/` package and every `l_*` resource were deleted. New package `com.techno.technoui.l51`
  (Java in `java/l51/`, compiled with the dex2jar pipeline; baksmali output needs one fix: a `const-wide/high16`
  literal for `400.0` in `L51Ripple$1`). Resources are the original 5.1 SystemUI drawables copied by
  `copyres.py` with prefix `l51_` (status/signal/wifi/data icons, nav-bar icons).
- Ported 1:1 from `lollipop-mr1-release`: BatteryMeterView (L51Battery: 40% white frame, #f4511e <=15%, bolt, `!`
  <=5%), KeyButtonRipple (L51Ripple), navigation_bar.xml (L51NavBar), status_bar.xml / system_icons.xml /
  signal_cluster_view.xml (L51StatusBar, L51Signal), 14sp sans-serif-medium clock, 90% icon alpha
  (status_bar_icon_drawing_alpha).
- STAGE 1: notification shade, QS, heads-up and ticker are not yet re-done; tapping/pulling the status bar opens
  the system shade (GLOBAL_ACTION_NOTIFICATIONS). Untested on a device.

- v251: fixed nav-key crash (Rc.perform returns boolean; the stub had void -> NoSuchMethodError on tap).

## v252 – 5.1 stage 2: notification shade + quick settings (package l51)
- `L51Shade` (window added only while pulled/open; drag from the status bar, tap on the bar toggles; scrim tap /
  swipe up / Back closes): 60dp header #384248 with time (20sp), date (14sp), signal + battery, settings gear, user
  avatar; tap header = expand quick settings (header 116dp). Cards: #fafafa, 2dp radius, 64dp icon slot, 16sp/14sp text
  (#de000000/#8a000000), time, actions on the top card, tap = contentIntent, swipe = dismiss (UiNotificationListener.cancel),
  48dp dismiss-all button.
- `L51Qs`: system_primary_color #263238, brightness slider, 3 columns x 88dp tiles (Wi-Fi, mobile, Bluetooth,
  airplane, auto-rotate, location, flashlight) with the original 5.1 drawables.
- Cards are built from the notification extras (own 5.1 template), not from the app's RemoteViews.
- Compile note: baksmali writes `const-wide/high16 vN, 16505` for 400.0 (invalid); fix by `const-wide vN, <long>L`
  (done by the script in the build step). Untested on a device.

- v253: fixed theme start-up failure: ic_qs_default_user existed only in drawable-ldrtl-*; copied to default density dirs. Resource lookups and shade creation are now guarded.

## v254 – 5.1 QS + notification panel re-done from source
- L51Qs now ports QSPanel/QSTileView: brightness row, 10 tiles (wifi, bt, inversion, cell, airplane, rotation,
  flashlight, location, cast, hotspot), 3 columns, dual tiles (wifi/bt/cell) with divider + caret label and a 112dp x
  134dp first row, other cells 88dp x 106dp, labels sans-serif-condensed 12sp 70% white, ripple hotspot radius = 1.25 x icon.
- L51Shade header ported from status_bar_expanded_header.xml (RelativeLayout, 60dp / 116dp expanded, 4dp elevation,
  split clock 14sp->20sp, date, battery %, settings gear, avatar); QS container margin 8dp, 2dp radius, 2dp elevation;
  stack padding 8dp, card spacing 4dp, card elevation 4dp. Untested on a device.

## v255 – L51 notification panel/cards/animations
- New `l51/L51Card.java`: 5.1 ExpandableNotificationRow port (#fafafa 2dp card, 64dp collapsed, big text/inbox/big picture/actions templates, custom RemoteViews, drag/tap expand 360ms, SwipeHelper-style dismiss).
- `L51Shade`: removal reflow via LayoutTransition (360ms), dismiss-all cascade (180ms start, 140ms step -10, min 50), fast_out_slow_in panel fling, QS expand slide/fade 400ms.
- Approximate (not 1:1): panel is not manually laid out/clipped like NotificationPanelView; appear animation (464ms) and heads-up not implemented.

## v256 – L51 panel reveal
- `L51Shade.apply()`: panel clipped to expanded height E (progress*panelH); header, QS box and each card "ride" the pull edge (translationY=min(0,E-homeBottom)) until they reach their home positions (5.1 stack reveal).
- `setQsFraction(t)`: header height 60→116dp, clock scale 0.7→1, settings rotate/fade, QS box height/translation, all driven by one 400ms fast_out_slow_in animator.
- New notifications while open: 464ms appear animation.
- Approximate: no overscroll/stack-compression "pile" like StackScrollAlgorithm; no scroll-while-dragging.

## v257
- Fixed header date missing (v256 regression: date alpha=t). Now date_collapsed (EEE, MMM d) crossfades with date_expanded.

## v258 – fast-swipe fix
- New `smali/com/techno/technoui/FastSwipe.smali` (track/adjust): if a gesture's average vertical speed >=720px/s but the release velocity is < half of it (lift-off jitter => panel "dragged back"), the average is used instead.
- Hooked into FyNotificationPanel/GbNotificationPanel/IcsNotificationPanel.interceptTouchEvent (before performFling), JbPanelAnim.onTouch (used by the 3.2 Hc theme) and L51Theme pull listener.

## v259 – Android 2.3 notification panel (1:1 rewrite)
- Old `gb/GbNotificationPanel*` (a Holo-style panel with clock/date, quick settings, 65dp rows) removed; replaced by `g23/G23Panel.java` (see java/l51/com/.../g23), a port of Gingerbread SystemUI `StatusBarService` + `status_bar_expanded.xml`, `status_bar_latest_event(_content).xml`, `TrackingView/CloseDragHandle/ExpandedView/NotificationData/CarrierLabel`.
  - Title bar (title_bar_portrait, carrier label 22sp #dfdfdf, "Clear" btn_default_small), "Notifications"/"Ongoing"/"No notifications" shade headers (#282828, bold 14sp #969696), 65sp rows (64sp item + divider), #212121 tracking filler + status_bar_close_on handle, title_bar_shadow, windowshade physics (accel 2000, vel 200, reveal animation, performFling rules) scaled by density/1.5 (AOSP px constants are hdpi).
  - Rows use the app's RemoteViews contentView when present, else the 2.3 default content layout built from extras (small icon tinted with notification color / #555 because modern icons are white silhouettes).
  - Items sorted by `when` ascending like NotificationData.chooseIndex. No swipe-to-dismiss (not in 2.3), no quick settings.
- Resources imported from gingerbread-release with `python3 copyres23.py res <names>` (prefix g23_, keeps .9.png).
- GbTheme*.smali now reference `Lcom/techno/technoui/g23/G23Panel;`; pipe.sh builds both l51 and g23 packages.
- FastSwipe hook included (see v258).

## v260 - Android 2.3 status bar (g23/G23StatusBar.java)
Java port of Gingerbread StatusBarView/IconMerger/StatusBarIconView/Clock/DateView/Ticker + StatusBarPolicy icon logic.
Replaces gb/GbStatusBar*.smali. GbTheme refs point at g23/G23StatusBar. G23Panel calls G23StatusBar.panelVisible() for date/icon visibility.
Approximations: no wimax/tty/sync/nfc icons; GPS via GnssStatus (needs location permission); inet "fully" icons from NET_CAPABILITY_VALIDATED.

## v261 - 2.3 notification icons: 3dp inner padding, no per-icon number badges (deliberate deviation so modern glyphs look like 2.3-era ones).

## v262 - "Open notification panel by" (pref notif_open_mode: drag | tap, default drag)
g23/TapOpen.java: called first in interceptTouchEvent of Fy/Ics/Jb(Hc)/Kk panels (smali, +1 local) and G23Panel; L51Theme.pull checks TapOpen.tapMode().
In tap mode a quick tap (<500ms, small movement) on the status bar while the panel is closed calls panel.expand(); drags are ignored. Setting is in Interface > Notifications.

## v263 - Android 2.3 Recents (g23/G23Recents.java)
Port of RecentApplicationsDialog/Background/IconUtilities + recent_apps_dialog.xml in an overlay window (title "Recent", 2 rows x 4 icons, 75% black dim + recent_dialog_background gradient, glow on press, fade in/out).
Hooked at the top of rc/Rc.perform (action 3) when theme=android_23 and "Use Recents screen?" (recents_use) is on; Gb nav bar keys now go through Rc.perform. App list comes from RcStore.merged (reflection), not ActivityManager.getRecentTasks.

## v264 - Interface > Recents entry also shown for android_23 (G23Recents.showRecents hook in qs/InterfaceActivity).

## v265 - App renamed LegacyBox; G23Recents.hide(true) removes the window immediately after picking an app and hide() has a timed fallback removal.

## v266 - G23Recents: focusable window (FLAG_ALT_FOCUSABLE_IM) so hardware Back closes it; CLOSE_SYSTEM_DIALOGS receiver; panel expand blocked while Recents is up (DISABLE_EXPAND).

## v267 - G23Recents now hosts the content in a real android.app.Dialog (Theme_Dialog, NO_TITLE, transparent, type 2032, ALT_FOCUSABLE_IM, no dim), Back via onBackPressed.

## v268 - Recents also for android_10_22 (Froyo): froyo-release RecentApplicationsDialog/layout/theme verified identical to Gingerbread apart from the delayed icon cleanup. FyKeyButton now goes through Rc.perform.

## v269 - Recents style option (recents_style: 22 | 21) for the android_10_22 theme. 21 = Eclair/Donut RecentApplicationsDialog: 6 buttons 3+3 (87x88dp, btn_application_selector), panel_background floating dialog, dim, recent_enter/exit scale+alpha. Assets e20_*. (Donut only differs by FLAG_BLUR_BEHIND, a no-op today.)

## v270 - Android 3.2 theme rewritten (package h32)
Old hc/ smali (HcTheme, HcNavBar, HcKey) and hc_* drawables deleted; jb/* kept for 4.1+ themes.
New Java package com.techno.technoui.h32 (H32Theme, H32Bar, H32Panel, H32Recents, H32Status, H32R) written from
AOSP android-3.2.4_r1 SystemUI (TabletStatusBar, NotificationPanel, RecentAppsPanel, controllers). Art imported with
copyres32.py (h32_ prefix; sw600dp > xlarge > large > base). Phone adaptation: bar dims scaled by min(1,widthDp/640),
panels scaled to fit. pipe.sh now also packs the h32 package.

## v271 - Android 3.2 phone layout (< sw600dp)
In the 3.2 source, layouts below sw600dp are PhoneStatusBar (layout/status_bar*.xml), not the tablet system bar.
H32Theme now picks the phone UI when smallestScreenWidthDp < 600: H32PhoneBar (top bar, 16sp bold clock, status_bar_background),
H32PhonePanel (shade_header_background header w/ carrier + Clear, shade_handlebar, tiled TrackingPatternView, title_bar_portrait titles,
divider_horizontal_bright rows). Art imported with copyres32p.py (h32p_ prefix, base/hdpi/mdpi only). Logic is the Gingerbread
StatusBarService port (HC PhoneStatusBar differs only in art/layout + intruder alert). Nav keys: H32Bar in navOnly mode (the phone UI has none in source).

## v272 - 3.2 phone nav bar + shade closer to source
KeyButtonView behaviour (no haptic, touch-slop press area, click sound); phone nav keys keep real 80dp width. Shade: row/content uses the
core status_bar_item_background selector (not SystemUI's), EventContent.Title 18sp bold, Holo text colors, StatusBar.Title white.

## v273 – 4.4 (kk) status bar / nav bar fixes
- Transparent mode battery bolt: `SysBar.walk()` generic matrix forced every ImageView to white, whitening the charging bolt. For `KkBatteryView` the matrix now keeps RGB (PNG bolt is AOSP `batterymeter_bolt_color` #B2000000 = #4D4D4D over the fill) and only keeps alpha x1.4. Side effect: the bolt over the unfilled frame is a bit darker than AOSP because of that alpha boost; drop the boost for the battery if you want it exact (frame then becomes 40% instead of 56%).
- Non-transparent dim: `SysBar.dimWalk()` dimmed `KkBatteryView` twice (layer paint + ImageView colour filter = ~56%). It now only gets the layer paint; any stale colour filter is cleared.
- Panel scrim on the nav bar (transparent): the panel window excludes the nav bar, and `makeExpandedVisible()` re-adds it above the nav window, so extending it would dim the keys. Instead `KkNotificationPanel.updateExpandedViewPos` calls `KkNavigationBar.scrim(argb)` and `KkNavigationBar.dispatchDraw` draws that colour before its children (keys stay undimmed). `KkNavigationBar.cur` is set/cleared in onAttached/onDetachedFromWindow.
- Not changed: `walk()` resets `KkBatteryView` to LAYER_TYPE_NONE in transparent mode; AOSP BatteryMeterView uses LAYER_TYPE_SOFTWARE (only matters for the text-percentage mode). Untested on a device; assembles with apktool 2.9.3.

## v274 – Backup & Restore, menu reshuffle
New activity `bk.BackupActivity` (Java in java/bk; smali generated with the usual javac→d2j→baksmali route): Others > Backup & Restore exports all
prefs (typed JSON, prefs.json) plus files in filesDir (custom font) to a .zip through the system file picker (no storage permission) and restores them.
`Volume Panel` and `Low Battery Screen` moved from main_preferences "Others" into interface_preferences (Interface screen).

## v275 – Interface menu styled like the main menu
interface_preferences.xml entries now use layout settings_header_item + st_ic_* icons. Backup & Restore uses st_ic_backup (ic_settings_backup from AOSP android-4.4_r1 Settings).

## v276 – About page
`bk.AboutActivity` (Others > About), styled like 4.3 Settings "About phone": Status, Legal information, app name/package/version/build, Android version, model. Icon st_ic_about = ic_settings_about from AOSP 4.4 Settings. versionCode is now the build number.

## v277 – Restore from the older TechnoUI v1.5 backup
BackupActivity.restore() now sniffs the file: a zip = LegacyBox backup; JSON {"app":"TechnoUI","prefs":{k:{t,v}}} = backup from the earlier
com.techno.honeycombui v1.5 app (prefs file "honeycomb_ui"), translated by restoreLegacy(): battery_text, volume_beep→use_volume_beep,
ics_volume_panel→use_volume_panel(+style ics), volume_default_stream(int)→string, low_battery_warning→use_low_battery, notif_access→notif_open_mode,
block_native_shade→block_system_shade, fullscreen_detect→status/nav_bar_hide_fullscreen, status_bar_side_dp→status_bar_side_padding,
status_bar_extra_dp→status_bar_thickness (25+extra). Other old keys have no equivalent and are skipped; existing settings are not cleared.

## v278 – v1.5 backup: theme/style mapping
Old "Style" modes (GbStyle.current order) map to theme: sooner_mode(M3)/base_mode→android_10_22, svelte→android_44, butter→android_41_43, convergence→android_40, fallback→android_23, none→android_32 (Exclusive 3.0).
