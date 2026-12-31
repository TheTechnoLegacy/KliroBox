.class public final Lcom/techno/technoui/themes/icsmr/systembar/Jt41Theme;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/themes/common/UiTheme;
.source "Jt41Theme.java"

.field private ime:Z

.field private last:[Landroid/service/notification/StatusBarNotification;

.field private svc:Landroid/accessibilityservice/AccessibilityService;

.field private tablet:Z

.field private ui:Lcom/techno/technoui/themes/common/UiTheme;

.method public constructor <init>()V
  .registers 1
  .prologue
  .line 14
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private static isTablet(Landroid/content/Context;)Z
  .registers 3
  .prologue
  .line 21
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object v0
    iget v0, v0, Landroid/content/res/Configuration;->smallestScreenWidthDp:I
    const/16 v1, 600
    if-lt v0, v1, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method public attach(Landroid/accessibilityservice/AccessibilityService;)V
  .registers 4
  .prologue
  .line 26
    iput-object p1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Theme;->svc:Landroid/accessibilityservice/AccessibilityService;
  .line 27
    invoke-static { p1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Theme;->isTablet(Landroid/content/Context;)Z
    move-result v0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Theme;->tablet:Z
  .line 28
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Theme;->tablet:Z
    if-eqz v0, :L3
    new-instance v0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;
    invoke-direct { v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;-><init>()V
  :L0
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Theme;->ui:Lcom/techno/technoui/themes/common/UiTheme;
  .line 29
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Theme;->ui:Lcom/techno/technoui/themes/common/UiTheme;
    invoke-interface { v0, p1 }, Lcom/techno/technoui/themes/common/UiTheme;->attach(Landroid/accessibilityservice/AccessibilityService;)V
  .line 30
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Theme;->ime:Z
    if-eqz v0, :L1
  .line 31
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Theme;->ui:Lcom/techno/technoui/themes/common/UiTheme;
    const/4 v1, 1
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/common/UiTheme;->onImeVisibilityChanged(Z)V
  :L1
  .line 33
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Theme;->last:[Landroid/service/notification/StatusBarNotification;
    if-eqz v0, :L2
  .line 34
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Theme;->ui:Lcom/techno/technoui/themes/common/UiTheme;
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Theme;->last:[Landroid/service/notification/StatusBarNotification;
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/common/UiTheme;->onNotificationsChanged([Landroid/service/notification/StatusBarNotification;)V
  :L2
  .line 36
    return-void
  :L3
  .line 28
    new-instance v0, Lcom/techno/technoui/themes/jellybean/JbTheme;
    invoke-direct { v0 }, Lcom/techno/technoui/themes/jellybean/JbTheme;-><init>()V
    goto :L0
.end method

.method public detach()V
  .registers 2
  .prologue
  .line 40
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Theme;->ui:Lcom/techno/technoui/themes/common/UiTheme;
    if-eqz v0, :L0
  .line 41
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Theme;->ui:Lcom/techno/technoui/themes/common/UiTheme;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/common/UiTheme;->detach()V
  .line 42
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Theme;->ui:Lcom/techno/technoui/themes/common/UiTheme;
  :L0
  .line 44
    return-void
.end method

.method public onConfigurationChanged()V
  .registers 3
  .prologue
  .line 48
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Theme;->ui:Lcom/techno/technoui/themes/common/UiTheme;
    if-nez v0, :L1
  :L0
  .line 57
    return-void
  :L1
  .line 51
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Theme;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Theme;->isTablet(Landroid/content/Context;)Z
    move-result v0
    iget-boolean v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Theme;->tablet:Z
    if-ne v0, v1, :L2
  .line 52
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Theme;->ui:Lcom/techno/technoui/themes/common/UiTheme;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/common/UiTheme;->onConfigurationChanged()V
    goto :L0
  :L2
  .line 54
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Theme;->detach()V
  .line 55
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Theme;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Theme;->attach(Landroid/accessibilityservice/AccessibilityService;)V
    goto :L0
.end method

.method public onImeVisibilityChanged(Z)V
  .registers 3
  .prologue
  .line 61
    iput-boolean p1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Theme;->ime:Z
  .line 62
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Theme;->ui:Lcom/techno/technoui/themes/common/UiTheme;
    if-eqz v0, :L0
  .line 63
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Theme;->ui:Lcom/techno/technoui/themes/common/UiTheme;
    invoke-interface { v0, p1 }, Lcom/techno/technoui/themes/common/UiTheme;->onImeVisibilityChanged(Z)V
  :L0
  .line 65
    return-void
.end method

.method public onNotificationPosted(Landroid/service/notification/StatusBarNotification;)V
  .registers 3
  .prologue
  .line 69
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Theme;->ui:Lcom/techno/technoui/themes/common/UiTheme;
    if-eqz v0, :L0
  .line 70
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Theme;->ui:Lcom/techno/technoui/themes/common/UiTheme;
    invoke-interface { v0, p1 }, Lcom/techno/technoui/themes/common/UiTheme;->onNotificationPosted(Landroid/service/notification/StatusBarNotification;)V
  :L0
  .line 72
    return-void
.end method

.method public onNotificationRemoved(Landroid/service/notification/StatusBarNotification;)V
  .registers 3
  .prologue
  .line 76
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Theme;->ui:Lcom/techno/technoui/themes/common/UiTheme;
    if-eqz v0, :L0
  .line 77
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Theme;->ui:Lcom/techno/technoui/themes/common/UiTheme;
    invoke-interface { v0, p1 }, Lcom/techno/technoui/themes/common/UiTheme;->onNotificationRemoved(Landroid/service/notification/StatusBarNotification;)V
  :L0
  .line 79
    return-void
.end method

.method public onNotificationsChanged([Landroid/service/notification/StatusBarNotification;)V
  .registers 3
  .prologue
  .line 83
    iput-object p1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Theme;->last:[Landroid/service/notification/StatusBarNotification;
  .line 84
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Theme;->ui:Lcom/techno/technoui/themes/common/UiTheme;
    if-eqz v0, :L0
  .line 85
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Theme;->ui:Lcom/techno/technoui/themes/common/UiTheme;
    invoke-interface { v0, p1 }, Lcom/techno/technoui/themes/common/UiTheme;->onNotificationsChanged([Landroid/service/notification/StatusBarNotification;)V
  :L0
  .line 87
    return-void
.end method

.method public onWindowsChanged()V
  .registers 2
  .prologue
  .line 91
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Theme;->ui:Lcom/techno/technoui/themes/common/UiTheme;
    if-eqz v0, :L0
  .line 92
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Theme;->ui:Lcom/techno/technoui/themes/common/UiTheme;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/common/UiTheme;->onWindowsChanged()V
  :L0
  .line 94
    return-void
.end method
