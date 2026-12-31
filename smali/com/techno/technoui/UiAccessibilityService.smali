.class public Lcom/techno/technoui/UiAccessibilityService;
.super Landroid/accessibilityservice/AccessibilityService;
.source "UiAccessibilityService.java"


# static fields
.field public static instance:Lcom/techno/technoui/UiAccessibilityService;


# instance fields
.field private imeShown:Z

.field private prefListener:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

.field private theme:Lcom/techno/technoui/themes/common/UiTheme;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 15
    invoke-direct {p0}, Landroid/accessibilityservice/AccessibilityService;-><init>()V

    return-void
.end method

.method private checkIme()V
    .locals 5

    .prologue
    .line 59
    const/4 v0, 0x0

    .line 61
    :try_start_0
    invoke-virtual {p0}, Lcom/techno/technoui/UiAccessibilityService;->getWindows()Ljava/util/List;

    move-result-object v1

    .line 62
    if-eqz v1, :cond_1

    .line 63
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    move-result-object v2

    move v1, v0

    :goto_0
    :try_start_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/accessibility/AccessibilityWindowInfo;

    .line 64
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityWindowInfo;->getType()I

    move-result v3

    const/4 v4, 0x2

    if-ne v3, v4, :cond_0

    .line 65
    const/4 v1, 0x1

    .line 67
    :cond_0
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityWindowInfo;->recycle()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 70
    :catch_0
    move-exception v0

    move v0, v1

    .line 72
    :cond_1
    :goto_1
    iget-boolean v1, p0, Lcom/techno/technoui/UiAccessibilityService;->imeShown:Z

    if-eq v0, v1, :cond_2

    .line 73
    iput-boolean v0, p0, Lcom/techno/technoui/UiAccessibilityService;->imeShown:Z

    .line 74
    iget-object v1, p0, Lcom/techno/technoui/UiAccessibilityService;->theme:Lcom/techno/technoui/themes/common/UiTheme;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/techno/technoui/UiAccessibilityService;->theme:Lcom/techno/technoui/themes/common/UiTheme;

    invoke-interface {v1, v0}, Lcom/techno/technoui/themes/common/UiTheme;->onImeVisibilityChanged(Z)V

    .line 76
    :cond_2
    return-void

    .line 70
    :catch_1
    move-exception v1

    goto :goto_1

    :cond_3
    move v0, v1

    goto :goto_1
.end method


