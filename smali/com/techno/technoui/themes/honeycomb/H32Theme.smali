.class public Lcom/techno/technoui/themes/honeycomb/H32Theme;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/themes/common/UiTheme;
.source "H32Theme.java"

.field bar:Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;

.field fs:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;

.field final fsl:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector$Listener;

.field hidden:Z

.field final host:Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Host;

.field ime:Z

.field last:[Landroid/service/notification/StatusBarNotification;

.field panel:Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;

.field phone:Z

.field ppanel:Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;

.field pstatus:Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;

.field recents:Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;

.field status:Lcom/techno/technoui/themes/honeycomb/notification/H32Status;

.field svc:Landroid/accessibilityservice/AccessibilityService;

.field final touchToPanel:Landroid/view/View$OnTouchListener;

.field wm:Landroid/view/WindowManager;

.method public constructor <init>()V
  .registers 2
  .prologue
  .line 15
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 24
    new-instance v0, Lcom/techno/technoui/themes/honeycomb/H32Theme$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/honeycomb/H32Theme$1;-><init>(Lcom/techno/technoui/themes/honeycomb/H32Theme;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->touchToPanel:Landroid/view/View$OnTouchListener;
  .line 35
    new-instance v0, Lcom/techno/technoui/themes/honeycomb/H32Theme$2;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/honeycomb/H32Theme$2;-><init>(Lcom/techno/technoui/themes/honeycomb/H32Theme;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->host:Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Host;
  .line 90
    new-instance v0, Lcom/techno/technoui/themes/honeycomb/H32Theme$3;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/honeycomb/H32Theme$3;-><init>(Lcom/techno/technoui/themes/honeycomb/H32Theme;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->fsl:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector$Listener;
    return-void
.end method

.method public attach(Landroid/accessibilityservice/AccessibilityService;)V
  .catch Ljava/lang/Throwable; { :L5 .. :L6 } :L7
  .registers 6
  .prologue
    const/4 v1, 0
  .line 99
    iput-object p1, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->svc:Landroid/accessibilityservice/AccessibilityService;
  .line 100
    const-string v0, "window"
    invoke-virtual { p1, v0 }, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/WindowManager;
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->wm:Landroid/view/WindowManager;
  .line 101
    invoke-virtual { p1 }, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object v0
    iget v0, v0, Landroid/content/res/Configuration;->smallestScreenWidthDp:I
    const/16 v2, 600
    if-ge v0, v2, :L2
    const/4 v0, 1
  :L0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->phone:Z
  .line 102
    new-instance v0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;
    invoke-direct { v0, p1 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->status:Lcom/techno/technoui/themes/honeycomb/notification/H32Status;
  .line 103
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->phone:Z
    if-eqz v0, :L3
  .line 104
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/honeycomb/H32Theme;->attachPhone(Landroid/accessibilityservice/AccessibilityService;)V
  :L1
  .line 137
    return-void
  :L2
    move v0, v1
  .line 101
    goto :L0
  :L3
  .line 107
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->status:Lcom/techno/technoui/themes/honeycomb/notification/H32Status;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->start()V
  .line 108
    new-instance v0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->status:Lcom/techno/technoui/themes/honeycomb/notification/H32Status;
    invoke-direct { v0, p1, v2 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;-><init>(Landroid/accessibilityservice/AccessibilityService;Lcom/techno/technoui/themes/honeycomb/notification/H32Status;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->panel:Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;
  .line 109
    new-instance v0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;
    invoke-direct { v0, p1 }, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;-><init>(Landroid/accessibilityservice/AccessibilityService;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->recents:Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;
  .line 110
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->panel:Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;
    new-instance v2, Lcom/techno/technoui/themes/honeycomb/H32Theme$4;
    invoke-direct { v2, p0 }, Lcom/techno/technoui/themes/honeycomb/H32Theme$4;-><init>(Lcom/techno/technoui/themes/honeycomb/H32Theme;)V
    iput-object v2, v0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->onOpened:Ljava/lang/Runnable;
  .line 118
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->panel:Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;
    new-instance v2, Lcom/techno/technoui/themes/honeycomb/H32Theme$5;
    invoke-direct { v2, p0 }, Lcom/techno/technoui/themes/honeycomb/H32Theme$5;-><init>(Lcom/techno/technoui/themes/honeycomb/H32Theme;)V
    iput-object v2, v0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->onClosed:Ljava/lang/Runnable;
  .line 126
    invoke-static { p1 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->isNavBarEnabled(Landroid/content/Context;)Z
    move-result v0
    if-nez v0, :L4
    invoke-static { p1 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->isStatusBarEnabled(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L6
  :L4
  .line 127
    new-instance v0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->host:Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Host;
    iget-object v3, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->status:Lcom/techno/technoui/themes/honeycomb/notification/H32Status;
    invoke-direct { v0, p1, v2, v3, v1 }, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;-><init>(Landroid/accessibilityservice/AccessibilityService;Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Host;Lcom/techno/technoui/themes/honeycomb/notification/H32Status;Z)V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->bar:Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;
  :L5
  .line 129
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->wm:Landroid/view/WindowManager;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->bar:Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;
    invoke-static { p1 }, Lcom/techno/technoui/themes/honeycomb/H32R;->barParams(Landroid/content/Context;)Landroid/view/WindowManager$LayoutParams;
    move-result-object v2
    invoke-interface { v0, v1, v2 }, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L6
  .line 134
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/H32Theme;->bar_feed()V
  .line 135
    new-instance v0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->fsl:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector$Listener;
    invoke-direct { v0, p1, v1 }, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;-><init>(Landroid/content/Context;Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector$Listener;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->fs:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;
  .line 136
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->fs:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->attach()V
    goto :L1
  :L7
  .line 130
    move-exception v0
  .line 131
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->bar:Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;
    goto :L6
.end method

.method attachPhone(Landroid/accessibilityservice/AccessibilityService;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L5
  .catch Ljava/lang/Throwable; { :L3 .. :L4 } :L6
  .registers 7
  .prologue
    const/4 v4, 0
  .line 141
    new-instance v0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;
    invoke-direct { v0, p1 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;-><init>(Landroid/accessibilityservice/AccessibilityService;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->ppanel:Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;
  .line 142
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->ppanel:Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->attach()V
  .line 143
    invoke-static { p1 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->isStatusBarEnabled(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L2
  .line 144
    new-instance v0, Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;
    invoke-direct { v0, p1 }, Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;-><init>(Landroid/accessibilityservice/AccessibilityService;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->pstatus:Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;
  :L0
  .line 146
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->wm:Landroid/view/WindowManager;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->pstatus:Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;
    invoke-static { p1 }, Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;->windowParams(Landroid/content/Context;)Landroid/view/WindowManager$LayoutParams;
    move-result-object v2
    invoke-interface { v0, v1, v2 }, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L1
  .line 150
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->pstatus:Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;
    if-eqz v0, :L2
  .line 151
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->pstatus:Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->touchToPanel:Landroid/view/View$OnTouchListener;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;->setTouchListener(Landroid/view/View$OnTouchListener;)V
  :L2
  .line 154
    invoke-static { p1 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->isNavBarEnabled(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L4
  .line 155
    new-instance v0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->host:Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Host;
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->status:Lcom/techno/technoui/themes/honeycomb/notification/H32Status;
    const/4 v3, 1
    invoke-direct { v0, p1, v1, v2, v3 }, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;-><init>(Landroid/accessibilityservice/AccessibilityService;Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Host;Lcom/techno/technoui/themes/honeycomb/notification/H32Status;Z)V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->bar:Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;
  :L3
  .line 157
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->wm:Landroid/view/WindowManager;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->bar:Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;
    invoke-static { p1 }, Lcom/techno/technoui/themes/honeycomb/H32R;->barParams(Landroid/content/Context;)Landroid/view/WindowManager$LayoutParams;
    move-result-object v2
    invoke-interface { v0, v1, v2 }, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L4
  .line 162
    new-instance v0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;
    invoke-direct { v0, p1 }, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;-><init>(Landroid/accessibilityservice/AccessibilityService;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->recents:Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;
  .line 163
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/H32Theme;->bar_feed()V
  .line 164
    new-instance v0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->fsl:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector$Listener;
    invoke-direct { v0, p1, v1 }, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;-><init>(Landroid/content/Context;Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector$Listener;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->fs:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;
  .line 165
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->fs:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->attach()V
  .line 166
    return-void
  :L5
  .line 147
    move-exception v0
  .line 148
    iput-object v4, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->pstatus:Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;
    goto :L1
  :L6
  .line 158
    move-exception v0
  .line 159
    iput-object v4, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->bar:Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;
    goto :L4
.end method

.method bar_feed()V
  .registers 3
  .prologue
  .line 169
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->phone:Z
    if-eqz v0, :L2
  .line 170
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->pstatus:Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;
    if-eqz v0, :L0
  .line 171
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->pstatus:Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->last:[Landroid/service/notification/StatusBarNotification;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;->setNotifications([Landroid/service/notification/StatusBarNotification;)V
  :L0
  .line 173
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->ppanel:Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;
    if-eqz v0, :L1
  .line 174
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->ppanel:Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->last:[Landroid/service/notification/StatusBarNotification;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->setNotifications([Landroid/service/notification/StatusBarNotification;)V
  :L1
  .line 184
    return-void
  :L2
  .line 178
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->bar:Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;
    if-eqz v0, :L3
  .line 179
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->bar:Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->last:[Landroid/service/notification/StatusBarNotification;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->setNotifications([Landroid/service/notification/StatusBarNotification;)V
  :L3
  .line 181
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->panel:Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;
    if-eqz v0, :L1
  .line 182
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->panel:Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->last:[Landroid/service/notification/StatusBarNotification;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->setNotifications([Landroid/service/notification/StatusBarNotification;)V
    goto :L1
.end method

.method public detach()V
  .catch Ljava/lang/Throwable; { :L1 .. :L2 } :L12
  .catch Ljava/lang/Throwable; { :L3 .. :L4 } :L11
  .catch Ljava/lang/Throwable; { :L7 .. :L8 } :L10
  .registers 4
  .prologue
    const/4 v2, 0
  .line 204
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->ppanel:Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;
    if-eqz v0, :L0
  .line 205
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->ppanel:Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->detach()V
  :L0
  .line 207
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->pstatus:Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;
    if-eqz v0, :L2
  :L1
  .line 209
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->wm:Landroid/view/WindowManager;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->pstatus:Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;
    invoke-interface { v0, v1 }, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
  :L2
  .line 214
    iput-object v2, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->ppanel:Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;
  .line 215
    iput-object v2, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->pstatus:Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;
  :L3
  .line 217
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->fs:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;
    if-eqz v0, :L4
  .line 218
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->fs:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->detach()V
  :L4
  .line 223
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->panel:Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;
    if-eqz v0, :L5
  .line 224
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->panel:Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->destroy()V
  :L5
  .line 226
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->recents:Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;
    if-eqz v0, :L6
  .line 227
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->recents:Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->destroy()V
  :L6
  .line 229
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->bar:Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;
    if-eqz v0, :L8
  .line 230
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->bar:Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->destroy()V
  :L7
  .line 232
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->wm:Landroid/view/WindowManager;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->bar:Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;
    invoke-interface { v0, v1 }, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
  :L8
  .line 237
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->status:Lcom/techno/technoui/themes/honeycomb/notification/H32Status;
    if-eqz v0, :L9
  .line 238
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->status:Lcom/techno/technoui/themes/honeycomb/notification/H32Status;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->stop()V
  :L9
  .line 240
    iput-object v2, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->bar:Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;
  .line 241
    iput-object v2, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->panel:Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;
  .line 242
    iput-object v2, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->recents:Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;
  .line 243
    return-void
  :L10
  .line 233
    move-exception v0
    goto :L8
  :L11
  .line 220
    move-exception v0
    goto :L4
  :L12
  .line 210
    move-exception v0
    goto :L2
.end method

.method public onConfigurationChanged()V
  .registers 2
  .prologue
  .line 247
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->svc:Landroid/accessibilityservice/AccessibilityService;
    if-eqz v0, :L0
  .line 248
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->svc:Landroid/accessibilityservice/AccessibilityService;
  .line 249
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/H32Theme;->detach()V
  .line 250
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/H32Theme;->attach(Landroid/accessibilityservice/AccessibilityService;)V
  :L0
  .line 252
    return-void
.end method

.method public onImeVisibilityChanged(Z)V
  .registers 3
  .prologue
  .line 256
    iput-boolean p1, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->ime:Z
  .line 257
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->bar:Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;
    if-eqz v0, :L0
  .line 258
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->bar:Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->setImeVisible(Z)V
  :L0
  .line 260
    return-void
.end method

.method public onNotificationPosted(Landroid/service/notification/StatusBarNotification;)V
  .registers 4
  .prologue
  .line 264
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->pstatus:Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;
    if-eqz v0, :L0
    if-eqz p1, :L0
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v0
    iget-object v0, v0, Landroid/app/Notification;->tickerText:Ljava/lang/CharSequence;
    if-eqz v0, :L0
  .line 265
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->pstatus:Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v1
    iget-object v1, v1, Landroid/app/Notification;->tickerText:Ljava/lang/CharSequence;
    invoke-virtual { v0, p1, v1 }, Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;->tick(Landroid/service/notification/StatusBarNotification;Ljava/lang/CharSequence;)V
  :L0
  .line 267
    return-void
.end method

.method public onNotificationRemoved(Landroid/service/notification/StatusBarNotification;)V
  .registers 3
  .prologue
  .line 271
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->pstatus:Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;
    if-eqz v0, :L0
    if-eqz p1, :L0
  .line 272
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->pstatus:Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;->removeTickerEntry(Landroid/service/notification/StatusBarNotification;)V
  :L0
  .line 274
    return-void
.end method

.method public onNotificationsChanged([Landroid/service/notification/StatusBarNotification;)V
  .registers 2
  .prologue
  .line 278
    iput-object p1, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->last:[Landroid/service/notification/StatusBarNotification;
  .line 279
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/H32Theme;->bar_feed()V
  .line 280
    return-void
.end method

.method public onWindowsChanged()V
  .registers 2
  .prologue
  .line 284
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->fs:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;
    if-eqz v0, :L0
  .line 285
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->fs:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->evaluate()V
  :L0
  .line 287
    return-void
.end method

.method setHidden(Z)V
  .registers 6
  .prologue
    const/16 v1, 8
    const/4 v2, 0
  .line 187
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->hidden:Z
    if-ne v0, p1, :L1
  :L0
  .line 200
    return-void
  :L1
  .line 190
    iput-boolean p1, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->hidden:Z
  .line 191
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->bar:Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;
    if-eqz v0, :L3
  .line 192
    iget-object v3, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->bar:Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;
    if-eqz p1, :L6
    move v0, v1
  :L2
    invoke-virtual { v3, v0 }, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->setVisibility(I)V
  :L3
  .line 194
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->pstatus:Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;
    if-eqz v0, :L5
  .line 195
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->pstatus:Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;
    if-eqz p1, :L7
  :L4
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;->setVisibility(I)V
  :L5
  .line 197
    if-eqz p1, :L0
  .line 198
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->host:Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Host;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Host;->closePanels()V
    goto :L0
  :L6
    move v0, v2
  .line 192
    goto :L2
  :L7
    move v1, v2
  .line 195
    goto :L4
.end method
