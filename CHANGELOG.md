# Changelog

Development notes, oldest first. Entries before v399 use older class and folder names; `tools/mapping.json`
lists where classes moved.

## v406 — Android 1.0-2.2 status bar ported from AOSP
- Replaced the status bar with ports of the Android 2.2 system server classes: StatusBarView, IconMerger,
  StatusBarIcon, Ticker, TickerView, DateView and StatusBarPolicy.
- Original 2.2 icons (signal, roaming, data, Wi-Fi, battery, ringer, Bluetooth, GPS, alarm, "+N", background).
- Icon order and clock as in AOSP (alarm between battery and clock, 24-hour clock without a leading zero).
- Wi-Fi icon only when connected; count badge on notification icons; long date in the bar while the panel is open.
- Differences from AOSP: modern notification icons are tinted dark; LTE shows H (3G on 1.x); 1.0/1.1 use the
  same art (no AOSP source for them); sync, TTY, mute and speakerphone icons and the car-dock dimming are not included.
- Untested on a device.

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
- Lock screen: fixed unlocking sometimes doing nothing (a correct pattern stayed on screen). After screen off/on or leaving the lock screen briefly, the activity still on screen was no longer connected to the lock screen, so there was nothing to close.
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

## v279 - Low battery thresholds + sounds
- Gb-style dialogs (android_23 / android_10_22) no longer rely on the system BATTERY_LOW broadcast (fires ~20%); bk/LbSound.step uses AOSP thresholds: show at <=15% unplugged, dismiss when plugged or >=20%.
- Bundled AOSP sounds res/raw/lb_*.ogg; pref low_battery_sound_choice (auto/a22/a32/a40/a44/a51/system/none). Test button plays the sound too.

## v280 - Test the Dialog always plays the low battery sound (ignores system power-sounds toggle) via LbSound.force.

## v281 - Interface > Sounds
bk/SoundsActivity + bk/SoundFx: master switch, sound set (a23/a44/a51 AOSP effects in res/raw/snd_<set>_<event>.ogg), per-event off/default/custom file (copied to files/snd_<event>, included in backups). Events: tap (AccessibilityEvent VIEW_CLICKED, needs typeViewClicked in accessibility config), lock/unlock (SCREEN_OFF/USER_PRESENT), charger plug/unplug, screenshot (MediaStore observer, needs READ_EXTERNAL_STORAGE).

## v282 - fix: raw .ogg were stored deflated so openRawResourceFd threw (no sound). 'ogg' added to apktool.yml doNotCompress.

## v283 - Low Battery 'Android 3.x' style (build3: Honeycomb strings/padding/button order) + 4.4 notification cards rebuilt from AOSP templates
- LowBattery.build3 (pref low_battery_style=android_3x).
- kk/KkTpl.java (Java -> smali): notification_template_base/big_base/big_text/inbox/big_picture; low-priority bg; light-bold title; subText/progress/info/right icon rules; action list. Row gets expanded state; top card auto-expands (KkH.upd in RowLayout.onMeasure), pinch (KkPinch) toggles; RowLayout measures/lays out variable row heights through KkH.h/total.

## v284 - card title font reverted to plain sans-serif-light (no bold).

## v285
- Wi-Fi/signal icons (kk_stat_sys_*): hard alpha plateau replaced by a smooth remap (8 bluetooth/roaming icons left as is).
- KkAuto + SysBar.auto + pref `kk_auto_opaque` ("Auto-switch like KitKat", System Bar): status bar goes opaque unless the foreground activity theme sets windowTranslucentStatus/windowShowWallpaper, or it is home/lock screen.
- vp_scrubber_control_selector_holo: hovered state shows the ring thumb.
- KkQuickSettings brightness: setSplitTrack(false), padding no longer accumulates on reopen, scrim has no click sound (SoundFx ignores FrameLayout clicks from own package).
- KkQuickSettings overscroll mode set to NEVER (same as JbQuickSettings).

## v286
- App renamed LegacyBox -> KliroBox (app_name, About text, backup strings/filename, backup prefs, xposed description).

## v287
- JbQuickSettings brightness (4.2-4.3): setSplitTrack(false), padding no longer accumulates on reopen (uses background padding + 16dp), scrim has no click sound.