# virtual methods
.method public applyTheme()V
    .locals 3

    iget-object v0, p0, Lcom/techno/technoui/UiAccessibilityService;->theme:Lcom/techno/technoui/themes/common/UiTheme;

    if-eqz v0, :cond_0

    :try_start_0
    invoke-interface {v0}, Lcom/techno/technoui/themes/common/UiTheme;->detach()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_3

    :cond_0
    :goto_0
    invoke-static {p0}, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "theme"

    const-string v2, "android_40"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "android_51"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    new-instance v0, Lcom/techno/technoui/themes/lollipop/L51Theme;

    invoke-direct {v0}, Lcom/techno/technoui/themes/lollipop/L51Theme;-><init>()V

    goto :goto_1

    :cond_1
    const-string v1, "android_44"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    new-instance v0, Lcom/techno/technoui/themes/keylimepie/KkTheme;

    invoke-direct {v0}, Lcom/techno/technoui/themes/keylimepie/KkTheme;-><init>()V

    goto :goto_1

    :cond_2
    const-string v1, "android_23"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    new-instance v0, Lcom/techno/technoui/themes/gingerbread/GbTheme;

    invoke-direct {v0}, Lcom/techno/technoui/themes/gingerbread/GbTheme;-><init>()V

    goto :goto_1

    :cond_3
    const-string v1, "android_10_22"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    new-instance v0, Lcom/techno/technoui/themes/eclair/FyTheme;

    invoke-direct {v0}, Lcom/techno/technoui/themes/eclair/FyTheme;-><init>()V

    goto :goto_1

    :cond_4
    const-string v1, "android_32"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :hc_no

    new-instance v0, Lcom/techno/technoui/themes/honeycomb/H32Theme;

    invoke-direct {v0}, Lcom/techno/technoui/themes/honeycomb/H32Theme;-><init>()V

    goto :goto_1

    :hc_no
    invoke-static {v0}, Lcom/techno/technoui/themes/common/systembar/SysBar;->jb(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-static {p0}, Lcom/techno/technoui/themes/common/systembar/SysBar;->v41(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :jb_plain

    new-instance v0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Theme;

    invoke-direct {v0}, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Theme;-><init>()V

    goto :goto_1

    :jb_plain
    new-instance v0, Lcom/techno/technoui/themes/jellybean/JbTheme;

    invoke-direct {v0}, Lcom/techno/technoui/themes/jellybean/JbTheme;-><init>()V

    goto :goto_1

    :cond_5
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;

    invoke-direct {v0}, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;-><init>()V

    :goto_1
    iput-object v0, p0, Lcom/techno/technoui/UiAccessibilityService;->theme:Lcom/techno/technoui/themes/common/UiTheme;

    :try_start_1
    invoke-interface {v0, p0}, Lcom/techno/technoui/themes/common/UiTheme;->attach(Landroid/accessibilityservice/AccessibilityService;)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    :goto_2
    sget-object v0, Lcom/techno/technoui/UiNotificationListener;->instance:Lcom/techno/technoui/UiNotificationListener;

    if-eqz v0, :cond_6

    :try_start_2
    invoke-virtual {v0}, Lcom/techno/technoui/UiNotificationListener;->push()V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_4

    :cond_6
    :goto_3
    return-void

    :catch_0
    move-exception v1

    invoke-static {v1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "TechnoUI"

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v0, 0x258

    if-le v2, v0, :cond_7

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    :cond_7
    const/4 v2, 0x1

    invoke-static {p0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    iget-object v0, p0, Lcom/techno/technoui/UiAccessibilityService;->theme:Lcom/techno/technoui/themes/common/UiTheme;

    :try_start_3
    invoke-interface {v0}, Lcom/techno/technoui/themes/common/UiTheme;->detach()V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_1

    :goto_4
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;

    invoke-direct {v0}, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;-><init>()V

    iput-object v0, p0, Lcom/techno/technoui/UiAccessibilityService;->theme:Lcom/techno/technoui/themes/common/UiTheme;

    :try_start_4
    invoke-interface {v0, p0}, Lcom/techno/technoui/themes/common/UiTheme;->attach(Landroid/accessibilityservice/AccessibilityService;)V
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_2

    :catch_1
    move-exception v0

    goto :goto_4

    :catch_2
    move-exception v0

    goto :goto_2

    :catch_3
    move-exception v0

    goto/16 :goto_0

    :catch_4
    move-exception v0

    goto :goto_3
.end method

.method public onAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V
    .locals 3

    invoke-static {p1}, Lcom/techno/technoui/themes/common/sound/SoundFx;->onEvent(Landroid/view/accessibility/AccessibilityEvent;)V

    invoke-static {p0, p1}, Lcom/techno/technoui/themes/keylimepie/statusbar/KkAuto;->onEvent(Landroid/content/Context;Landroid/view/accessibility/AccessibilityEvent;)V

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getEventType()I

    move-result v0

    const/16 v1, 0x20

    if-ne v0, v1, :cond_0

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v1

    if-eqz v1, :cond_0

    const-string v2, "com.android.systemui"

    invoke-virtual {v2, v1}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getClassName()Ljava/lang/CharSequence;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Notification"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-static {p0}, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->blockSystemShade(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_0

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v2, v1, :cond_0

    const/16 v1, 0xf

    invoke-virtual {p0, v1}, Lcom/techno/technoui/UiAccessibilityService;->performGlobalAction(I)Z

    :cond_0
    invoke-static {p0, p1}, Lcom/techno/technoui/themes/common/recents/Rc;->onEvent(Landroid/accessibilityservice/AccessibilityService;Landroid/view/accessibility/AccessibilityEvent;)V

    .prologue
    .line 49
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getEventType()I

    move-result v0

    .line 50
    const/high16 v1, 0x400000

    if-eq v0, v1, :cond_1

    const/16 v1, 0x20

    if-ne v0, v1, :cond_2

    .line 52
    :cond_1
    invoke-direct {p0}, Lcom/techno/technoui/UiAccessibilityService;->checkIme()V

    .line 53
    iget-object v0, p0, Lcom/techno/technoui/UiAccessibilityService;->theme:Lcom/techno/technoui/themes/common/UiTheme;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/techno/technoui/UiAccessibilityService;->theme:Lcom/techno/technoui/themes/common/UiTheme;

    invoke-interface {v0}, Lcom/techno/technoui/themes/common/UiTheme;->onWindowsChanged()V

    .line 55
    :cond_2
    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 1

    .prologue
    .line 43
    invoke-super {p0, p1}, Landroid/accessibilityservice/AccessibilityService;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 44
    iget-object v0, p0, Lcom/techno/technoui/UiAccessibilityService;->theme:Lcom/techno/technoui/themes/common/UiTheme;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/techno/technoui/UiAccessibilityService;->theme:Lcom/techno/technoui/themes/common/UiTheme;

    invoke-interface {v0}, Lcom/techno/technoui/themes/common/UiTheme;->onConfigurationChanged()V

    .line 45
    :cond_0
    return-void
.end method

.method public onInterrupt()V
    .locals 0

    .prologue
    .line 78
    return-void
.end method

.method protected onKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 1

    invoke-static {p0, p1}, Lcom/techno/technoui/themes/common/volume/VolumePanel;->onKey(Landroid/accessibilityservice/AccessibilityService;Landroid/view/KeyEvent;)Z

    move-result v0

    return v0
.end method

.method public onNotificationPosted(Landroid/service/notification/StatusBarNotification;)V
    .locals 1

    .prologue
    .line 34
    iget-object v0, p0, Lcom/techno/technoui/UiAccessibilityService;->theme:Lcom/techno/technoui/themes/common/UiTheme;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/techno/technoui/UiAccessibilityService;->theme:Lcom/techno/technoui/themes/common/UiTheme;

    invoke-interface {v0, p1}, Lcom/techno/technoui/themes/common/UiTheme;->onNotificationPosted(Landroid/service/notification/StatusBarNotification;)V

    .line 35
    :cond_0
    return-void
.end method

.method public onNotificationRemoved(Landroid/service/notification/StatusBarNotification;)V
    .locals 1

    .prologue
    .line 38
    iget-object v0, p0, Lcom/techno/technoui/UiAccessibilityService;->theme:Lcom/techno/technoui/themes/common/UiTheme;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/techno/technoui/UiAccessibilityService;->theme:Lcom/techno/technoui/themes/common/UiTheme;

    invoke-interface {v0, p1}, Lcom/techno/technoui/themes/common/UiTheme;->onNotificationRemoved(Landroid/service/notification/StatusBarNotification;)V

    .line 39
    :cond_0
    return-void
.end method

.method public onNotificationsChanged([Landroid/service/notification/StatusBarNotification;)V
    .locals 1

    invoke-static {p1}, Lcom/techno/technoui/themes/common/notification/NotifFilter;->filter([Landroid/service/notification/StatusBarNotification;)[Landroid/service/notification/StatusBarNotification;

    move-result-object p1

    .prologue
    .line 30
    iget-object v0, p0, Lcom/techno/technoui/UiAccessibilityService;->theme:Lcom/techno/technoui/themes/common/UiTheme;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/techno/technoui/UiAccessibilityService;->theme:Lcom/techno/technoui/themes/common/UiTheme;

    invoke-interface {v0, p1}, Lcom/techno/technoui/themes/common/UiTheme;->onNotificationsChanged([Landroid/service/notification/StatusBarNotification;)V

    .line 31
    :cond_0
    return-void
.end method

.method protected onServiceConnected()V
    .locals 3

    invoke-super {p0}, Landroid/accessibilityservice/AccessibilityService;->onServiceConnected()V

    sput-object p0, Lcom/techno/technoui/UiAccessibilityService;->instance:Lcom/techno/technoui/UiAccessibilityService;

    invoke-virtual {p0}, Lcom/techno/technoui/UiAccessibilityService;->applyTheme()V

    new-instance v0, Lcom/techno/technoui/UiAccessibilityService$Prefs;

    invoke-direct {v0, p0}, Lcom/techno/technoui/UiAccessibilityService$Prefs;-><init>(Lcom/techno/technoui/UiAccessibilityService;)V

    iput-object v0, p0, Lcom/techno/technoui/UiAccessibilityService;->prefListener:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    invoke-static {p0}, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1, v0}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    invoke-direct {p0}, Lcom/techno/technoui/UiAccessibilityService;->checkIme()V

    invoke-static {p0}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->start(Landroid/accessibilityservice/AccessibilityService;)V

    invoke-static {p0}, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->start(Landroid/accessibilityservice/AccessibilityService;)V

    invoke-static {p0}, Lcom/techno/technoui/themes/common/sound/SoundFx;->start(Landroid/content/Context;)V

    return-void
.end method

.method public onUnbind(Landroid/content/Intent;)Z
    .locals 3

    .prologue
    invoke-static {}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->stop()V

    invoke-static {}, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->stop()V

    invoke-static {}, Lcom/techno/technoui/themes/common/sound/SoundFx;->stop()V

    iget-object v0, p0, Lcom/techno/technoui/UiAccessibilityService;->prefListener:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    if-eqz v0, :cond_0

    :try_start_0
    invoke-static {p0}, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1, v0}, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/techno/technoui/UiAccessibilityService;->prefListener:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 82
    iget-object v0, p0, Lcom/techno/technoui/UiAccessibilityService;->theme:Lcom/techno/technoui/themes/common/UiTheme;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/techno/technoui/UiAccessibilityService;->theme:Lcom/techno/technoui/themes/common/UiTheme;

    invoke-interface {v0}, Lcom/techno/technoui/themes/common/UiTheme;->detach()V

    .line 83
    :cond_1
    invoke-static {p0, v1}, Lcom/techno/technoui/themes/common/notification/IcsHeadsUp;->apply(Landroid/content/Context;Z)V

    .line 84
    iput-object v2, p0, Lcom/techno/technoui/UiAccessibilityService;->theme:Lcom/techno/technoui/themes/common/UiTheme;

    .line 85
    sput-object v2, Lcom/techno/technoui/UiAccessibilityService;->instance:Lcom/techno/technoui/UiAccessibilityService;

    .line 86
    iput-boolean v1, p0, Lcom/techno/technoui/UiAccessibilityService;->imeShown:Z

    .line 87
    invoke-super {p0, p1}, Landroid/accessibilityservice/AccessibilityService;->onUnbind(Landroid/content/Intent;)Z

    move-result v0

    return v0

    :catch_0
    move-exception v0

    goto :goto_0
.end method
