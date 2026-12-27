import os,re,shutil,glob
A='/tmp/aosp51/packages/SystemUI/src/com/android/systemui/'
K='/tmp/aosp51/packages/SystemUI/src/'
O='/tmp/p51/gen/com/techno/technoui/p51/'
shutil.rmtree('/tmp/p51/gen',ignore_errors=True)
files='''ExpandHelper SwipeHelper Gefingerpoken FontSizeUtils
statusbar/stack/AmbientState statusbar/stack/AnimationFilter statusbar/stack/NotificationStackScrollLayout statusbar/stack/PiecewiseLinearIndentationFunctor
statusbar/stack/StackIndentationFunctor statusbar/stack/StackScrollAlgorithm statusbar/stack/StackScrollState statusbar/stack/StackStateAnimator
statusbar/ExpandableView statusbar/ExpandableOutlineView statusbar/ActivatableNotificationView statusbar/ExpandableNotificationRow statusbar/NotificationContentView
statusbar/NotificationBackgroundView statusbar/StackScrollerDecorView statusbar/DismissView statusbar/EmptyShadeView statusbar/SpeedBumpView
statusbar/NotificationOverflowContainer statusbar/NotificationOverflowIconsView statusbar/FlingAnimationUtils statusbar/StatusBarState statusbar/AlphaOptimizedView
statusbar/AlphaImageView statusbar/AlphaOptimizedFrameLayout statusbar/AlphaOptimizedImageView statusbar/policy/ScrollAdapter
statusbar/phone/PanelView statusbar/phone/NotificationPanelView statusbar/phone/StatusBarHeaderView statusbar/phone/NotificationsQuickSettingsContainer
statusbar/phone/ObservableScrollView statusbar/phone/VelocityTrackerFactory statusbar/phone/VelocityTrackerInterface statusbar/phone/PlatformVelocityTracker
statusbar/phone/NoisyVelocityTracker statusbar/phone/KeyguardClockPositionAlgorithm
statusbar/policy/BatteryController statusbar/policy/Listenable statusbar/policy/NextAlarmController
qs/QSPanel qs/QSTile qs/QSTileView qs/QSContainer qs/QSDetailClipper qs/QSDetailItems qs/QSDualTileLabel qs/SignalTileView qs/PseudoGridView
settings/ToggleSlider settings/ToggleSeekBar statusbar/phone/BounceInterpolator statusbar/DismissViewButton statusbar/policy/DateView statusbar/policy/SplitClockView'''.split()
exec(open('/tmp/p51/edits.py').read())
for f in files:
    src=A+f+'.java'
    if not os.path.exists(src): print('missing',f); continue
    s=open(src).read()
    s=re.sub(r'com\.android\.systemui','com.techno.technoui.p51',s)
    s=re.sub(r'com\.android\.keyguard','com.techno.technoui.p51.keyguard',s)
    s=edit(f,s)
    os.makedirs(os.path.dirname(O+f),exist_ok=True)
    open(O+f+'.java','w').write(s)