## v288 - Recents for Android 4.0, 4.4 and 5.1 (rc/RcStyle.java)
New class `rc/RcStyle` (java/rc/...; smali copied in; no new activity). Hooked first in `rc/Rc.perform` (action 3, "Use Recents screen?" on, theme android_40 / android_44 / android_51); other themes unchanged (4.1-4.3 still uses RcPanel/RcActivity). Hosted in a type-2032 Dialog like G23Recents (Back + CLOSE_SYSTEM_DIALOGS close it).
- 4.0 / 4.4 (`ListPanel`): SystemUI RecentsPanelView port - status_bar_recent_item geometry (88dp label, callout line, 164x145dp thumbnail, icon over thumbnail), status_bar_recents_background gradient (4.0 #e6000000->#c0000000, 4.4 #E0000000->#99000000), "No recent apps", first item slides in. Art: res `ics_recents_thumbnail_bg(.press)` / `kk_recents_thumbnail_bg(.press)` (AOSP 4.0.4_r2.1 / 4.4_r1). Swipe sideways = dismiss, long-press = Remove / App info.
- 5.1 (`Stack51`): TaskStackViewLayoutAlgorithm ported (log curve, StackPeekMinScale 0.8, stack padding 3.33% / 16dp, square task rect, initial scroll p-0.825), cards with 56dp header (app icon, title 16sp sans-serif-medium, dismiss X), header colour = app theme `colorPrimary` (fallback #e6e6e6, light/dark text by contrast), 2dp rounded corners + elevation 20-80dp, "Your recent screens appear here". Drag to scroll, fling, swipe or X to dismiss, tap card = open, tap background = close.
- Thumbnails (root only): item task ids come from `RcStore.fromRoot` (merged() items have taskId -1), then `scanSnaps/loadThumb`.
- Interface > Recents entry now also shown for android_40/44/51 (G23Recents.showRecents).

## v289 - NavFix (double nav bar)
`NavFix.watch(nav, wm)` is called after the nav bar addView in Jb/L51/Fy/Gb/Ics/Kk themes. On layout it compares the bar's on-screen edge with the real display edge (getRealMetrics) and, if the bar sits above it by 3..120dp (ROMs that inset type-2032 windows despite NO_LIMITS), shifts the window by that gap (max 3 tries). IcsSettings.navInset still handles API<=22.

## v290 - Android 5.1 heads-up + Test notification
- `l51/L51Heads.java` (smali copied in; hooked from `L51Theme.onNotificationPosted/Removed/detach`): port of HeadsUpNotificationView + PhoneStatusBar/BaseStatusBar heads-up from android-5.1.1_r38. Window 2032 at top, full width, content_holder padding 8dp + elevation 8dp, `L51Card` (expanded, system-expanded like 5.1) inside; separate non-touchable scrim window (heads_up_scrim 55000000->0, 250dp). Enter/exit: translate -50% <-> 0 with overshoot + alpha, 200 ms. Decay 10 s (reset on touch), 700 ms touch-sensitivity delay, vertical drag = snooze package 60 s (drag down also opens the shade), horizontal swipe = dismiss (cancels if clearable), tap = fire contentIntent. shouldInterrupt: (fullScreenIntent || importance>=HIGH [API24+: Ranking, else priority>=HIGH && (noisy||ticker)]) && heads-up not forbidden && screen on && not keyguard-locked && not snoozed; ONLY_ALERT_ONCE updates stay quiet; group summaries skipped. Pref `l51_heads_up` (default true).
- `NotifTest.java`: Notification settings > Test notification posts a HIGH-importance notification (channel `techno_test_notification`, BigText + one action) through NotificationManager; any theme's listener then shows it. `NotificationSettingsActivity$2` is the click listener.
- Android's own heads-up still shows on modern Android (it can't be switched off without root/secure-settings).

## v291 - System Bar settings crash
RcUi.sysBar removes system_bar_method/system_bar_transparent on themes other than 4.4/5.1, but the v285 pref kk_auto_opaque depends on system_bar_transparent -> "Dependency not found" crash when opening System Bar. It is now removed first (and only shown on the 4.4 theme).

## v292 - 4.1 tablet bar geometry
`JbTab.metrics` now uses getRealMetrics; new `JbTab.fit(view, isStatus)` (hooked in JbTheme after the nav and status addView) forces the two tablet windows to barH (48dp) tall, nav = 240dp bottom-left, status = screen-240dp bottom-right, flush with the real screen bottom (shifts y by any gap), so they form one continuous black bar. Cause of the screenshot (status box taller than the nav bar and not joining it) was not reproducible here.

## v293
"More" volume panel now follows CyanogenMod 9-11 VolumePanel: translucent (alpha 208) panel/divider/button until first touch, then 400ms accelerate to opaque; tapping a stream icon opens Sound settings; no ring/notification/voice sliders on non-phone devices; notification slider hidden while linked to ring (volume_link_notification). Active stream's duplicate hidden when expanded (as before). Source: java/vp/.../VolumePanel.java.

## v294
Volume panel (ICS/JB style) geometry matched to AOSP volume_adjust_item.xml / volume_adjust.xml: rows 80dip high with 8dip top/bottom margins, seekbar marginEnd 16dip even beside the divider, divider 32dip high top-aligned (16dip margin), more button top-aligned; expanded stream order ring, voice, media, notification, alarm (CM/AOSP STREAMS order). L51 style unchanged.

## v295
Volume panel height/row geometry reverted to the v293 layout (v294's 80dip rows made the panel too tall). The CM/AOSP stream order from v294 is kept.

## v296
Volume panel divider is 32dip high like AOSP volume_adjust.xml (centered in the row, panel height unchanged).

## v297
"More" volume panel follows CM expand(): instant (no height animation), tapping More shows the other sliders and hides the More button + divider; it collapses again the next time the panel is shown (CM has no collapse button).

## v298
Volume panel: translucent-start (alpha 208) disabled; panel background is opaque again (content behind was showing through).

## v299
ICS tablet: removed leftover debug toast ("children=.. shown=.. forcedH=..") from IcsNotificationPanel.tabRefresh; date in the tablet panel header is now laid out LEFT_OF the big clock (was overlapping it); ICS status window (tablet mode) now gets NavFix.watch too (it floated one bar-height above the real edge, looking like a duplicate status box); NavFix no longer treats bottom|right gravity as a side bar.

## v300
KitKat auto-opaque: the navigation bar now follows the auto-switch too (SysBar.sNav + autoNav). Before, only the status bar went solid black in normal apps while the nav bar kept its transparent gradient.

## v301
Volume panel now appears with the Android 5.1 theme (VolumePanel.onKey ignored android_51 before) and always uses the 5.1 panel style there. 5.1 panel geometry from AOSP 5.1.1 volume_panel*.xml: width 344dp, divider 1x32dp with 8dp side margins, colour 0xff384248, 3dp elevation.

## v302
5.1 volume panel closer to AOSP 5.1.1 VolumePanel: Material icons (res/drawable-*/l51v_*.png, rendered from AOSP vectors, loaded via getIdentifier), no More button, ring/notification icon toggles vibrate<->normal, divider + bell secondary icon on other streams with the SecondaryIconTransition (fade, slide, switch to notification slider; `forced` stream until the panel closes). NOT ported: ZenModePanel (needs system zen APIs), suppressor text, popup_enter_material window animation.

## v303
5.1 volume panel: suppressor text ("Muted by <app>", hidden INotificationManager.getEffectsSuppressor via reflection - returns nothing on Android versions that block it) and popup_enter/exit_material window animation (alpha only, decelerate_cubic 1.5, 150ms; no slide).

## v304
Volume Panel is split per theme group (1.0-2.2 / 2.3 / 3.2 / 4.0-4.4 / 5.1). Panels: 1.0-2.2 and 2.3 = GbVolume (own flag), 3.2 and 4.0-4.4 = ICS-style VolumePanel, 5.1 = Lollipop panel (now fixed by theme; the global "Panel style" pref is gone). Settings screen is trimmed per theme by VolumeUi.trim (java/vp/.../VolumeUi.java, called from VolumeSettingsActivity.onCreate): More button only on 4.0-4.4, beep/default-stream hidden for 1.0-2.3 (GbVolume ignores them), title shows the theme group.

## v305
New Interface > Lock Screen (LockScreenSettingsActivity, res/xml/lock_screen_preferences.xml; prefs use_lock_screen, lock_screen_style=android_42, lock_screen_wallpaper, lock_screen_shortcuts) with an Android 4.2-4.3 lock screen. Port of AOSP android-4.3_r2.1 keyguard: GlowPadView/PointCloud/Ease/Tweener/TargetDrawable from core/.../multiwaveview (java/kg/.../kg43, attributes replaced by code, hidden APIs removed) + `LockScreen` (status view: AndroidClock.ttf 75dp time, bold uppercase date, alarm line; glow pad: unlock / Search (ACTION_ASSIST) / Camera, marginBottom -60dp). Art res/drawable-*/kgv_*.png, selectors/arrays in res/values/kgv.xml. Started/stopped from UiAccessibilityService next to LowBattery. It is an accessibility overlay (type 2032) shown on SCREEN_ON while the keyguard is locked and removed on unlock/screen off: the real system lock screen (PIN/pattern, or its own swipe) still follows. NOT ported: lock widgets pager, camera widget page, security views, carrier/emergency area.

## v306
Lock screen visual pass against AOSP 4.3 layouts: date pattern = system_ui_date_pattern (icu_abbrev_wday_month_day_no_year, "TUE, DEC 15"), clock/date right margin 32dp (16dp status margin + 16dp pager padding), date line 16dp inset, carrier text + Emergency call button area (keyguard_emergency_carrier_area: 13dp, #bebebe, 48dp at bottom; emergency button only when the device is secure, art kgv_ic_lockscreen_emergencycall_*).

## v307
Lock screen fixes from the user's screenshot (clock cut off at top-left, no glow pad, black strip): (1) status area children used LinearLayout.LayoutParams(w,h,float) as if the 3rd arg were gravity -> now lp.gravity = RIGHT; (2) removed the -16dp clock top margin that pushed the time under the window top; (3) the kgv_* StateList selectors now have constantSize=true - without it the glow-pad handle/ring/targets had intrinsic size -1 (the hidden-API size loop of TargetDrawable.resizeDrawables was replaced by getIntrinsicWidth) so nothing was drawn; (4) after addView the window is moved to the wanted y if the system insets it.

## v308
Lock screen now matches the real Android 4.2 look (user reference screenshot): centered clock (bold hour + light minutes), centered bold uppercase date with full month, centered "Charging, N%" status line (battery), glow pad below. Source: `java/kg/.../kg43/LockScreen.java`.

## v309 - Low Battery per theme
Styles (pref low_battery_style): android_10_22 (1.0-2.2), android_23 (2.3), android_3x (3.2), android_4x (4.0-4.4), android_51 (5.1). New 5.1 style = java/lb LbHeads (Material light heads-up card from SystemUI PowerNotificationWarnings: "Battery is low" / "N% remaining" / "Turn on battery saver", ic_power_low tinted #f4511e, auto-hides after 6s); hooked in LowBattery.build()/params(). Auto warning sound follows style (a22/a22/a32/a40/a51) in LbSound.

## v310 - Low Battery bound to theme
- Style pref `low_battery_style` removed from the UI; style derives from `theme` (LbHeads.style): 10_22 / 23 / android_32 -> 3x / android_40..44 -> 4x / android_51. Warning sound "auto" likewise (LbHeads.autoSound: a22/a22/a32/a40/a44/a51).
- 3.2 and 4.0-4.4 now show the real framework Holo-dark AlertDialog (AlertDialog.THEME_HOLO_DARK, window type 2032) with battery_low.xml built in code per android-3.2.4_r1 / 4.x PowerUI (titles "Please connect charger" / "Connect charger"; 3.2 button order OK-first). A 1px dummy overlay keeps LowBattery's root/lvl lifecycle; LowBattery.dismiss() calls LbHeads.closeDialog(). Falls back to the old custom view if the dialog throws.
- 5.1 heads-up card rebuilt from HeadsUpNotificationView / notification_template_material_big_base (scrim #55000000, 8dp side padding, elevation 8dp, #fafafa card r=2dp, 64dp icon group, divider, uppercase action).

## v311 - Lock screen wallpaper
Real 4.2 KeyguardViewManager window has FLAG_SHOW_WALLPAPER and draws nothing itself (no dim; host scrim only for the bouncer). Overlay now sets 0x100000 and a transparent root (pref lock_screen_wallpaper). Fallback pref lock_screen_wallpaper_own draws the old static centre-cropped bitmap.

## v312 - folder / package rename (full names)
All short package and module names were replaced by full names (class names unchanged). Smali packages `com/techno/technoui/<pkg>` and the same packages in `java/<module>/com/techno/technoui/<pkg>`:

| old | new | | old | new |
|---|---|---|---|---|
| `fy` | `froyo` (1.0-2.2) | | `kg43` | `lockscreen` |
| `gb`, `g23` | `gingerbread` (2.3, merged) | | `l51` | `lollipop` (5.1) |
| `h32` | `honeycomb` (3.2) | | `ns` | `notificationstyle` |
| `ics` | `icecreamsandwich` (4.0) | | `qs` | `quicksettings` |
| `jb` | `jellybean` (4.1-4.3) | | `rc` | `recents` |
| `kk` | `kitkat` (4.4) | | `xp` | `systembar` |
| `bk` | `backup` (backup, about, sounds) | | | |

Java module folders under `java/`: `bk`->`backup`, `bs`->`batterystyle`, `hc`->`honeycomb`, `jt41`->`jellybeantablet41`, `kg`->`lockscreen`, `l51`->`lollipop`, `lb`->`lowbattery`, `ns`->`notificationstyle`, `qs`->`quicksettings`, `rc`->`recents`, `v41`->`jellybean41`, `vp`->`volumepanel`, `xp`->`systembar`. The Volume Panel smali (`VolumePanel*`, `VolumeUi`, `VpSeek`) stays in the root package because it uses package-private members of `SysBar`/settings classes.
Older notes above still use the old short names (read `qs/` as `quicksettings/`, `jb/` as `jellybean/`, ...). `BatStyle` now tests for `.kitkat.` instead of `.kk.` in the status-bar class name. `assets/xposed_init` is `com.techno.technoui.systembar.Hook`. Build scripts `build_java.sh`/`build_apk.sh` take module names from the table above.

## v313 - Lock screen animations (android-4.2.2_r1 anim/)
- Unlock/trigger/USER_PRESENT: `LockScreen.hideAnimated()` = `lock_screen_exit` (scale 1->1.10 accelerate_quint = AccelerateInterpolator(2.5) + alpha 1->0 accelerate_quad, 200ms config_shortAnimTime, pivot centre), then removeView. Screen off / stop remove instantly.
- Test button: `lock_screen_enter` (alpha 0->1, accelerate_cubic = AccelerateInterpolator(1.5), 220ms). Normal screen-on shows the lock screen instantly (as the real keyguard, which is already shown while the screen is off).
- Not possible from an overlay: `lock_screen_behind_enter` (fades the revealed app in after 200ms on black) and the wallpaper variants; they belong to the window behind.

## v314 - Lock screen wallpaper fix
FLAG_SHOW_WALLPAPER (v311) does not work for type-2032 accessibility overlays: the window was transparent and showed the app behind. Back to drawing the wallpaper (WallpaperManager drawable, centre-crop) in `Root.onDraw`; `LockScreen.sysWall()` now returns false and the "Draw wallpaper myself" pref was removed.

## v315 - Lock screen is an activity (Recents method)
The lock screen UI now runs in `lockscreen/LockActivity` (manifest: Theme.Holo.Wallpaper.NoTitleBar, singleInstance, excludeFromRecents, FLAG_SHOW_WHEN_LOCKED set in code) so the system draws the real/live wallpaper behind it, exactly like `RcActivity`. `LockScreen.show()` starts the activity; `hide()/hideAnimated()` call `LockActivity.close()`. The status bar and navigation bar stay visible (as on the real 4.2 keyguard). Leaving with Home while locked relaunches it (not in test mode). Wallpaper pref off = black background.

## v316 - Camera page (swipe)
`lockscreen/CameraPage` ports `CameraWidgetFrame` + the camera page of `KeyguardWidgetPager` (4.2.2): the status page and the camera page scroll horizontally (swipe left from the area above the glow pad; fling >600px/s or >50% snaps, 300ms). Preview = the camera app's keyguard widget layout (meta-data `com.android.keyguard.layout`, inflated with CONTEXT_RESTRICTED) or the generic dark 50% + camera glyph; scaled to fit the page (16dp side / 64dp bottom padding). After settling on the camera page for 650ms (or on tap) the preview grows to full screen in 250ms and the camera starts (`STILL_IMAGE_CAMERA_SECURE` when the device is secure and it resolves, else `STILL_IMAGE_CAMERA`); the lock screen then closes. Enabled by pref `lock_screen_shortcuts`.

## v317 - camera swipe fix, thin minutes
- Root returned false for ACTION_DOWN when nothing below consumed it, so it never received the MOVE events (swipe did nothing). `CameraPage.touch()` now consumes DOWN (when above the glow pad) and detects the swipe itself. The pager position is now signed: swipe left = camera from the right (real 4.2), swipe right = camera from the left.
- Clock minutes use `sans-serif-thin`.

## v318 - camera transition per CameraWidgetFrame
`CameraPage.transitionToCamera` now follows the source: a second full-screen preview (centre pivot) starts at scaleX = preview scale, scaleY = previewHeight/screenHeight, translationY = previewCentre - screenCentre and animates to identity in 250ms (default interpolator); the camera launches after the animation (no activity transition: ActivityOptions.makeCustomAnimation(0,0); SINGLE_TOP|CLEAR_TOP), recover() after 1000ms if the camera never took the screen, page reset when returning (LockActivity.onStart), non-secure: lock screen closes once the camera is in front, secure: it stays and resets. Touches below the page are ignored while the camera page is active.

## v319 - Lock screen widget pages
Pager order (as KeyguardWidgetPager): [widget pages] [status page] [camera page]; `CameraPage.prog` is now in [-nWidgets, 1] (swipe right = widgets, swipe left = camera, fling snaps to whole pages). Widgets use an `AppWidgetHost` (id 0x4c4b, `LockWidgets`); ids stored in pref `lock_widget_ids` (max 5). Because binding needs user consent (ACTION_APPWIDGET_BIND) and that dialog cannot show over the locked screen, widgets are chosen in Settings > Lock Screen > Choose widgets (`LockWidgetsActivity`: keyguard-category providers first, others below; handles bind + configure). Pref `lock_screen_widgets` turns the pages off. Each page: 16dp side padding, widget vertically centred.

## v320 - Lock screen widgets with root
- Pager padding/frames now follow `keyguard_widget_pager.xml` (25dp) + `KeyguardWidgetFrame` (8dp), bottom 64dp. Leftmost page = `keyguard_add_widget` slot (art `kgv_add_widget*` from 4.2.2) when fewer than 5 widgets; tap opens an in-lock picker (stand-in for the system ACTION_KEYGUARD_APPWIDGET_PICK).
- Root (pref `lock_screen_root`): `RootShell.bindWidget` runs `su 1000 -c "CLASSPATH=<apk> app_process /system/bin com.techno.technoui.lockscreen.RootBind <id> <component>"`; uid 1000 holds BIND_APPWIDGET so `IAppWidgetService.bindAppWidgetId("android", ...)` succeeds without the consent dialog. Used by the lock screen picker and by Settings > Choose widgets (falls back to the consent dialog). Widgets that need a configure activity can only be added from Settings.
- Non-secure keyguard + camera: `su -c "wm dismiss-keyguard"` (Android 8+) stands in for `dismissKeyguardOnNextActivity`.
- Adding a widget recreates `LockActivity` (flag `recreating`) and focuses the new page.

## v321
- Widget picker now follows 4.2.2 KeyguardAppWidgetPickActivity: 1-column grid of `appwidget_item_bg` cards (preview 140x80dp + 18sp label, 16dp padding, 2dp margins, 6dp side padding, max width 800dp), keyguard-category widgets only, sorted by label, drawn over the live wallpaper. It is an in-lock overlay (a separate activity would stop the noHistory LockActivity).
- CameraPage.overscroll(): edge page rotates up to 30 degrees (camera distance 10000dp) when dragged past the first/last page.
- New res: kgv_appwidget_item_bg(.xml, _normal/_pressed .9.png in mdpi/hdpi/xhdpi).

## v322
- Long-press (600ms) on the status/widget page zooms the pager out (250ms, scale 0.5, page spacing 0.6) with outlined page frames, a "Remove" target at the top and the lock icon at the bottom (as the 4.2 reordering mode). Drag a widget page up onto Remove to delete it; swipe sideways to page; tap a neighbour to centre it; tap the centre page / lock icon or press Back to leave.
- Widget pages carry their appwidget id as view tag (LockScreen.Root); CameraPage.editTouch/enterEdit/exitEdit/removeCurrent.

## v323
- Widget reordering/removal now follows PagedView/KeyguardWidgetPager of 4.2.2: it is one continuous gesture. Long press (600ms) zooms the pager to mMinScale 0.5 (250ms); the page follows the finger; hovering over the Remove target tints it red (0x99FF0000) and releasing there deletes it; hovering 300ms at the side 10% swaps it with its neighbour (order saved); releasing elsewhere drops it (200ms) and zooms back in (250ms). Outline alpha 0.6, add slot/camera fade out while reordering. Clock page is not movable/removable (it is not a widget here).
- Not ported: fling-to-delete.

## v324
- Remove drop target is now keyguard_widget_remove_drop_target 1:1: TextView, padding 30dp/60dp, real kg_widget_delete_drop_target art (res kgv_widget_delete_drop_target), 13sp white with 1px shadow, gravity top|center_horizontal.
- Audit vs 4.2.2 keyguard layouts: status clock/date stay centered per the user's reference screenshot (v308); the source layouts put them right-aligned (kg_status_clock_font_size 75dp, date 15dp, line 13dp, margin 16dp).

## v325
- Wallpaper dimmed (0x66000000 over the wallpaper). 
- Widget frames: real kg_widget_bg_padded (res kgv_widget_bg_padded.9.png) fades in (100ms, alpha 0.6) while paging/dragging and out (375ms) when it settles; same art in reorder mode.
- Long-press reorder only starts on a widget page, inside the frame area (not on the clock page, margins or glow pad).
- GlowPad shows only the unlock handle (no search/camera targets); camera stays the swipe page.

## v326 - lock screen remade on the real 4.2.2 pager
- The AOSP android-4.2.2_r1 sources PagedView, KeyguardWidgetPager, KeyguardWidgetFrame, ChallengeLayout are now in java/lockscreen (package com.techno.technoui.lockscreen) with minimal edits: R.* -> constants/identifiers, hidden APIs (AccessibilityManager.getInstance, mContext/mScrollX/mParent, Slog, updateAppWidgetSize 6-arg) replaced, KeyguardUpdateMonitor/SlidingChallengeLayout/LockPatternUtils removed or stubbed (CheckLongPressHelper from Launcher added). PagedView: status widget cannot be deleted. Scrolling, overscroll rotation, outlines (kg_widget_bg_padded), zoom-out reordering (mMinScale 0.5), delete drop target and fling-to-delete are the original code.
- CameraPage removed: CameraWidgetFrame (camera page, 650ms wait / 250ms grow / 1000ms recovery), add-widget slot (keyguard_add_widget) and status page are KeyguardWidgetFrames in the pager. Page order saved: lock_widget_ids (widgets) + lock_status_index (-1 = status last). New widgets are inserted right of the add slot (getInsertPageIndex).
- Glow pad + carrier area hide while reordering and the lock handle (kg_security_lock_*) is shown. Usability hints: side pages show outlines 1000ms on screen on. Message area is at the top of the 400dp selector region. Stubs: KeyguardViewStateManager (challenge never showing/overlapping), KeyguardStatusView (marker class).
- Old v322-v325 CameraPage-based drag/edit code is gone.

## v327
- Crash diagnostics: LockActivity catches a failure while building the lock screen and shows the stack trace on screen; any later uncaught crash is saved to files/lock_crash.txt and shown (instead of the lock screen) the next time it starts - tap to close.
- Fix: the pager's onAddView callbacks no longer save a half-built widget list while the lock screen is being built (Root.building).

## v328
- Fix crash found with the v327 trace (NullPointerException in PagedView.<init>, null Context): the pager was an anonymous subclass created in Root's constructor; after the Java->dex conversion its captured outer reference was read before it was stored. It is now the named class LockPager(Context, Root).

## v329
- Real cause of the startup crash: AOSP's KeyguardWidgetPager(Context) constructor is `this(null, null, 0)` (an upstream bug, never used by the platform). Now `this(context, null, 0)`. v328's LockPager class is kept.

## v330
- The real PagedView measures itself 1.5*maxScreenSize/minScale wide (room for the zoom-out) and centres its viewport; added to Root with Gravity.CENTER so pages line up with the screen (v329 showed the pages shifted off-screen: only the add button peeked in at the bottom right).

## v331 - App info on notification long-press (Jelly Bean themes)
- `ns/AppInfoPopup` (new): long-press on a notification in the 4.1/4.2/4.3 themes (theme android_41/42/43) shows a Holo PopupMenu anchored on the notification with "App info" (PhoneStatusBar.getNotificationLongClicker); selecting it opens APPLICATION_DETAILS_SETTINGS for the package and collapses the panel. `ns/LongPress`: detection now runs when the theme is JB or "notif_style_direct" is on; if the Style-direct option is on it still opens the style card instead.

## v332
- App info popup also for theme value `android_41_43` (the 4.2-4.3 theme); the JB check is now android_41, android_41_43, android_42, android_43.

## v333
- App info popup is now a non-focusable PopupWindow (Holo dark menu panel look-alike, 18sp item, 48dp high) instead of PopupMenu: the modal PopupMenu stole window focus and the overlay notification panel/bars closed when it appeared.

## v334
JB (4.1-4.3) notification panel: port of AOSP 4.2.2 `ExpandHelper`. New `JbScroll` (ScrollView subclass, used by JbNotificationPanel) feeds touches to `JbExpander` before scrolling, like the real SystemUI. Gestures: BLINDS (one-finger pull down on a collapsed row at scroll top, haptic pop after 32dp, then height follows the finger), two-finger PULL/STRETCH (pinch/spread), release snaps to expanded/collapsed (250ms via JbNotificationRow.animateTo). Glow: `jb_top_divider_glow` / `jb_bottom_divider_glow` views are added lazily at the row's top/bottom, alpha from `calculateGlow` (sigmoid on stretch), 150ms fades. Old `JbExpand` is now a no-op (its onIntercept/onTouch return false). Java source for the new classes is in /tmp/jbb in the build session (JbScroll, JbExpander).

## v335
JbNotificationRow.applyHeight: the big (expanded) view now fades in (alpha 0.5 -> 1 over the first ~20% of the expansion) so the small->big swap during drag/animation is a reveal instead of a pop. Row growth itself is the 250ms animateTo from v334.

## v336
Lock screen follows the user's reference screenshots: GlowPad ring + message area + carrier only on the status page and while reordering (long-press); on other widget pages they fade out and the small lock handle (kgv_expand_challenge_handle) shows at the bottom. `Root.pageState/applyChallenge`, `LockPager.onPageSwitching`.

## v337
JbNotificationRow.buildActions: 1dp vertical divider (0x33ffffff, 8dp top/bottom margin) between action buttons of expanded notifications.

## v338
New lock screen style "Android 1.x" (Settings > Lock screen > Style = `android_1x`): port of the Cupcake/Donut (1.5/1.6) keyguard `LockScreen.java` + `keyguard_screen_lock.xml`: info panel (popup_full_dark) at the bottom with carrier (34sp), divider, time (34sp) + date (18sp), battery info (Charging (n%) / Charged. / Connect your charger.), next alarm, "Screen locked." + "Press Menu to unlock." Menu key unlocks; added fallback for phones without a Menu key: long-press the screen. Code: `Lock1x.java`, chosen in `LockActivity.onCreate`. Drawables copied from android-1.6_r1.2 as `l1x_*`.

## v339
Lock screen style "Android 2.0 - 2.1" (`android_20`): port of the Eclair keyguard LockScreen + keyguard_screen_rotary_unlock.xml with the real RotarySelector (`Rotary20.java`, `Lock20.java`): carrier, 55sp time, date, charging/alarm status lines, rotary dial (left = unlock, right = sound on/off toggle with "Sound is ON/OFF" message), 0x70000000 dim over the wallpaper; the dial hangs 286dp from the top like the original. Assets from android-2.0_r1 (`l20_*`). Both 1.x and 2.0 styles: default focus highlight disabled (it appeared when the Menu key was pressed), haptics off on the 1.x view.

## v340
Android 2.0 lock screen fix: the 480px-wide hdpi dial bitmaps no longer sit short of the screen edge on wide screens (arc cut off, handles off the arc). `Rotary20.design()` = min(screen px)/320 is used as the density for the dial (bitmaps decoded at that target density) and for Lock20's dp/sp values, so the layout keeps the proportions of a 320dp-wide Eclair screen.

## v341
Lock screen style "Android 2.2" (`android_22`): port of the Froyo keyguard LockScreen + keyguard_screen_tab_unlock.xml with the real SlidingTab (`Slide22.java`, `Lock22.java`): carrier top-right (22sp), 72sp time + AM/PM, date, charging/alarm status, Unlock / sound tab slider (hint texts, green/yellow/gray confirm states, "Sound is ON/OFF" toast in orange/white), 0x70000000 dim, tab 80dp from the bottom. Views are created in a context whose densityDpi = min(screen px)/320*160 so the layout keeps the proportions of a 320dp-wide screen (same idea as Rotary20.design). `android:state_active` is private, so the confirm drawables are swapped in code (Slide22.ACTIVE map). Assets from android-2.2_r1 (`l22_*`).

## v342
Lock screen style "Android 2.3" (`android_23`): Gingerbread keyguard = Froyo layout with differences taken from gingerbread-release: carrier 18sp (not 22sp), clock bottom margin instead of padding, restyled sliding-tab drawables (`l23_*`), same SlidingTab logic. Implemented by `Lock22(ctx, ls, gingerbread=true)` which picks the asset prefix l22_/l23_.

## v343
Lock screen style "Android 3.2" (`android_32`): Honeycomb keyguard = LockScreen + StatusView + layout-sw600dp/keyguard_screen_tab_unlock.xml with the real WaveView (`Wave32.java`, `DrawableHolder.java`, `Lock32.java`): two-tone 98sp clock (#b3ffffff over #7affffff) + 30sp AM/PM at (266dp,134dp), date + alarm line, charging/low-battery line, unlock ring/halo/wave in the lower half (drag the lock to the ring to unlock). The tablet layout is 800dp wide, so views are created in a context with densityDpi = min(screen px)/800*160 and the wave radii (182/136) scale with that density. No dim over the wallpaper. Assets from android-3.2.4_r1 (`l32_unlock_*`, mdpi).

## v344
Lock screen style "Android 4.0" (`android_40`): ICS keyguard = LockScreen + KeyguardStatusViewManager + layout/keyguard_screen_tab_unlock.xml with the real MultiWaveView (`Mw40.java`, a port of android-4.0.4_r1.2 MultiWaveView that reuses the 4.2 TargetDrawable/Tweener/Ease helpers; `Lock40.java`): right-aligned 80dp two-layer clock (AndroidClock_Solid.ttf under AndroidClock.ttf when present on the system, else sans-serif/light), date + alarm line, charging line, 302dp ring area with unlock (drag right) / camera (drag left) targets, outer ring 270dp, target radius 135dp, vertical offset 60dp, chevron animation, carrier text at the bottom. Assets from 4.0.4 (`i40_*`, mdpi/hdpi/xhdpi). No music transport / SIM / emergency button.

## v345
Fix: v339-v344 accidentally inserted extra "Android 3.2/4.0" items into the *theme* arrays in res/values/arrays.xml (string replace hit every array); arrays.xml restored from v333 and the new lock styles are added only to ls_style_entries/ls_style_values. Lock40: single clock layer (Solid font) because the two overlaid fonts have different metrics on newer Android and doubled the digits; `wave.reset(false)` on attach so the handle/lock icon is shown.

## v346
Android 4.0 lock: real AndroidClock font bundled (assets/fonts/l40_AndroidClock_Solid.ttf), handle re-centred after first layout, outer ring skipped while fully transparent.

## v347
Found the 4.0 lock handle bug: TargetDrawable sized selector drawables via the container (-1 before a state is chosen) so the handle/targets/chevrons had empty bounds. Now sized from the largest child like AOSP.

## v348
Android 4.0 lock rebuilt as a structural port of 4.0.4: LockScreen (LinearLayout) > GridLayout from keyguard_screen_tab_unlock.xml, DigitalClock (AndroidClock + Highlight layers, h:mm / kk:mm, format observer), KeyguardStatusViewManager (status1: Charging, N% / Charged. / Connect your charger. / owner info; carrier from SPN_STRINGS_UPDATED + SIM state strings; alarm status; date "EEE, MMMM d"), KeyguardUpdateMonitor battery/SPN receiver, LockScreen.onResume ping after 500ms, camera policy check. Not ported: landscape layout, sound on/off targets when the camera is disabled, music transport control.

## v349
Android 4.0 lock screen is now a literal port of android-4.0.4_r1.2: the real layout XMLs keyguard_screen_tab_unlock(+_land) with their dimens/colors/strings/arrays (res/layout/l40_*, res/values/l40_values.xml), DigitalClock40, KeyguardStatusViewManager40 and KeyguardUpdateMonitor40 converted mechanically from the AOSP sources (identifiers renamed, internal APIs replaced by IccCard40/LockPatternUtils40/KeyguardScreenCallback40), LockScreen as Lock40 and MultiWaveView as Mw40 (attribute constructor, array targets, descriptions). Not ported: sw600dp tablet layouts, music transport control, emergency dialer.

## v350
4.0 lock: root cause of the missing handle / dead wave animation: Mw40 used the 4.2 Tweener (does not start animations, 4.2 GlowPadView starts them through AnimationManager). Added Tweener40 = the real 4.0.4 Tweener (starts the animator) and Mw40 uses it; Tweener (4.2) is unchanged. Lock40 root gets the 0x66000000 wallpaper dim like the 4.2 lock screen.

## v351
4.1-4.3 notification panel and quick settings scroll: replaced the system ScrollView with `JbScrollView`, a port of android-4.2.2_r1 widget/ScrollView.java (touch handling, OverScroller fling, overscroll, fading edge, key/focus scrolling, accessibility), and `JbEdgeEffect`, a port of 4.2.2 EdgeEffect (glow drawables `jb_overscroll_edge/glow` from 4.2.2 res). Changes vs the original: no StrictMode spans, no view-attribute constructor, field writes use scrollTo. JbScroll (expand helper) now extends JbScrollView; JbNotificationPanel/JbQuickSettings/JbExpander smali refer to JbScrollView instead of ScrollView. Java source: java/jellybean_expand (build with javac against android25.jar + the JbNotificationRow stub in /tmp/jbb/stub, jar2dex, baksmali, fix_smali, const-wide fix, copy the new smali).

## v352
JbExpander only arms the one-finger BLINDS pull on a fresh touch when the scroll view is settled (not flinging and no scroll within the last 1000ms, tracked by JbScrollView.lastScrollMs/isFlinging), so a follow-up scroll swipe at the top no longer opens the notification under the finger.

## v353
JbExpander: one-finger BLINDS pull removed (watching is never armed); notifications expand only with two fingers (pinch / two-finger pull).

## v354
JbNotificationRowLayout.getChildAtPosition now hit-tests the real child bounds (visible child whose top <= y < bottom) instead of summing measured heights, so a long-press on empty space no longer finds a notification and no longer shows "App info".

## v355
LongPress (App info / style card): the touch must be on the visible notification (inside the row bounds and its content height), the finger must still be over the notification when the timeout fires, and any new touch closes an open App info popup. AppInfoPopup.dismissOpen() added. Rebuilt ns smali (LongPress*, AppInfoPopup*) from java/notificationstyle.

## v356 - Android 2.3 panel uses the real 2.3 overscroll
`gingerbread/G23ScrollView.java` (port of android-2.3.6_r1 ScrollView, extends FrameLayout) + `G23EdgeGlow.java` (2.3 EdgeGlow) with drawables `res/drawable-{mdpi,hdpi}/g23_overscroll_{edge,glow}.png` (2.3 has no xhdpi art). G23Panel.smali references G23ScrollView instead of android.widget.ScrollView (sed on the smali). Built like the jb module: javac vs android25.jar -> jar2dex -> baksmali -> fix_smali.py -> const-wide fix -> copy G23ScrollView*/G23EdgeGlow* smali. The 2.3 reveal animation (prepareTracking opening) was already ported; unchanged.

## v357 - Quick settings tile editor = port of CyanogenMod 10.2 QuickSettingsTiles
Source: github CyanogenMod/android_packages_apps_Settings branch cm-10.2 (`cyanogenmod/QuickSettingsTiles.java`, `DraggableGridView.java`, layouts `quick_settings_tile_generic/user.xml`). `qs/QsDragGrid.java` = DraggableGridView (long-press + drag to reorder, last tile turns into Delete, drop on it to remove, grid scroll). `QsSettingsActivity` is now the fragment's logic: tiles built like quick_settings_tile_generic (#AA222222, icon above 12sp caps label), trailing "Add" tile -> "Choose a tile" dialog (sorted, used tiles disabled), "Reset" action item with confirm dialog. Still saves to pref `qs_tiles`; panel updates live via QsWatch. Icons: bundled preview drawables / QsExtra. Drawables `qs_cm_menu_add/menu_delete/settings_backup` from CM Settings res. Build: javac all of java/quicksettings against android25.jar -> dex -> smali; replace QsSettingsActivity*.smali, copy QsDragGrid*.smali (QsCfg/QsExtra smali unchanged).

## v358 - More quick-settings tiles (ids 21-25)
21 Screen recording (root `screenrecord --time-limit 180 /sdcard/Movies/ScreenRecord_<ts>.mp4`, tap again = `pkill -2 screenrecord`; panel closes first; label becomes "Stop recording"), 22 Caffeine (screen timeout 30 min <-> previous value, kept in pref qs_caffeine_prev), 23 Sync (master auto-sync; READ/WRITE_SYNC_SETTINGS added), 24 Color inversion (secure accessibility_display_inversion_enabled, root fallback), 25 Camera (STILL_IMAGE_CAMERA). QsCfg.COUNT=26; 0x15 -> 0x1a in JbQuickSettings/KkQuickSettings smali (3 places each); QsExtra ICO/GLYPH arrays now cover ids 11..25. 5.1 panel (L51Qs) has its own tile set and is unchanged.

## v359 - User tile shows the system user's name and picture
`qs/QsUser.java`: `apply(ctx, tileFrameLayout)` (child0 ImageView, child1 TextView). Name: UserManager.getUserName() via reflection, then the "Me" profile name from ContactsContract.Profile. Photo: UserManager.getUserIcon(myUserId) via reflection, then root `cat /data/system/users/<id>/photo.png`, then the Me profile photo. Loaded on a background thread and cached, so the very first panel open may still show the old placeholder. READ_CONTACTS added to the manifest; if it isn't granted the app runs root `pm grant` once. Called at the end of mkUser in JbQuickSettings/KkQuickSettings smali and from the CM tile editor preview. QsExtra.root is now public.

## v360 - User tile updates live + "Use default avatar"
QsUser keeps weak refs to every user tile and reloads name/photo on: each panel build, ContactsContract.Profile ContentObserver, USER_INFO_CHANGED broadcast, and the pref change of `qs_default_avatar` (new CheckBoxPreference in quicksettings_preferences.xml). The theme's default avatar is the ImageView's drawable at apply() time (stored as its tag).

## v361 - Easter egg (About > Version, 3 quick taps)
`backup/EggActivity.java`: port of 4.2.2 PlatLogoActivity (full-screen image, tap = toast + new picture) using the app icon (ic_launcher) with a random hue-rotation colour filter each tap; toast view = the 4.2 two-line toast ("KliroBox 2.0" / "Banana Bread"). Trigger copied from 4.2 DeviceInfoSettings (mHits[3] within 500 ms) on the Version row in AboutActivity (row made selectable). The long-press BeanBag dream is NOT ported. Manifest entry: theme Holo.Wallpaper.NoTitleBar, excludeFromRecents.

## v362 - Android 4.1 lock screen (literal port), 4.0 wave ping fix, lock screens without a system lock
- **4.1 lock** = port of android-4.1.2_r1: `Lock41` (policy LockScreen.java: GlowPadViewMethods, assist/camera/unlock targets, SIM-state target updates), `Gp41` (the real 4.1.2 GlowPadView; attrs read by name like Mw40), `KeyguardStatusViewManager41` (4.0 port + 4.1.2 hunks: DigitalClock.updateTime on resume, "Unusable SIM card."). Shared with the other ports: TargetDrawable/PointCloud/Tweener/Ease (identical to 4.1.2), DigitalClock40 (updateTime now public like 4.1.2), KeyguardUpdateMonitor40, shims. Resources: `l41_keyguard_screen_tab_unlock(_land).xml` (real layouts), `l41_values.xml` (Gp41 styleable, kg41_* dimens/arrays/strings), `i41_*` drawables from core/res (glowpad art, assist, camera, handle, unlock, silent/soundon). Style value `android_41` ("Android 4.1" in ls_style arrays), created in LockActivity. Not ported: ActivityManagerNative.dismissKeyguardOnNextActivity (lock just closes), SearchManager.getAssistIntent (ACTION_ASSIST resolve).
- **4.0 wave/chevron ping**: Lock40 now (re)starts the 500 ms ping when the window gets focus; the old ping after attach could finish before the overlay activity was on screen.
- **No system lock**: LockScreen.shouldLock() = keyguard locked OR keyguard not secure; used for SCREEN_ON show and the relaunch-on-leave in LockActivity (previously only `locked()`, which is false when the system lock is "None").
- buildlock.sh now aborts before deleting smali when the build fails (a failed javac once emptied the lockscreen smali dir; it was restored from the v361 zip).

## v363 - 4.0 lock: real cause of the broken wave (chevron) animation
The shared TargetDrawable is the 4.2.2 class: there setX/setY are a *translation* and the position is set with setPositionX/Y, and draw() scales about the position (0,0). The 4.0.4 MultiWaveView animates "x"/"y" as the drawable's absolute position together with scaleX/scaleY (chevrons 0.5->2.0), so the chevrons were scaled away from their path (screenshot: arcs at the wrong places). New `TargetDrawable40` = TargetDrawable with 4.0.4 semantics (setX/setY/getX/getY = position, scale pivot = position); Mw40 uses it. Gp41/4.2 keep TargetDrawable (4.1.2 and 4.2 share its semantics). The earlier focus-ping change in Lock40 stays.

## v364 - Android 4.2 / 4.3 lock screen remade as a port (android_42)
Same route as 4.1: the real android-4.2.2_r1 keyguard (4.3 layouts are identical) is inflated from real XML instead of the hand-built views.
- `Lock42` (FrameLayout) inflates `l42_keyguard_host_view` -> real `KeyguardHostView` > `SlidingChallengeLayout` > `KeyguardWidgetPager` + `KeyguardSecurityContainer/ViewFlipper` > `KeyguardSelectorView` (glow pad `GlowPad42` = real 4.2.2 GlowPadView) + `KeyguardMessageArea` + eca (`CarrierText`, `EmergencyButton`). Status page = real `keyguard_status_view` (`KeyguardStatusView`, `ClockView`, status area).
- Converted from the AOSP sources with `/tmp/conv42.py` (R.x.y -> `K.x("y")` runtime lookup, see `K.java`; attributes read by name with `K.Attrs`). Real: SlidingChallengeLayout, KeyguardViewStateManager, KeyguardWidgetFrame, CameraWidgetFrame (generic camera page when the camera app has no keyguard layout), KeyguardUpdateMonitor(+Callback), KeyguardActivityLauncher, KeyguardSelectorView, KeyguardStatusView/ClockView/MessageArea/CarrierText/EmergencyButton, KeyguardSecurityContainer/ViewFlipper/View/Callback/Helper. Existing near-real: KeyguardWidgetPager, PagedView.
- Resources: layouts `l42_*`, drawables `i42_*` (4.2.2 mdpi/hdpi/xhdpi), values `res/values/l42_values.xml` (strings/dimens/bools/integers `kg42_*`, attrs layout_childType/layout_maxHeight/layout_maxWidth/pageSpacing/firstItemOffset/allowScaling/magneticTargets). Layout generator: `/tmp/mkres42.py`, values: `/tmp/genvals.py`.
- Replaced hidden APIs: `LockPatternUtils` shim (widget order <-> prefs lock_widget_ids/lock_status_index), `TelephonyIntents`/`IccCardConstants` string constants, `KeyguardViewMediator.ViewMediatorCallback` (implemented by Lock42: keyguardDone -> `ls.hideAnimated()`), `WidgetPicker42` (the old in-lock picker moved out of LockScreen.Root; KeyguardAppWidgetPickActivity is a platform activity).
- NOT ported: pattern/PIN/password/SIM/account/biometric security views and KeyguardSecurityModel (only SecurityMode.None = selector), transport (music) page, multi-user selector, multi-pane (landscape/tablet) layout, media-key/volume interception, DPM restrictions, widget click handler (OnClickHandler hidden), dismissKeyguardOnNextActivity (launching an activity dismisses the overlay only when the system is not secure).
- Removed: `LockScreen.Root`, `LockPager`, old `CameraWidgetFrame` (now the real one). `LockScreen.java` is only the controller.

## v365
Fix: KeyguardHostView.addDefaultWidgets inflated the (unported) transport control layout -> Resource ID #0x0 crash; removed that inflate.

## v366
Lock42: after 900 ms checks that clock/glow pad have a size; if not (blank lock) it shows a view-tree dump (tap to close). Also catches exceptions in onScreenTurnedOn.

## v367
LockActivity.startHangWatch(): saves the main-thread stack when the UI thread is stuck >2.5 s at lock start (shown on the next lock start like a crash).

## v368
Hang watch: 3 stack samples (2s,3s,4s); a saved trace is shown even when the process was restarted (LockScreen.inst null).

## v369
Hang watch is continuous for 30 s (heartbeat every 0.5 s, stack saved when the UI thread is busy >2.5 s) - the freeze happens after onCreate.

## v370
- Fixed infinite recursion in KeyguardHostView launcher getContext() (Lock42 never started).
- Error/trace screen now truncates text so huge traces cannot freeze the UI.

## v371
- 4.2 lock clock now loads the real android-4.2.2_r1 AndroidClock.ttf from assets (AndroidClock42.ttf) instead of the device system font file.

## v372
- 4.2 lock: clock/date centred, bold hour + thin minutes (as the Nexus 4.2 screenshot).

## v373 - 4.1-4.3 full screen bar animation = real window animations
`jellybean/JbTheme.setWindowHidden` (status/nav bar hide/show for full screen apps) now calls new `jellybean/JbBarAnim.set` (java/jbbar): instead of a hand-made ViewPropertyAnimator slide it sets `lp.windowAnimations` to a style (`jb_dock_top/bottom/left/right`, res/values/jb_dock.xml) whose enter/exit are copies of android-4.2.2_r1 `core/res/res/anim/dock_*_enter/exit.xml` (decelerate_cubic 250ms in; accelerate_cubic 250ms after 100ms offset out), then toggles the bar window VISIBLE/GONE so the window manager plays them, as PhoneWindowManager.selectAnimationLw does for mStatusBar (top) / mNavigationBar (bottom, or right in landscape). Side comes from the window gravity. Bars are FLAG_NOT_TOUCHABLE while hidden. Untested. Old JbTheme$Fin is unused now.

## v374 - bars stayed visible when the service starts inside a full screen app
IcsFullscreenDetector only treated a bar as hidden after it had seen the real system bar window once in this process, so turning KliroBox on (volume keys / boot) while a full screen game was open showed both bars over it until you left the app. New `icecreamsandwich/FsSeen` (java/jbbar) persists "real status/nav window seen" in prefs `fs_seen`; the detector preloads winSeenStatus/winSeenNav from it in the constructor and saves them in scan(). Untested.

## v375 - Android 4.4 lock screen (Lock44), ported like 4.2
New style `android_44` ("Android 4.4") in lock screen Style list. Same route as 4.2: real android-4.4_r1 `packages/Keyguard` res + source, separate classes with suffix 44 (K44, GlowPad44, KeyguardHostView44, ..., Lock44, WidgetPicker44, EmergencyCarrierArea44) so 4.2/4.3 is untouched. Resources: layouts `l44_*`, drawables `i44_*` (mdpi/hdpi/xhdpi/xxhdpi), values `kg44_*` (res/values/l44_values.xml plus values-port/land/sw320/sw360/sw380/sw600/sw720.. l44_values.xml like the real res). Generators: /tmp/mkres44.py (layouts/values/drawables from the git tag), merge of 4.2->4.4 source diffs via /tmp/m (git merge-file; base=converted 4.2, theirs=converted 4.4). What is real 4.4 here: TextClock thin 80dp clock + date (all caps via style), GlowPadView (wave 1000ms), KeyguardStatusView(GridLayout)/CarrierText/EmergencyButton/MessageArea (keyguard_* strings), EmergencyCarrierArea, translucent status/nav window flags (LockActivity), SlidingChallengeLayout HIDE_NAVIGATION flag, no initial page hints, camera page fades the challenge. Host view/monitor/mediator/selector/pager classes are the trimmed 4.2 ports (the 4.4 diffs there were security/user/DPM/transport related, not ported, same as 4.2). Not ported: page warp (long press to reorder), multi-pane layouts, secure views. Untested.

## v376
- Lock44: K (used by the shared LockPatternUtils shim) was not initialised -> NPE in EmergencyButton44; Lock44/KeyguardHostView44 now init both K44 and K.

## v377
- Lock44: keyguard content extended under TechnoUI opaque nav overlay (glow pad/handle, carrier and charging text hidden). Lock44 now pads its bottom by the nav bar height not already excluded from the window (global layout listener).

## v378 – Android 5.1 lock screen (style `android_51`, Lock51)
- In android-5.1.1_r1 the lock screen is SystemUI's `NotificationPanelView` in keyguard state, not the Keyguard package. Ported from that tag (classes suffixed 51): `PanelView51` (swipe-up drag/fling/peek/hints), `NotificationPanelView51` (keyguard part only), `KeyguardAffordanceView51/Helper51` (phone/camera swipe + circle ripple), `KeyguardBottomAreaView51`, `KeyguardClockPositionAlgorithm51`, `KeyguardStatusView51` (TextClock clock/date/alarm), `KeyguardIndicationTextView51`, `KeyguardIndicationController51`, `FlingAnimationUtils51`, `BounceInterpolator51`. `Bar51`/`PanelBar51`/`StatusBarState51` replace the PhoneStatusBar/PanelBar bits they call; `Lock51` hosts them and reproduces ScrimController's black scrim (alpha 0.2..0.55 with expansion).
- Resources: `lk51_*` layouts, `ik51_*` drawables, `kg51_*` values (SystemUI+Keyguard 5.1, generated by /tmp/mkres51.py), helper `K51`.
- Behaviour: swipe up to unlock, tap = "Swipe up to unlock" hint bounce, tap/swipe phone (left) / camera (right) icons.
- NOT ported: notifications on the lock screen, PIN/pattern bouncer, keyguard status bar, camera/phone preview inflater, trust/face unlock, flashlight, doze, secure camera launch manager. The "fancy colon" glyph (U+EE01) is replaced with a plain ':' because the 7.x font lacks it. Charge-time estimate uses plain "Charging".
- Pick it in the lock screen style list ("Android 5.1").

## v379 – Lock51 bottom inset
- Same fix as Lock44: TechnoUI's opaque nav overlay covered the bottom of the 5.1 lock (lock/phone/camera icons, charging text). Lock51 now pads its bottom by the nav bar height (portrait).

## v380 – Pattern unlock (all lock screen styles)
- Lock screen settings: "Pattern unlock" (key `lock_pattern_enabled`) and "Set unlock pattern" (PatternSetupActivity: draw ≥4 dots, confirm, like ChooseLockPattern 4.2.2). Pattern = SHA-1 of cell indexes in the app prefs (`lock_pattern_hash`), like LockPatternUtils.patternToHash.
- `LockPatternView42` = real android-4.2.2_r1 LockPatternView (holo drawables copied as `ipt_*`; aspect fixed to square, accessibility announcements and saved-state dropped). `PatternGate` = KeyguardPatternView logic (5 wrong → 30 s lockout, pattern clears after 2 s).
- Hooking: every style's unlock gesture ends in `LockScreen.hideAnimated()` (4.2/4.4/5.1) or `unlockHide()` (1.x–4.1; was `hide()`); when a pattern is active and not yet drawn this session, `showGate()` shows the pattern screen over the lock instead, and the real exit happens after a correct pattern. Launches from the lock (phone/search/etc.) are queued until the pattern is right; the camera is exempt (secure-camera behaviour). ACTION_USER_PRESENT is ignored while the pattern is pending. Back on the pattern screen returns to the lock screen (`rearm()` in Lock42/44/51).
- This is only an overlay lock: the system keyguard (or lack of one) underneath is unchanged, so it protects like the old LiveLock-type apps, not like a system lock.
- Not done: era-specific pattern screens (5.1 material dots, 2.x/3.x layouts) – one 4.2 holo pattern view is used everywhere.

## v381 – Pattern setup confirm step
- The confirm step cleared the pattern but left input disabled (disableInput() from the "recorded" step), so nothing could be drawn. Now enableInput() when entering the confirm stage.

## v382 – Pattern gate also in "Test the Lock Screen"
- gateNeeded() ignored testMode, so the pattern screen never appeared when the lock was opened with the Test button. Now it applies there too.

## v383 – Per-theme pattern screens
- `PatternGate(ctx, style, result)` now builds the screen of the selected lock style:
  - android_1x/20/22/23: 2.3.6 `keyguard_screen_unlock_portrait` (#70000000 dim, left clock 56sp, carrier right, divider, "Draw pattern to unlock", footer Emergency call) with the 2.1 (`ip21_*`, 1x/20) or 2.3 (`ip23_*`, 22/23) bitmap dots.
  - android_32: 3.2.4 layout (two-tone AndroidClock fonts, no dim) with `ip32_*` dots.
  - android_40/41: 4.0.4 layout (right-aligned 80dp two-tone clock, date, status, holo dots `ipt_*`, carrier, emergency bar).
  - android_42/44: real KeyguardPatternView structure: ported keyguard_status_view, message area, `kg_bouncer_bg_white` frame with the holo pattern, emergency/carrier area (falls back to the 2.x skin if inflating fails).
  - android_51: bouncer on a 0.62 black scrim, `LockPatternView51` (real 5.1 paint-drawn dots, 12dp/28dp activated, error #f4511e), message + EMERGENCY CALL.
- `LockPatternView42(ctx, skin)` loads the bitmap set for the skin; the logic is the 4.2.2 one for all bitmap skins (older versions differ only in minor hit-testing). The theme's root view is made INVISIBLE while the gate shows.
- "Emergency call" opens the dialer with 112 filled in (the real emergency dialer isn't available). "Forgot pattern?" is not implemented.

## v384
- Pattern unlock now uses real AOSP ports: 2.3/3.2/4.0/4.1 `PatternUnlockScreen23/32/40/41` (+ `LockPatternView23/32/40`, `DigitalClock23`, `StatusView32`) hosted by `PatternHost`; 4.2/4.4 `KeyguardPatternView(44)` inside the real keyguard host (SecurityMode.Pattern). 1.x/2.0/2.2/2.3 use the 2.3.6 screen.
- Resources generated by /tmp/mkpatres.py: `lp23_*`, `lp32_*`, `l40_keyguard_screen_unlock_*`.
- 5.1 still uses `PatternGate` (hand-laid KeyguardPatternView look) with the real 5.1 `LockPatternView51`.
- Not ported: Google-account "Forgot pattern" fallback, face unlock, music transport control.

## v385
- Lock42/Lock44 layout self-check no longer fails when a pattern is set (the glow pad does not exist while the real KeyguardPatternView is the security view).

## v386
- 2.2/2.3 lock (Lock22) and the 2.3 pattern clock (DigitalClock23) use Clockopia.ttf from assets for the time; am/pm bold.

## v387
- **4.4 Recents is a real port** (android-4.4_r1 SystemUI): `RecentsPanelView44`, `RecentsVerticalScrollView44`, `RecentsHorizontalScrollView44`, `SwipeHelper44`, `FadedEdgeDrawHelper44`, `FirstFrameAnimatorHelper44`, `TaskDescription44`, `Constants44`, real layouts `rk44_status_bar_recent_panel/item/no_recent_apps` (+ land), drawables/dimens/anim/menu `rk44_*` (generated by /tmp/mkrk44.py). `Recents44` plays RecentsActivity (touch-outside, dismissAndGoHome) and `RecentTasksLoader44` is a stub fed from RcStore. `RcStyle` uses it for style 44. Source of the recents module lives in `java/recents` (the Rc.java there is stale: smali Rc has later hooks, so only RcStyle*/…44/Rk classes are copied to smali).
- The 4.0 and 4.4 nav keys (`IcsKeyButton`, `KkKeyButton`) now call `Rc.perform` instead of performGlobalAction (the 4.4 theme never reached the custom Recents).
- **Assistant trigger (swipe up from the nav keys) for 4.1 / 4.2-4.3 / 4.4**: `SearchPanelView41/42/44` (real classes), `DelegateViewHelper` (4.4 version), `AssistHost` (BaseStatusBar/NavigationBarView glue), layouts/values `as41_/as42_/as44_*` (/tmp/mkas.py). `JbNavigationBar` and `KkNavigationBar` got `onInterceptTouchEvent`/`onTouchEvent` hooks calling `AssistHost`. 4.4 fades the nav buttons while the panel is up.
- Simplified: assistant lookup = ACTION_ASSIST resolve (SearchManager.getAssistIntent is hidden); no keyguard bouncer (showAssistant) path; custom activity animation without the hidden start listener.

## v388
- Navigation Bar settings: new list "Assistant trigger" (`nav_assist_trigger`: swipe / long_home / both / off, default swipe). Removed at runtime (`AssistHost.prepPrefs`, called from `NavigationBarSettingsActivity.onCreate`) unless the theme is android_41 / android_41_43 / android_44.
- Long-press Home (PhoneWindowManager LONG_PRESS_HOME_ASSIST -> launchAssistAction) implemented in `AssistHost.delegate`: timer on a DOWN over the key whose `action` is GLOBAL_ACTION_HOME; on fire the nav bar intercepts so the key is cancelled (no Home), haptic LONG_PRESS, ACTION_ASSIST started with the search_launch animation.

## v389
- Lock screen follows the app theme (`LockStyle.of`): 2.3->android_23, 3.2, 4.0, 4.1, 4.2-4.3->android_42, 4.4, 5.1. The Style list only stays for theme 1.0-2.2 (1.x / 2.0-2.1 / 2.2, default 2.2). `LockScreenSettingsActivity.java` is outside the lockscreen module: buildlock.sh does not compile it, its smali was rebuilt by hand (javac + d2j + fix_smali).

## v390
- Theme list: "Android 1.0-1.1", "Android 1.5-1.6", "Android 2.0-2.2". All three store theme=android_10_22 plus `classic_era` = 10 / 15 / 20 (`ThemePreference`, `ClassicEra`), so existing `android_10_22` checks are unchanged. Existing users default to 2.0-2.2. The Prefs listener treats a classic_era change as a theme change.
- Lock: 1.0-1.1 and 1.5-1.6 use Lock1x; 1.0-1.1 = android-1.0 `keyguard_screen_lock.xml` (solid black, no wallpaper, bright dividers, no 20dip panel padding). 2.0-2.2 offers 2.0-2.1 / 2.2.
- 1.0-1.1 notification panel: `ClassicPanel` applies android-1.0 `status_bar_expanded.xml` over FyExpandedUi/FyList (divider-shadow header, 18sp bold black carrier, 1.0 default button for Clear, flat #888888 section titles, no title shadow). Assets `e10_*`.
- 1.0 sources = the "Initial Contribution" commit 54b6cfa9 of aosp-mirror/platform_frameworks_base (no separate 1.1 tag; 1.1 assumed same).
- `java/classic` and LockScreenSettingsActivity are compiled by hand (javac -classpath /tmp/kgb/out, d2j, fix_smali), not by buildlock.sh.

## v391
Android 1.0-1.1 panel matched to a real 1.0 emulator screenshot: long date in the status bar while open (DateView),
1.0 status_bar_background and status_bar_close_on (commit 54b6cfa9), Clear hidden when nothing is clearable.
Code: classic/ClassicPanel (res, clearable, statusBar, expanded), hooked in FyNotificationPanel and FyStatusBar.

## v392
- 4.4 notification rows expand like 4.2-4.3: two fingers, follow the hand, glow, 250ms animation; the top row can now be pinched shut.
  java/kk_expand (KkExpander, KkScroll, KkGrow); KkNotificationRow.bind -> bindOne (builds small + expanded view).
- 4.0 panel scrolls with a port of android-4.0.4 ScrollView + EdgeEffect (java/ics_scroll; glow PNGs are identical to 4.2's jb_overscroll_*).
  ifContentScrolls, as in AOSP: no glow until the list is longer than the panel.
- 4.1 dragger 36dp like 4.2 (AOSP 4.1.2 has 32dp), list underlap 32dp.

## v393
4.4 rows now pick content like JbNotificationRow: a custom contentView is shown as is (never bigContentView,
not expandable; fixes Settings Extended showing only a header when on top), and android.subText is ignored.

## v394
4.4 status bar: empty parts of the signal and Wi-Fi icons were alpha ~176; now ~96 as android-4.4.4_r1 (AOSP PNGs where they exist, alpha remap elsewhere).

## v395
4.4 notification panel scrolls with the android-4.4.4_r1 EdgeEffect (grey kk44_overscroll_* art, new absorb curve): kitkat/KkScrollView + KkEdgeEffect.

## v396 — Android 5.1 notification shade + Quick Settings ported from AOSP 5.1.1
- Replaces the hand-written L51Shade/L51Qs/L51Card (and the unused L51Heads) with SystemUI's own code:
  NotificationPanelView/PanelView, StatusBarHeaderView, NotificationStackScrollLayout, the row views,
  QSPanel/QSTile views, brightness slider, and their layouts/drawables/dimens (resources prefixed p51_,
  framework notification templates p51c_). Smali: smali/com/techno/technoui/p51.
- java/p51: aosp/ = generated from AOSP (prep.py + edits.py), shim/ = stand-ins for system-only classes
  (mkshim.py), host/ = the window, notification binding and tiles. R ids are looked up at run time.
  Rebuild: these scripts expect to sit in /tmp/p51 with AOSP sources in /tmp/aosp51; run build.sh.
- Not ported: heads-up banners, long-press guts, QS detail lists, user switcher, carrier text.
- Tile actions an app may not do directly open the matching settings screen.
- Not tested on a device. Failures show as a toast beginning "5.1 panel".

## v397 — folder restructure + Android 5.1 panel fixes
Layout (same for smali/com/techno/technoui/ and java/com/techno/technoui/):
- root: UiAccessibilityService, UiNotificationListener, R
- main/: main menu (MainActivity, ActivateActivity, ThemePreference)
- settings/interfaces/ ("interface" is a Java keyword), settings/customfont/, settings/backup/, settings/about/
- themes/petitfour (1.0-1.1), cupcake (1.5-1.6; Lock1x also serves 1.0), eclair (2.0-2.2), gingerbread (2.3),
  honeycomb (3.2), icecreamsandwich (4.0), icsmr (4.1), jellybean (4.2-4.3), keylimepie (4.4), lollipop (5.1,
  panel/ = the AOSP notification shade). Lock screens sit in <version>/lockscreen.
- themes/common/: code used by several versions.
- Older notes below use the old paths; tools/mapping.json lists every old -> new class.
- The manifest keeps an activity-alias ".MainActivity" so the launcher icon survives the update.
- BatStyle's class-name test ".kitkat." is now ".keylimepie.".
- Build: tools/buildlock.sh (lock screens), tools/buildjava.sh <sources> (any other Java),
  tools/p51/build.sh (5.1 panel; copy tools/p51 to /tmp/p51). Old per-module java/ folders and scripts are gone.
  Unused java/honeycomb hc/ sources (not in the APK) were dropped.

5.1 panel fixes: brightness delegate set before the panel is inflated; framework text styles keep their colours and
sizes; DateView no longer reads its date pattern from a resource reference. The cause of the reported
InflateException was not confirmed: if it recurs a red window shows the full cause chain (tap to close) and the
stack trace is copied to the clipboard.
Not tested on a device.

## v398 — 5.1 panel inflate crash
- Cause (from the device stack trace): the port edit for settings/ToggleSlider removed the findViewById lines with
  the styled-attribute lookup, so the SeekBar was null when BrightnessController called setMax.
- NotificationsQuickSettingsContainer: null check for the keyguard user switcher ViewStub (not ported); it would
  have crashed next.
- When porting, never cut a whole block between two markers without checking which field assignments go with it.
Not tested on a device.

## v399 — feature folders (no behaviour change)
- Inside themes/<version>/: statusbar, navigationbar, notification, quicksettings, recents, volume, systembar,
  lockscreen, glowpad, assist (only those that exist). The version root keeps the theme class and its helpers.
  lollipop/panel is still the AOSP notification shade + Quick Settings.
- themes/common/: assist, glowpad, util, prefs (IcsSettings, used by everything), notification, statusbar,
  navigationbar, systembar, lowbattery, volume, lockscreen, quicksettings, recents, sound.
- Put a class by what it does; code used by several versions goes to themes/common/<feature>.
- tools/mapping.json: pre-v397 name -> current name.
Not tested on a device.

## v400 — notification settings
- "Tablet-style shade (JB)" (jb_tablet_force) removed: tablet shade only on sw >= 600dp, a saved value is ignored.
  (JbTheme$3 still listens for the key; harmless.)
- "Heads-up notifications" is removed from the screen unless the theme is android_51.
- Known gap: l51_heads_up is read by nothing since v396. The old L51Heads was used by L51Theme (the v396 note
  calling it unused was wrong) and SystemUI's heads-up was not ported with the shade.
Not tested on a device.

## v401 — Recents settings
New summaries for "Use Recents screen?" and "Usage access". "Android 1.0-2.2 Recents style" is removed from the
screen for themes after 2.3 (RcSettingsActivity.onCreate). It only has an effect on the 1.0-2.2 themes
(G23Recents.oldStyle), so it still does nothing when the theme is 2.3.
Not tested on a device.

## v402 — About > Open source information
- "Legal information" renamed to "Open source information"; LegacyBox -> KliroBox; repository link (clickable).
- Button "GNU General Public License v3" opens a second dialog with assets/gpl-3.0.txt (Debian's common-licenses
  GPL-3, line wraps removed per paragraph, words unchanged). "Back" returns to the first one.
- AboutActivity.java and BackupActivity.java were older than their smali (LegacyBox strings, no ClassicEra theme
  mapping); brought up to date. Compare a Java file with its smali before rebuilding it.
Not tested on a device.

## v403 — license notice
KliroBox is under GPLv3 (confirmed by the author). Notice added to About > Open source information; LICENSE (GPL-3
text) added at the source root. Not tested on a device.

## v404 — 4.1 tablet system bar ported from AOSP; top strip follows the status bar
**versionCode is pinned at 404: do not raise it until the author says so.** Later builds with this number add a
note here instead.

- 4.0 tablet: the black top strip now hides when the system status bar is hidden (IcsTheme.applyBarVisibility).
  The right half of the tablet bar now leaves only in real full screen, so it stays on a home screen that just
  hides the status bar.
- IcsFullscreenDetector: a status bar hidden through window insets can stay in the accessibility window list, so
  the inset sensor's "hidden" now counts once it has seen the bar (all themes).
- 4.1 theme with sw >= 600dp: new `themes/icsmr/systembar/Jt41*` written from android-4.1.2_r1 SystemUI
  (system_bar, notification area, notification panel + title + SettingsView, TabletTicker), art imported with a
  `jt_` prefix. `Jt41Theme` picks `Jt41Tablet` or the phone `JbTheme` by screen size. Rows are the existing 4.x
  `JbNotificationRow(Layout)`. The same black top strip as 4.0, with the same hide rule. `JbTab` (the old
  imitation) is no longer reached.
- Differences from AOSP: no single-icon peek (its code exists in 4.1.2 but is never wired up, so this matches);
  no lights-out, menu key or compatibility-zoom button (an accessibility service cannot see when apps ask for
  them); fewer than 5 notification icons on narrow screens so they fit; airplane mode needs root, otherwise its
  settings page opens; the IME button opens Android's keyboard picker.
Not tested on a device.

### v404, second build — 4.1 tablet key icons
The keys drew their icons at full image size (ScaleType.CENTER). AOSP's KeyButtonView keeps ImageView's
FIT_CENTER, which shrinks the 104x62dp art into the 80x48dp key (about 23% smaller). Not tested on a device.

## v404, third build — full screen detection with the notification panel open
- 4.1 tablet panel window is now not focusable (flags 0x1000128). A focused window takes control of the system
  bars on Android, so opening it brought back bars that the app underneath had hidden. Hardware / gesture Back no
  longer closes this panel; the Back key on our bar, the panel's own close paths and tapping outside still do.
- `IcsFullscreenDetector.scan()` (all themes): while a full-screen accessibility overlay is up, a system bar that
  is missing from the window list counts as unknown (the last answer is kept), because the overlay hides the
  windows under it from the list.

## v404, sixth build — fourth and fifth build changes removed
They could keep the bars hidden in apps that are not full screen. Gone: the once-a-second bar check, the inset
sensor override for the navigation bar, and `FsReturn`. Detection is back to the third build.

## v404, seventh build — physical keyboard
- `VolumePanel.onKey` consumed every key on the 4.0–5.1 themes (anything that was not Volume Up counted as
  Volume Down), so typing on a keyboard opened the volume panel. It now only takes Volume Up / Down.

## v405 — brightness in the 4.4 and 4.2–4.3 quick settings
- Version pinned at 405 until the user allows a change.
- `KkQuickSettings` / `JbQuickSettings`: the "Modify system settings" check in `setBrightness` and `flip` was
  inverted. With the permission granted it went to `su` (and opened the permission screen when that failed); without
  it, it tried a write that could not work. Now: permission -> write directly, otherwise root, then the screen.

## v405, second build — bar height on the 4.1 tablet theme
- The system bar was fixed at 48dp, so "Navigation Bar thickness" and "Use system landscape height" did nothing.
  Its window now uses `IcsSettings.navBarThicknessPx`, the bar contents scale with it, and the notification panel
  sits on top of the new height. (The ticker stays 48dp.)

## v405, third build — crash after drawing the correct lock pattern
- `PatternHost.keyguardDone` closed the lock screen synchronously, so `cleanUp()` nulled the pattern screen's
  callback before `reportSuccessfulUnlockAttempt()` ran. It is now posted. Shared by the 1.x–4.1 pattern screens.

## v405, fourth build — crash after a wrong lock pattern
- The pattern screens look resources up by name (`KP.r`), and the strings (`lp23_*`, `lp32_*`, `kg40_*`) were never
  added, so the first use returned id 0 and crashed. Added from each version's AOSP `strings.xml`
  (`res/values/pattern_strings.xml`; 4.1 says "Try again"), plus the three 2.3 idle icons.

## v405, fifth build — slide screen showing through the pattern screen (1.x–4.1)
- `LockScreen.root` is null for these styles, so `showGate` had nothing to hide and both screens drew on top of each
  other. The slide view is now kept in `LockScreen.slide`, hidden while the pattern screen is up, and restored (ring
  reset on 4.0 / 4.1) when the pattern screen is cancelled.

## v405, sixth build — Emergency call button and direct pattern screen
- No Emergency call button without a KliroBox pattern: `LockPatternUtils.isSecure()` (4.2–4.4) no longer counts the
  phone's own system lock.
- 4.0 / 4.1 pattern screen: `LockPatternUtils40.updateEmergencyCallButtonState` was a stub that always hid the
  button; now as in android-4.0.4_r1, with its icons.
- 4.0 / 4.1 with a pattern open straight on the pattern screen (no slide first), as the real keyguard did. 4.2–4.3
  already did this inside `KeyguardHostView`.

## v405, seventh build — no carrier label in quick settings (4.2–4.4)
- As in AOSP `updateCarrierLabelVisibility`, the label belongs to the notification list only. `updateCarrier()` now
  hides it while quick settings is showing and runs right after every flip.

## v406 — version 2.0.1
- versionCode 406, versionName 2.0.1. Pinned at 406 until the user allows a change.
- New option "Select the app opened by Settings button" (Holo dialog with the launcher apps, default: Settings). 4.0-4.1: Interface > Notifications. 4.2-4.3, 4.4, 5.1: Interface > Quick Settings (on 5.1 that screen has only this option). Applies to the Settings buttons of the 4.0 - 5.1 panels, including the tablet ones.
- Lock screen: Home and Recents no longer get past it. The app's own nav bar keys (and the assist gesture) do nothing while locked; after the system's own Home / Recents the lock screen comes straight back (root, or the new "Display over other apps" entry in Lock Screen settings; otherwise Android can delay it about 5 s).
- Navigation Bar: new "Capacitive Keys" option (1.0-2.3 themes only). Replaces the bar with the phone's keys: Dream (1.0-1.6), One (2.0-2.2), S (2.3).
- Capacitive Keys artwork redrawn as our own vector art (tools/keys/*.svg, rendered by tools/keys/render.py); the picture crops are gone.
- Capacitive Keys used to use the key strips from the reference pictures (assets/keys; S from a 1000 px picture), no press highlight; the Dream bar is the same height as the others.
- Capacitive Keys (Dream): removed the gloss from the buttons and the Menu key.
- Capacitive Keys: the trackball works without root on Android 13+ (accessibility D-pad actions); Menu uses the system Menu action on Android 16+.

## v406 — Android 5.1: brightness and settings
- Brightness: the 5.1 slider wrote its own value back as soon as it loaded (never below 10, auto
  brightness off), so picking the theme or opening the shade brightened a screen set to minimum.
  It now writes only when the slider is moved, and goes down to 1.
- 5.1 now follows: status bar thickness and side padding, "hide in full screen" (each bar on its
  own), Mock Signal, the data icon on Wi-Fi, ColorInd, nav bar thickness, swap back/recents, the
  keyboard back arrow, the landscape settings. Changes apply at once.
- Landscape phones get the 5.1 side navigation bar.
- "On but replacing system" no longer leaves the system heads-up off under 5.1, which has no
  popup of its own (replaced by the next point).
- "Heads-up notifications" works again: themes/lollipop/L51Heads is a new port of
  HeadsUpNotificationView from android-5.1.1_r38 on the shade's own notification row and
  SwipeHelper. 10 s decay, 700 ms touch delay, swipe sideways to dismiss, swipe up to snooze the
  app for 60 s, down to open the shade. The notification stays out of the shade while it is up.
  "On but replacing system" turns the system's pop-up off when this one is on.
Not tested on a device.

## v406 — 1.0-2.3 low battery dialog size
- The xhdpi/xxhdpi/xxxhdpi copies of the gf_/gl_ button, popup and divider images were the hdpi
  files, so they drew at half size on dense screens (27dp OK buttons instead of 48dp). Removed;
  Android now scales the hdpi originals.
- The dialog spans the screen width on phones; the popup image supplies the side margins.
Not tested on a device.

