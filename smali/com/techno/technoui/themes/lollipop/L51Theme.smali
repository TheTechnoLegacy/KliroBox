.class public Lcom/techno/technoui/themes/lollipop/L51Theme;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/themes/common/UiTheme;
.source "L51Theme.java"

.field down:Z

.field dx:F

.field dy:F

.field private errorView:Landroid/view/View;

.field fs:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;

.field final fsl:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector$Listener;

.field hidden:Z

.field final hook:Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Hook;

.field ime:Z

.field last:[Landroid/service/notification/StatusBarNotification;

.field nav:Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;

.field final pull:Landroid/view/View$OnTouchListener;

.field shade:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;

.field status:Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;

.field svc:Landroid/accessibilityservice/AccessibilityService;

.field wm:Landroid/view/WindowManager;

.method public constructor <init>()V
  .registers 2
  .prologue
  .line 18
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 29
    new-instance v0, Lcom/techno/technoui/themes/lollipop/L51Theme$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/L51Theme$1;-><init>(Lcom/techno/technoui/themes/lollipop/L51Theme;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->fsl:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector$Listener;
  .line 38
    new-instance v0, Lcom/techno/technoui/themes/lollipop/L51Theme$2;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/L51Theme$2;-><init>(Lcom/techno/technoui/themes/lollipop/L51Theme;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->hook:Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Hook;
  .line 106
    new-instance v0, Lcom/techno/technoui/themes/lollipop/L51Theme$4;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/L51Theme$4;-><init>(Lcom/techno/technoui/themes/lollipop/L51Theme;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->pull:Landroid/view/View$OnTouchListener;
    return-void
.end method

.method static synthetic access$002(Lcom/techno/technoui/themes/lollipop/L51Theme;Landroid/view/View;)Landroid/view/View;
  .registers 2
  .prologue
  .line 18
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->errorView:Landroid/view/View;
    return-object p1
.end method

.method public attach(Landroid/accessibilityservice/AccessibilityService;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L4
  .registers 5
  .prologue
  .line 184
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->svc:Landroid/accessibilityservice/AccessibilityService;
  .line 185
    const-string v0, "window"
    invoke-virtual { p1, v0 }, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/WindowManager;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->wm:Landroid/view/WindowManager;
  :L0
  .line 187
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    invoke-direct { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;-><init>(Landroid/accessibilityservice/AccessibilityService;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->shade:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
  .line 188
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->last:[Landroid/service/notification/StatusBarNotification;
    if-eqz v0, :L1
  .line 189
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->shade:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->last:[Landroid/service/notification/StatusBarNotification;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->setNotifications([Landroid/service/notification/StatusBarNotification;)V
  :L1
  .line 195
    invoke-static { p1 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->isNavBarEnabled(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L2
  .line 196
    new-instance v0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->hook:Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Hook;
    invoke-direct { v0, p1, v1 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;-><init>(Landroid/accessibilityservice/AccessibilityService;Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Hook;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->nav:Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;
  .line 197
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->wm:Landroid/view/WindowManager;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->nav:Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;
    invoke-static { p1 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;->windowParams(Landroid/content/Context;)Landroid/view/WindowManager$LayoutParams;
    move-result-object v2
    invoke-interface { v0, v1, v2 }, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 198
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->nav:Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;
    iget-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->ime:Z
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;->setImeVisible(Z)V
  :L2
  .line 200
    invoke-static { p1 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->isStatusBarEnabled(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L3
  .line 201
    new-instance v0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;
    invoke-direct { v0, p1 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;-><init>(Landroid/accessibilityservice/AccessibilityService;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->status:Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;
  .line 202
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->status:Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->pull:Landroid/view/View$OnTouchListener;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V
  .line 203
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->wm:Landroid/view/WindowManager;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->status:Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;
    invoke-static { p1 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->windowParams(Landroid/content/Context;)Landroid/view/WindowManager$LayoutParams;
    move-result-object v2
    invoke-interface { v0, v1, v2 }, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 204
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->last:[Landroid/service/notification/StatusBarNotification;
    if-eqz v0, :L3
    const-string v0, "off"
    invoke-static { p1 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->notificationsMode(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L3
  .line 205
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->status:Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->last:[Landroid/service/notification/StatusBarNotification;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->setNotifications([Landroid/service/notification/StatusBarNotification;)V
  :L3
  .line 208
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->hidden:Z
  .line 209
    new-instance v0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->fsl:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector$Listener;
    invoke-direct { v0, p1, v1 }, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;-><init>(Landroid/content/Context;Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector$Listener;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->fs:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;
  .line 210
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->fs:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->attach()V
  .line 211
    return-void
  :L4
  .line 191
    move-exception v0
  .line 192
    const-string v1, "start"
    invoke-virtual { p0, v1, v0 }, Lcom/techno/technoui/themes/lollipop/L51Theme;->report(Ljava/lang/String;Ljava/lang/Throwable;)V
  .line 193
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->shade:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    goto :L1
.end method

.method public detach()V
  .catch Ljava/lang/Throwable; { :L0 .. :L4 } :L5
  .registers 4
  .prologue
    const/4 v2, 0
  :L0
  .line 216
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->fs:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;
    if-eqz v0, :L1
  .line 217
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->fs:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->detach()V
  :L1
  .line 219
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->shade:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    if-eqz v0, :L2
  .line 220
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->shade:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->destroy()V
  :L2
  .line 222
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->status:Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;
    if-eqz v0, :L3
  .line 223
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->wm:Landroid/view/WindowManager;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->status:Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;
    invoke-interface { v0, v1 }, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
  :L3
  .line 225
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->nav:Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;
    if-eqz v0, :L4
  .line 226
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->wm:Landroid/view/WindowManager;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->nav:Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;
    invoke-interface { v0, v1 }, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
  :L4
  .line 231
    iput-object v2, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->status:Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;
  .line 232
    iput-object v2, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->nav:Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;
  .line 233
    iput-object v2, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->fs:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;
  .line 234
    return-void
  :L5
  .line 228
    move-exception v0
    goto :L4
.end method

.method public onConfigurationChanged()V
  .registers 2
  .prologue
  .line 238
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->svc:Landroid/accessibilityservice/AccessibilityService;
    if-eqz v0, :L0
  .line 239
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->svc:Landroid/accessibilityservice/AccessibilityService;
  .line 240
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/L51Theme;->detach()V
  .line 241
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/L51Theme;->attach(Landroid/accessibilityservice/AccessibilityService;)V
  :L0
  .line 243
    return-void
.end method

.method public onImeVisibilityChanged(Z)V
  .registers 3
  .prologue
  .line 247
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->ime:Z
  .line 248
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->nav:Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;
    if-eqz v0, :L0
  .line 249
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->nav:Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;->setImeVisible(Z)V
  :L0
  .line 251
    return-void
.end method

.method public onNotificationPosted(Landroid/service/notification/StatusBarNotification;)V
  .registers 2
  .prologue
  .line 255
    return-void
.end method

.method public onNotificationRemoved(Landroid/service/notification/StatusBarNotification;)V
  .registers 2
  .prologue
  .line 259
    return-void
.end method

.method public onNotificationsChanged([Landroid/service/notification/StatusBarNotification;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L4
  .registers 5
  .prologue
  .line 263
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->last:[Landroid/service/notification/StatusBarNotification;
  .line 264
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->shade:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    if-eqz v0, :L1
  :L0
  .line 266
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->shade:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->setNotifications([Landroid/service/notification/StatusBarNotification;)V
  :L1
  .line 271
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->status:Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;
    if-eqz v0, :L3
  .line 272
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->status:Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;
    const-string v1, "off"
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v2 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->notificationsMode(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L2
    const/4 p1, 0
  :L2
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->setNotifications([Landroid/service/notification/StatusBarNotification;)V
  :L3
  .line 274
    return-void
  :L4
  .line 267
    move-exception v0
  .line 268
    const-string v1, "notifications"
    invoke-virtual { p0, v1, v0 }, Lcom/techno/technoui/themes/lollipop/L51Theme;->report(Ljava/lang/String;Ljava/lang/Throwable;)V
    goto :L1
.end method

.method public onWindowsChanged()V
  .registers 2
  .prologue
  .line 278
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->fs:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;
    if-eqz v0, :L0
  .line 279
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->fs:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->evaluate()V
  :L0
  .line 281
    return-void
.end method

.method report(Ljava/lang/String;Ljava/lang/Throwable;)V
  .catch Ljava/lang/Throwable; { :L5 .. :L6 } :L11
  .catch Ljava/lang/Throwable; { :L6 .. :L9 } :L10
  .registers 12
  .prologue
  .line 53
    const-string v1, "p51"
    invoke-static { v1, p1, p2 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  .line 54
    new-instance v4, Ljava/lang/StringBuilder;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "5.1 panel ("
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, ") - tap to close\n"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v4, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    move-object v3, p2
  :L0
  .line 55
    if-eqz v3, :L5
  .line 56
    const-string v1, "\n"
    invoke-virtual { v4, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v3 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, ": "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v3 }, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 57
    invoke-virtual { v3 }, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;
    move-result-object v5
  .line 58
    const/4 v1, 0
  :L1
    array-length v2, v5
    if-ge v1, v2, :L4
    invoke-virtual { v3 }, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;
    move-result-object v2
    if-nez v2, :L3
    const/4 v2, 6
  :L2
    if-ge v1, v2, :L4
  .line 59
    const-string v2, "\n  at "
    invoke-virtual { v4, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    aget-object v6, v5, v1
    invoke-virtual { v2, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
  .line 58
    add-int/lit8 v1, v1, 1
    goto :L1
  :L3
    const/4 v2, 1
    goto :L2
  :L4
  .line 55
    invoke-virtual { v3 }, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;
    move-result-object v1
    move-object v3, v1
    goto :L0
  :L5
  .line 63
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->svc:Landroid/accessibilityservice/AccessibilityService;
    const-string v2, "clipboard"
    invoke-virtual { v1, v2 }, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/content/ClipboardManager;
    const-string v2, "5.1 panel"
  .line 64
    invoke-static { p2 }, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;
    move-result-object v3
    invoke-static { v2, v3 }, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;
    move-result-object v2
    invoke-virtual { v1, v2 }, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V
  :L6
  .line 69
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->svc:Landroid/accessibilityservice/AccessibilityService;
    const-string v2, "window"
  .line 70
    invoke-virtual { v1, v2 }, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v1
    move-object v0, v1
    check-cast v0, Landroid/view/WindowManager;
    move-object v7, v0
  .line 71
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->errorView:Landroid/view/View;
    if-eqz v1, :L8
  :L7
  .line 92
    return-void
  :L8
  .line 74
    new-instance v8, Landroid/widget/TextView;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v8, v1 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 75
    invoke-virtual { v8, v4 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 76
    const/high16 v1, 0x41300000
    invoke-virtual { v8, v1 }, Landroid/widget/TextView;->setTextSize(F)V
  .line 77
    const/4 v1, -1
    invoke-virtual { v8, v1 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 78
    const/high16 v1, 0xee300000
    invoke-virtual { v8, v1 }, Landroid/widget/TextView;->setBackgroundColor(I)V
  .line 79
    const/16 v1, 24
    const/16 v2, 90
    const/16 v3, 24
    const/16 v4, 24
    invoke-virtual { v8, v1, v2, v3, v4 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 80
    new-instance v1, Lcom/techno/technoui/themes/lollipop/L51Theme$3;
    invoke-direct { v1, p0, v7 }, Lcom/techno/technoui/themes/lollipop/L51Theme$3;-><init>(Lcom/techno/technoui/themes/lollipop/L51Theme;Landroid/view/WindowManager;)V
    invoke-virtual { v8, v1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 87
    new-instance v1, Landroid/view/WindowManager$LayoutParams;
    const/4 v2, -1
    const/4 v3, -2
    const/16 v4, 2032
    const/16 v5, 8
    const/4 v6, -3
    invoke-direct/range { v1 .. v6 }, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V
    invoke-interface { v7, v8, v1 }, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 88
    iput-object v8, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->errorView:Landroid/view/View;
  :L9
    goto :L7
  :L10
  .line 89
    move-exception v1
    goto :L7
  :L11
  .line 65
    move-exception v1
    goto :L6
.end method

.method setHidden(Z)V
  .registers 3
  .prologue
  .line 152
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->hidden:Z
    if-ne p1, v0, :L1
  :L0
  .line 158
    return-void
  :L1
  .line 155
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->hidden:Z
  .line 156
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->nav:Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;
    invoke-virtual { p0, v0, p1 }, Lcom/techno/technoui/themes/lollipop/L51Theme;->slide(Landroid/view/View;Z)V
  .line 157
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->status:Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;
    invoke-virtual { p0, v0, p1 }, Lcom/techno/technoui/themes/lollipop/L51Theme;->slide(Landroid/view/View;Z)V
    goto :L0
.end method

.method slide(Landroid/view/View;Z)V
  .catch Ljava/lang/Throwable; { :L1 .. :L12 } :L7
  .registers 7
  .prologue
  .line 161
    if-nez p1, :L1
  :L0
  .line 180
    return-void
  :L1
  .line 165
    invoke-virtual { p1 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroid/view/WindowManager$LayoutParams;
  .line 166
    if-eqz v0, :L3
  .line 167
    if-eqz p2, :L8
  .line 168
    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I
    or-int/lit8 v1, v1, 16
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I
  :L2
  .line 172
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->wm:Landroid/view/WindowManager;
    invoke-interface { v1, p1, v0 }, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L3
  .line 174
    if-eqz p2, :L10
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->status:Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;
    if-ne p1, v0, :L9
    invoke-virtual { p1 }, Landroid/view/View;->getHeight()I
    move-result v0
    neg-int v0, v0
  :L4
    int-to-float v0, v0
  :L5
  .line 175
    invoke-virtual { p1 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v1
    invoke-virtual { v1, v0 }, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const-wide/16 v2, 250
    invoke-virtual { v0, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v1
  .line 176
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
  .line 177
    move-exception v0
    goto :L0
  :L8
  .line 170
    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I
    and-int/lit8 v1, v1, -17
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I
    goto :L2
  :L9
  .line 174
    invoke-virtual { p1 }, Landroid/view/View;->getHeight()I
    move-result v0
    goto :L4
  :L10
    const/4 v0, 0
    goto :L5
  :L11
  .line 176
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
  .line 96
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->shade:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    if-eqz v2, :L3
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v2 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v2
    const-string v3, "use_notification_panel"
    const/4 v4, 1
    invoke-interface { v2, v3, v4 }, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
  :L1
    move-result v2
    if-eqz v2, :L3
  :L2
  .line 98
    return v0
  :L3
    move v0, v1
  .line 96
    goto :L2
  :L4
  .line 97
    move-exception v2
  .line 98
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->shade:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    if-nez v2, :L2
    move v0, v1
    goto :L2
.end method
