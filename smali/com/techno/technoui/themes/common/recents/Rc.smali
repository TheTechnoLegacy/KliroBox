.class public final Lcom/techno/technoui/themes/common/recents/Rc;
.super Ljava/lang/Object;
.source "Rc.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static enabled(Landroid/content/Context;)Z
    .locals 4

    .prologue
    const/4 v0, 0x0

    .line 16
    :try_start_0
    invoke-static {p0}, Lcom/techno/technoui/themes/common/recents/Rc;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "recents_use"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    .line 18
    :goto_0
    return v0

    .line 17
    :catch_0
    move-exception v1

    goto :goto_0
.end method

.method public static onEvent(Landroid/accessibilityservice/AccessibilityService;Landroid/view/accessibility/AccessibilityEvent;)V
    .locals 2

    .prologue
    .line 56
    :try_start_0
    invoke-static {}, Lcom/techno/technoui/themes/common/systembar/Flag;->watch()V

    .line 57
    invoke-static {}, Lcom/techno/technoui/themes/common/systembar/Flag;->refresh()V

    .line 58
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getEventType()I

    move-result v0

    const/16 v1, 0x20

    if-ne v0, v1, :cond_0

    .line 59
    invoke-static {p0, p1}, Lcom/techno/technoui/themes/common/recents/RcStore;->onWindow(Landroid/accessibilityservice/AccessibilityService;Landroid/view/accessibility/AccessibilityEvent;)V

    .line 61
    :cond_0
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getEventType()I

    move-result v0

    const/16 v1, 0x40

    if-ne v0, v1, :cond_1

    .line 62
    invoke-static {}, Lcom/techno/technoui/themes/common/systembar/Flag;->tick()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 67
    :cond_1
    :goto_0
    return-void

    .line 64
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public static perform(Landroid/accessibilityservice/AccessibilityService;I)Z
    .locals 4

    # locked: Home (2) and Recents (3) stay on the lock screen
    const/4 v0, 0x2

    if-eq p1, v0, :locked_check

    const/4 v0, 0x3

    if-ne p1, v0, :locked_go

    :locked_check
    invoke-static {}, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->holding()Z

    move-result v0

    if-eqz v0, :locked_go

    invoke-static {}, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->stay()V

    const/4 v0, 0x1

    return v0

    :locked_go

    invoke-static {p0, p1}, Lcom/techno/technoui/themes/common/recents/RcStyle;->perform(Landroid/accessibilityservice/AccessibilityService;I)Z

    move-result v3

    if-eqz v3, :rcs_go

    return v3

    :rcs_go
    invoke-static {p0, p1}, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->perform(Landroid/accessibilityservice/AccessibilityService;I)Z
    move-result v3
    if-eqz v3, :g23_go
    return v3
    :g23_go

    .prologue
    const/4 v0, 0x1

    .line 33
    :try_start_0
    invoke-static {}, Lcom/techno/technoui/themes/common/recents/RcPanel;->isShowing()Z

    move-result v1

    .line 34
    const/4 v2, 0x3

    if-ne p1, v2, :cond_2

    if-nez v1, :cond_0

    invoke-static {p0}, Lcom/techno/technoui/themes/common/recents/Rc;->enabled(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 35
    :cond_0
    invoke-static {p0}, Lcom/techno/technoui/themes/common/recents/RcPanel;->toggle(Landroid/accessibilityservice/AccessibilityService;)V

    .line 51
    :cond_1
    :goto_0
    return v0

    .line 38
    :cond_2
    if-eqz v1, :cond_3

    .line 39
    invoke-static {}, Lcom/techno/technoui/themes/common/recents/RcPanel;->hide()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 40
    if-eq p1, v0, :cond_1

    .line 51
    :cond_3
    :goto_1
    invoke-virtual {p0, p1}, Landroid/accessibilityservice/AccessibilityService;->performGlobalAction(I)Z

    move-result v0

    goto :goto_0

    .line 44
    :catch_0
    move-exception v0

    .line 46
    :try_start_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Recents error: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    .line 47
    :catch_1
    move-exception v0

    goto :goto_1
.end method

.method public static root(Landroid/content/Context;)Z
    .locals 4

    .prologue
    .line 24
    :try_start_0
    const-string v0, "root"

    invoke-static {p0}, Lcom/techno/technoui/themes/common/recents/Rc;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "system_bar_method"

    const-string v3, "root"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    .line 26
    :goto_0
    return v0

    .line 25
    :catch_0
    move-exception v0

    .line 26
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public static sp(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 1

    .prologue
    .line 11
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method
