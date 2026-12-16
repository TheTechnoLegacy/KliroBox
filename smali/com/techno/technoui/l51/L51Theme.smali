.class public Lcom/techno/technoui/l51/L51Theme;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/UiTheme;
.source "L51Theme.java"

.field down:Z

.field dragging:Z

.field dx:F

.field dy:F

.field fired:Z

.field fs:Lcom/techno/technoui/ics/IcsFullscreenDetector;

.field fsDownT:J

.field fsDownY:F

.field final fsl:Lcom/techno/technoui/ics/IcsFullscreenDetector$Listener;

.field hidden:Z

.field heads:Lcom/techno/technoui/l51/L51Heads;

.field final hook:Lcom/techno/technoui/l51/L51NavBar$Hook;

.field ime:Z

.field last:[Landroid/service/notification/StatusBarNotification;

.field nav:Lcom/techno/technoui/l51/L51NavBar;

.field final pull:Landroid/view/View$OnTouchListener;

.field shade:Lcom/techno/technoui/l51/L51Shade;

.field status:Lcom/techno/technoui/l51/L51StatusBar;

.field svc:Landroid/accessibilityservice/AccessibilityService;

.field vt:Landroid/view/VelocityTracker;

.field wm:Landroid/view/WindowManager;

.method public constructor <init>()V
  .registers 2
  .prologue
  .line 17
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 28
    new-instance v0, Lcom/techno/technoui/l51/L51Theme$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/l51/L51Theme$1;-><init>(Lcom/techno/technoui/l51/L51Theme;)V
    iput-object v0, p0, Lcom/techno/technoui/l51/L51Theme;->fsl:Lcom/techno/technoui/ics/IcsFullscreenDetector$Listener;
  .line 41
    new-instance v0, Lcom/techno/technoui/l51/L51Theme$2;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/l51/L51Theme$2;-><init>(Lcom/techno/technoui/l51/L51Theme;)V
    iput-object v0, p0, Lcom/techno/technoui/l51/L51Theme;->hook:Lcom/techno/technoui/l51/L51NavBar$Hook;
  .line 61
    new-instance v0, Lcom/techno/technoui/l51/L51Theme$3;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/l51/L51Theme$3;-><init>(Lcom/techno/technoui/l51/L51Theme;)V
    iput-object v0, p0, Lcom/techno/technoui/l51/L51Theme;->pull:Landroid/view/View$OnTouchListener;
    return-void
.end method

.method public attach(Landroid/accessibilityservice/AccessibilityService;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L4
  .registers 5
  .prologue
  .line 162
    iput-object p1, p0, Lcom/techno/technoui/l51/L51Theme;->svc:Landroid/accessibilityservice/AccessibilityService;
  .line 163
    const-string v0, "window"
    invoke-virtual { p1, v0 }, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/WindowManager;
    iput-object v0, p0, Lcom/techno/technoui/l51/L51Theme;->wm:Landroid/view/WindowManager;
  :L0
  .line 165
    new-instance v0, Lcom/techno/technoui/l51/L51Shade;
    invoke-direct { v0, p1 }, Lcom/techno/technoui/l51/L51Shade;-><init>(Landroid/accessibilityservice/AccessibilityService;)V
    iput-object v0, p0, Lcom/techno/technoui/l51/L51Theme;->shade:Lcom/techno/technoui/l51/L51Shade;
    new-instance v0, Lcom/techno/technoui/l51/L51Heads;
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Theme;->shade:Lcom/techno/technoui/l51/L51Shade;
    invoke-direct { v0, p1, v1 }, Lcom/techno/technoui/l51/L51Heads;-><init>(Landroid/accessibilityservice/AccessibilityService;Lcom/techno/technoui/l51/L51Shade;)V
    iput-object v0, p0, Lcom/techno/technoui/l51/L51Theme;->heads:Lcom/techno/technoui/l51/L51Heads;
  .line 166
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme;->last:[Landroid/service/notification/StatusBarNotification;
    if-eqz v0, :L1
  .line 167
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme;->shade:Lcom/techno/technoui/l51/L51Shade;
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Theme;->last:[Landroid/service/notification/StatusBarNotification;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/l51/L51Shade;->setNotifications([Landroid/service/notification/StatusBarNotification;)V
  :L1
  .line 172
    invoke-static { p1 }, Lcom/techno/technoui/ics/IcsSettings;->isNavBarEnabled(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L2
  .line 173
    new-instance v0, Lcom/techno/technoui/l51/L51NavBar;
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Theme;->hook:Lcom/techno/technoui/l51/L51NavBar$Hook;
    invoke-direct { v0, p1, v1 }, Lcom/techno/technoui/l51/L51NavBar;-><init>(Landroid/accessibilityservice/AccessibilityService;Lcom/techno/technoui/l51/L51NavBar$Hook;)V
    iput-object v0, p0, Lcom/techno/technoui/l51/L51Theme;->nav:Lcom/techno/technoui/l51/L51NavBar;
  .line 174
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme;->wm:Landroid/view/WindowManager;
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Theme;->nav:Lcom/techno/technoui/l51/L51NavBar;
    invoke-static { p1 }, Lcom/techno/technoui/l51/L51NavBar;->windowParams(Landroid/content/Context;)Landroid/view/WindowManager$LayoutParams;
    move-result-object v2
    invoke-interface { v0, v1, v2 }, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {v1, v0}, Lcom/techno/technoui/NavFix;->watch(Landroid/view/View;Landroid/view/WindowManager;)V
  .line 175
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme;->nav:Lcom/techno/technoui/l51/L51NavBar;
    iget-boolean v1, p0, Lcom/techno/technoui/l51/L51Theme;->ime:Z
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/l51/L51NavBar;->setImeVisible(Z)V
  :L2
  .line 177
    invoke-static { p1 }, Lcom/techno/technoui/ics/IcsSettings;->isStatusBarEnabled(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L3
  .line 178
    new-instance v0, Lcom/techno/technoui/l51/L51StatusBar;
    invoke-direct { v0, p1 }, Lcom/techno/technoui/l51/L51StatusBar;-><init>(Landroid/accessibilityservice/AccessibilityService;)V
    iput-object v0, p0, Lcom/techno/technoui/l51/L51Theme;->status:Lcom/techno/technoui/l51/L51StatusBar;
  .line 179
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme;->status:Lcom/techno/technoui/l51/L51StatusBar;
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Theme;->pull:Landroid/view/View$OnTouchListener;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/l51/L51StatusBar;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V
  .line 180
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme;->wm:Landroid/view/WindowManager;
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Theme;->status:Lcom/techno/technoui/l51/L51StatusBar;
    invoke-static { p1 }, Lcom/techno/technoui/l51/L51StatusBar;->windowParams(Landroid/content/Context;)Landroid/view/WindowManager$LayoutParams;
    move-result-object v2
    invoke-interface { v0, v1, v2 }, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 181
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme;->last:[Landroid/service/notification/StatusBarNotification;
    if-eqz v0, :L3
    const-string v0, "off"
    invoke-static { p1 }, Lcom/techno/technoui/ics/IcsSettings;->notificationsMode(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L3
  .line 182
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme;->status:Lcom/techno/technoui/l51/L51StatusBar;
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Theme;->last:[Landroid/service/notification/StatusBarNotification;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/l51/L51StatusBar;->setNotifications([Landroid/service/notification/StatusBarNotification;)V
  :L3
  .line 185
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/l51/L51Theme;->hidden:Z
  .line 186
    new-instance v0, Lcom/techno/technoui/ics/IcsFullscreenDetector;
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Theme;->fsl:Lcom/techno/technoui/ics/IcsFullscreenDetector$Listener;
    invoke-direct { v0, p1, v1 }, Lcom/techno/technoui/ics/IcsFullscreenDetector;-><init>(Landroid/content/Context;Lcom/techno/technoui/ics/IcsFullscreenDetector$Listener;)V
    iput-object v0, p0, Lcom/techno/technoui/l51/L51Theme;->fs:Lcom/techno/technoui/ics/IcsFullscreenDetector;
  .line 187
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme;->fs:Lcom/techno/technoui/ics/IcsFullscreenDetector;
    invoke-virtual { v0 }, Lcom/techno/technoui/ics/IcsFullscreenDetector;->attach()V
  .line 188
    return-void
  :L4
  .line 169
    move-exception v0
  .line 170
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/l51/L51Theme;->shade:Lcom/techno/technoui/l51/L51Shade;
    goto :L1
.end method

.method public detach()V
  .catch Ljava/lang/Throwable; { :L0 .. :L4 } :L5
  .registers 4
  .prologue
    const/4 v2, 0
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme;->heads:Lcom/techno/technoui/l51/L51Heads;
    if-eqz v0, :HN
    invoke-virtual { v0 }, Lcom/techno/technoui/l51/L51Heads;->detach()V
    iput-object v2, p0, Lcom/techno/technoui/l51/L51Theme;->heads:Lcom/techno/technoui/l51/L51Heads;
  :HN
  :L0
  .line 193
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme;->fs:Lcom/techno/technoui/ics/IcsFullscreenDetector;
    if-eqz v0, :L1
  .line 194
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme;->fs:Lcom/techno/technoui/ics/IcsFullscreenDetector;
    invoke-virtual { v0 }, Lcom/techno/technoui/ics/IcsFullscreenDetector;->detach()V
  :L1
  .line 196
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme;->shade:Lcom/techno/technoui/l51/L51Shade;
    if-eqz v0, :L2
  .line 197
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme;->shade:Lcom/techno/technoui/l51/L51Shade;
    invoke-virtual { v0 }, Lcom/techno/technoui/l51/L51Shade;->detach()V
  :L2
  .line 199
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme;->status:Lcom/techno/technoui/l51/L51StatusBar;
    if-eqz v0, :L3
  .line 200
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme;->wm:Landroid/view/WindowManager;
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Theme;->status:Lcom/techno/technoui/l51/L51StatusBar;
    invoke-interface { v0, v1 }, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
  :L3
  .line 202
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme;->nav:Lcom/techno/technoui/l51/L51NavBar;
    if-eqz v0, :L4
  .line 203
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme;->wm:Landroid/view/WindowManager;
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Theme;->nav:Lcom/techno/technoui/l51/L51NavBar;
    invoke-interface { v0, v1 }, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
  :L4
  .line 208
    iput-object v2, p0, Lcom/techno/technoui/l51/L51Theme;->status:Lcom/techno/technoui/l51/L51StatusBar;
  .line 209
    iput-object v2, p0, Lcom/techno/technoui/l51/L51Theme;->nav:Lcom/techno/technoui/l51/L51NavBar;
  .line 210
    iput-object v2, p0, Lcom/techno/technoui/l51/L51Theme;->fs:Lcom/techno/technoui/ics/IcsFullscreenDetector;
  .line 211
    return-void
  :L5
  .line 205
    move-exception v0
    goto :L4
.end method

.method public onConfigurationChanged()V
  .registers 2
  .prologue
  .line 215
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme;->svc:Landroid/accessibilityservice/AccessibilityService;
    if-eqz v0, :L0
  .line 216
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme;->svc:Landroid/accessibilityservice/AccessibilityService;
  .line 217
    invoke-virtual { p0 }, Lcom/techno/technoui/l51/L51Theme;->detach()V
  .line 218
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Theme;->attach(Landroid/accessibilityservice/AccessibilityService;)V
  :L0
  .line 220
    return-void
.end method

.method public onImeVisibilityChanged(Z)V
  .registers 3
  .prologue
  .line 224
    iput-boolean p1, p0, Lcom/techno/technoui/l51/L51Theme;->ime:Z
  .line 225
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme;->nav:Lcom/techno/technoui/l51/L51NavBar;
    if-eqz v0, :L0
  .line 226
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme;->nav:Lcom/techno/technoui/l51/L51NavBar;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/l51/L51NavBar;->setImeVisible(Z)V
  :L0
  .line 228
    return-void
.end method

.method public onNotificationPosted(Landroid/service/notification/StatusBarNotification;)V
  .registers 3
  .prologue
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme;->heads:Lcom/techno/technoui/l51/L51Heads;
    if-eqz v0, :HN
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/l51/L51Heads;->onPosted(Landroid/service/notification/StatusBarNotification;)V
  :HN
    return-void
.end method

.method public onNotificationRemoved(Landroid/service/notification/StatusBarNotification;)V
  .registers 3
  .prologue
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme;->heads:Lcom/techno/technoui/l51/L51Heads;
    if-eqz v0, :HN
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/l51/L51Heads;->onRemoved(Landroid/service/notification/StatusBarNotification;)V
  :HN
    return-void
.end method

.method public onNotificationsChanged([Landroid/service/notification/StatusBarNotification;)V
  .registers 5
  .prologue
  .line 240
    iput-object p1, p0, Lcom/techno/technoui/l51/L51Theme;->last:[Landroid/service/notification/StatusBarNotification;
  .line 241
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme;->shade:Lcom/techno/technoui/l51/L51Shade;
    if-eqz v0, :L0
  .line 242
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme;->shade:Lcom/techno/technoui/l51/L51Shade;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/l51/L51Shade;->setNotifications([Landroid/service/notification/StatusBarNotification;)V
  :L0
  .line 244
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme;->status:Lcom/techno/technoui/l51/L51StatusBar;
    if-eqz v0, :L2
  .line 245
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme;->status:Lcom/techno/technoui/l51/L51StatusBar;
    const-string v1, "off"
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Theme;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v2 }, Lcom/techno/technoui/ics/IcsSettings;->notificationsMode(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L1
    const/4 p1, 0
  :L1
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/l51/L51StatusBar;->setNotifications([Landroid/service/notification/StatusBarNotification;)V
  :L2
  .line 247
    return-void
.end method

.method public onWindowsChanged()V
  .registers 2
  .prologue
  .line 251
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme;->fs:Lcom/techno/technoui/ics/IcsFullscreenDetector;
    if-eqz v0, :L0
  .line 252
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme;->fs:Lcom/techno/technoui/ics/IcsFullscreenDetector;
    invoke-virtual { v0 }, Lcom/techno/technoui/ics/IcsFullscreenDetector;->evaluate()V
  :L0
  .line 254
    return-void
.end method

.method setHidden(Z)V
  .registers 3
  .prologue
  .line 130
    iget-boolean v0, p0, Lcom/techno/technoui/l51/L51Theme;->hidden:Z
    if-ne p1, v0, :L1
  :L0
  .line 136
    return-void
  :L1
  .line 133
    iput-boolean p1, p0, Lcom/techno/technoui/l51/L51Theme;->hidden:Z
  .line 134
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme;->nav:Lcom/techno/technoui/l51/L51NavBar;
    invoke-virtual { p0, v0, p1 }, Lcom/techno/technoui/l51/L51Theme;->slide(Landroid/view/View;Z)V
  .line 135
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme;->status:Lcom/techno/technoui/l51/L51StatusBar;
    invoke-virtual { p0, v0, p1 }, Lcom/techno/technoui/l51/L51Theme;->slide(Landroid/view/View;Z)V
    goto :L0
.end method

.method slide(Landroid/view/View;Z)V
  .catch Ljava/lang/Throwable; { :L1 .. :L12 } :L7
  .registers 7
  .prologue
  .line 139
    if-nez p1, :L1
  :L0
  .line 158
    return-void
  :L1
  .line 143
    invoke-virtual { p1 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroid/view/WindowManager$LayoutParams;
  .line 144
    if-eqz v0, :L3
  .line 145
    if-eqz p2, :L8
  .line 146
    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I
    or-int/lit8 v1, v1, 16
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I
  :L2
  .line 150
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Theme;->wm:Landroid/view/WindowManager;
    invoke-interface { v1, p1, v0 }, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L3
  .line 152
    if-eqz p2, :L10
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme;->status:Lcom/techno/technoui/l51/L51StatusBar;
    if-ne p1, v0, :L9
    invoke-virtual { p1 }, Landroid/view/View;->getHeight()I
    move-result v0
    neg-int v0, v0
  :L4
    int-to-float v0, v0
  :L5
  .line 153
    invoke-virtual { p1 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v1
    invoke-virtual { v1, v0 }, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const-wide/16 v2, 250
    invoke-virtual { v0, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v1
  .line 154
    if-eqz p2, :L11
    new-instance v0, Landroid/view/animation/AccelerateInterpolator;
    const/high16 v2, 0x3fc00000
    invoke-direct { v0, v2 }, Landroid/view/animation/AccelerateInterpolator;-><init>(F)V
  :L6
    invoke-virtual { v1, v0 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->start()V
    goto :L0
  :L7
  .line 155
    move-exception v0
    goto :L0
  :L8
  .line 148
    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I
    and-int/lit8 v1, v1, -17
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I
    goto :L2
  :L9
  .line 152
    invoke-virtual { p1 }, Landroid/view/View;->getHeight()I
    move-result v0
    goto :L4
  :L10
    const/4 v0, 0
    goto :L5
  :L11
  .line 154
    new-instance v0, Landroid/view/animation/DecelerateInterpolator;
    const/high16 v2, 0x3fc00000
    invoke-direct { v0, v2 }, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V
  :L12
    goto :L6
.end method

.method useOwnShade()Z
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L4
  .registers 6
  .prologue
    const/4 v1, 0
    const/4 v0, 1
  :L0
  .line 54
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Theme;->shade:Lcom/techno/technoui/l51/L51Shade;
    if-eqz v2, :L3
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Theme;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v2 }, Lcom/techno/technoui/ics/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v2
    const-string v3, "use_notification_panel"
    const/4 v4, 1
    invoke-interface { v2, v3, v4 }, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
  :L1
    move-result v2
    if-eqz v2, :L3
  :L2
  .line 56
    return v0
  :L3
    move v0, v1
  .line 54
    goto :L2
  :L4
  .line 55
    move-exception v2
  .line 56
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Theme;->shade:Lcom/techno/technoui/l51/L51Shade;
    if-nez v2, :L2
    move v0, v1
    goto :L2
.end method
