import re
P='com.techno.technoui.p51.'
def cut_between(s,start,end):
    a=s.index(start); b=s.index(end,a)
    return s[:a]+s[b:]
def edit(f,s):
    s=s.replace('import android.util.MathUtils;','import %sMathUtils;'%P)
    s=s.replace('import static android.util.Pools.SynchronizedPool;','import static %sPools.SynchronizedPool;'%P)
    s=s.replace('import android.util.Pools;','import %sPools;'%P)
    s=s.replace('import com.android.internal.util.NotificationColorUtil;','import %sNotificationColorUtil;'%P)
    s=s.replace('import com.android.internal.util.UserIcons;','')
    s=s.replace('com.android.internal.R.id.right_icon','getResources().getIdentifier("right_icon","id","android")')
    s=s.replace('com.android.internal.R.id.icon','android.R.id.icon')
    s=s.replace('com.android.internal.R.dimen.status_bar_icon_size','R.dimen.status_bar_icon_size')
    s=s.replace('com.android.internal.R.dimen.status_bar_height','R.dimen.status_bar_height')
    s=s.replace('com.android.internal.R.string.emergency_calls_only','R.string.emergency_calls_only')
    if f=='qs/QSTile':
        a=s.index('        BluetoothController getBluetoothController();')
        b=s.index('        public interface Callback {',a)
        s=s[:a]+s[b:]
        s=re.sub(r'import [\w.]+\.statusbar\.policy\.\w+Controller;\n','',s)
        s=re.sub(r'import [\w.]+\.statusbar\.policy\.KeyguardMonitor;\n','',s)
    s=s.replace('import android.annotation.Nullable;','').replace('@Nullable ','')
    s=s.replace('isLayoutRtl()','(getLayoutDirection() == LAYOUT_DIRECTION_RTL)')
    s=s.replace('Intent.ACTION_USER_SWITCHED','"android.intent.action.USER_SWITCHED"')
    s=s.replace('PowerManager.ACTION_POWER_SAVE_MODE_CHANGING','"android.os.action.POWER_SAVE_MODE_CHANGING"')
    s=s.replace('PowerManager.EXTRA_POWER_SAVE_MODE','"mode"')
    if f=='statusbar/policy/NextAlarmController':
        s=s.replace('context.registerReceiverAsUser(this, UserHandle.ALL, filter, null, null);','context.registerReceiver(this, filter);')
        s=s.replace('getNextAlarmClock(UserHandle.USER_CURRENT)','getNextAlarmClock()')
    s=s.replace('mAppearAnimationFilter.setColor(sourceColor);','mAppearAnimationFilter = new PorterDuffColorFilter(sourceColor, PorterDuff.Mode.SRC_ATOP);').replace('final PorterDuffColorFilter mAppearAnimationFilter','PorterDuffColorFilter mAppearAnimationFilter')
    s=s.replace('v.set(notification.icon.getStatusBarIcon());','v.setImageDrawable(notification.icon.getDrawable());')
    if f.startswith('statusbar'):
        s=s.replace('mContext.getDrawable(','getContext().getDrawable(')
    if f=='statusbar/stack/NotificationStackScrollLayout':
        s=s.replace('mScrollX = scrollX;','setScrollX(scrollX);').replace('invalidateParentIfNeeded();','')
        s=re.sub(r'\bmScrollX\b','getScrollX()',s); s=re.sub(r'\bmScrollY\b','getScrollY()',s)
        s=s.replace('protected void onViewRemoved(View child)','public void onViewRemoved(View child)').replace('protected void onViewAdded(View child)','public void onViewAdded(View child)')
    s=s.replace('mPaddingBottom - mPaddingTop','getPaddingBottom() - getPaddingTop()')
    s=s.replace('import com.techno.technoui.p51.statusbar.GestureRecorder;','import com.techno.technoui.p51.statusbar.phone.GestureRecorder;')
    if f=='statusbar/phone/StatusBarHeaderView':
        s=s.replace('showIntent != null && showIntent.isActivity()','showIntent != null')
        s=s.replace('mActivityStarter.startActivity(showIntent.getIntent(), true /* dismissShade */);','try { showIntent.send(); } catch (android.app.PendingIntent.CanceledException ignored) {}')
    if f=='statusbar/DismissViewButton':
        s=s.replace('import android.view.ViewRootImpl;','').replace('mParent','getParent()')
        s=re.sub(r'ViewRootImpl\.[\w.]+\([^;]*\);','',s)
    if f=='qs/PseudoGridView':
        a=s.index('        final TypedArray a = context.obtainStyledAttributes(')
        b=s.index('a.recycle();',a)+len('a.recycle();')
        d='getResources().getDisplayMetrics().density'
        s=s[:a]+'        mNumColumns = 3;\n        mVerticalSpacing = Math.round(4 * '+d+');\n        mHorizontalSpacing = Math.round(4 * '+d+');'+s[b:]
    if f=='settings/ToggleSlider':
        # drop only the styled-attribute lookup (the label text); the findViewById lines must stay
        for pat in (r'final TypedArray a = context\.obtainStyledAttributes\([^;]*;',
                    r'mLabel\.setText\(a\.getString\([^;]*;', r'a\.recycle\(\);'):
            s,n=re.subn(pat,'',s); assert n==1,pat
    if f=='statusbar/phone/NotificationsQuickSettingsContainer':
        # the keyguard user switcher is not ported, so its ViewStub is absent
        old='userSwitcher.setOnInflateListener(this);'
        assert old in s
        s=s.replace(old,'if (userSwitcher != null) userSwitcher.setOnInflateListener(this);')
    if f=='statusbar/policy/DateView':
        a=s.index('        TypedArray a = context.getTheme().obtainStyledAttributes(')
        b=s.index('        if (mDatePattern == null) {',a)
        s=s[:a]+'        mDatePattern = attrs == null ? null : attrs.getAttributeValue(null, "datePattern");\n        if (mDatePattern != null && mDatePattern.startsWith("@")) mDatePattern = null;\n'+s[b:]
        s=s.replace('R.string.system_ui_date_pattern','R.string.abbrev_wday_month_day_no_year_alarm')
        s=s.replace('import android.content.res.TypedArray;','')
    if f=='statusbar/policy/SplitClockView':
        s=s.replace('getContext().registerReceiverAsUser(mIntentReceiver, UserHandle.ALL, filter, null, null);','getContext().registerReceiver(mIntentReceiver, filter);')
        s=s.replace('mTimeView.setShowCurrentUserTime(true);','').replace('mAmPmView.setShowCurrentUserTime(true);','')
        a=s.index('        String formatString = DateFormat.getTimeFormatString(');b=s.index('        int index = getAmPmPartEndIndex',a)
        s=s[:a]+'        String formatString = DateFormat.getBestDateTimePattern(java.util.Locale.getDefault(), DateFormat.is24HourFormat(getContext()) ? "Hm" : "hma");\n'+s[b:]
        s=s.replace('import android.app.ActivityManager;','').replace('import android.os.UserHandle;','')
    return s
