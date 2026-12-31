.class public Lcom/techno/technoui/themes/lollipop/L51Theme;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/themes/common/UiTheme;
.source "L51Theme.java"

.field down:Z

.field dx:F

.field dy:F

.field private errorView:Landroid/view/View;

.field fs:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;

.field fsNav:Z

.field fsStatus:Z

.field final fsl:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector$Listener;

.field heads:Lcom/techno/technoui/themes/lollipop/L51Heads;

.field final headsChanged:Ljava/lang/Runnable;

.field final hook:Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Hook;

.field ime:Z

.field last:[Landroid/service/notification/StatusBarNotification;

.field nav:Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;

.field navGone:Z

.field final prefsListener:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

.field final pull:Landroid/view/View$OnTouchListener;

.field shade:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;

.field status:Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;

.field statusGone:Z

.field svc:Landroid/accessibilityservice/AccessibilityService;

.field wm:Landroid/view/WindowManager;

.method public constructor <init>()V
  .registers 2
  .prologue
  .line 23
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 35
    new-instance v0, Lcom/techno/technoui/themes/lollipop/L51Theme$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/L51Theme$1;-><init>(Lcom/techno/technoui/themes/lollipop/L51Theme;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->fsl:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector$Listener;
  .line 47
    new-instance v0, Lcom/techno/technoui/themes/lollipop/L51Theme$2;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/L51Theme$2;-><init>(Lcom/techno/technoui/themes/lollipop/L51Theme;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->headsChanged:Ljava/lang/Runnable;
  .line 60
    new-instance v0, Lcom/techno/technoui/themes/lollipop/L51Theme$3;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/L51Theme$3;-><init>(Lcom/techno/technoui/themes/lollipop/L51Theme;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->hook:Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Hook;
  .line 128
    new-instance v0, Lcom/techno/technoui/themes/lollipop/L51Theme$5;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/L51Theme$5;-><init>(Lcom/techno/technoui/themes/lollipop/L51Theme;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->pull:Landroid/view/View$OnTouchListener;
  .line 196
    new-instance v0, Lcom/techno/technoui/themes/lollipop/L51Theme$6;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/L51Theme$6;-><init>(Lcom/techno/technoui/themes/lollipop/L51Theme;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->prefsListener:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;
    return-void
.end method

.method static synthetic access$002(Lcom/techno/technoui/themes/lollipop/L51Theme;Landroid/view/View;)Landroid/view/View;
  .registers 2
  .prologue
  .line 23
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->errorView:Landroid/view/View;
    return-object p1
.end method

.method applySystemHeadsUp()V
  .registers 4
  .prologue
  .line 56
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->svc:Landroid/accessibilityservice/AccessibilityService;
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->heads:Lcom/techno/technoui/themes/lollipop/L51Heads;
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->heads:Lcom/techno/technoui/themes/lollipop/L51Heads;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/L51Heads;->enabled()Z
    move-result v0
    if-eqz v0, :L1
    const-string v0, "replace"
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->svc:Landroid/accessibilityservice/AccessibilityService;
  .line 57
    invoke-static { v2 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->notificationsMode(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L1
    const/4 v0, 1
  :L0
  .line 56
    invoke-static { v1, v0 }, Lcom/techno/technoui/themes/common/notification/IcsHeadsUp;->apply(Landroid/content/Context;Z)V
  .line 58
    return-void
  :L1
  .line 57
    const/4 v0, 0
    goto :L0
.end method

.method applyVisibility()V
  .registers 5
  .prologue
    const/4 v1, 1
    const/4 v2, 0
  .line 178
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->svc:Landroid/accessibilityservice/AccessibilityService;
    if-nez v0, :L1
  :L0
  .line 194
    return-void
  :L1
  .line 181
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->fsStatus:Z
    if-eqz v0, :L5
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->isStatusBarHiddenInFullscreen(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L5
    move v0, v1
  :L2
  .line 182
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->fsNav:Z
    if-eqz v3, :L6
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v3 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->isNavBarHiddenInFullscreen(Landroid/content/Context;)Z
    move-result v3
    if-eqz v3, :L6
  :L3
  .line 183
    iget-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->statusGone:Z
    if-eq v0, v2, :L4
  .line 184
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->statusGone:Z
  .line 185
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->status:Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;
    invoke-virtual { p0, v2, v0 }, Lcom/techno/technoui/themes/lollipop/L51Theme;->slide(Landroid/view/View;Z)V
  .line 186
    if-eqz v0, :L4
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->shade:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    if-eqz v0, :L4
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->shade:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->isOpen()Z
    move-result v0
    if-eqz v0, :L4
  .line 187
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->shade:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->collapse()V
  :L4
  .line 190
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->navGone:Z
    if-eq v1, v0, :L0
  .line 191
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->navGone:Z
  .line 192
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->nav:Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/lollipop/L51Theme;->slide(Landroid/view/View;Z)V
    goto :L0
  :L5
    move v0, v2
  .line 181
    goto :L2
  :L6
    move v1, v2
  .line 182
    goto :L3
.end method

.method public attach(Landroid/accessibilityservice/AccessibilityService;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L5
  .registers 5
  .prologue
    const/4 v1, 0
  .line 258
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->svc:Landroid/accessibilityservice/AccessibilityService;
  .line 259
    const-string v0, "window"
    invoke-virtual { p1, v0 }, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/WindowManager;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->wm:Landroid/view/WindowManager;
  .line 260
    invoke-static { p1 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->prefsListener:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;
    invoke-interface { v0, v2 }, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V
  :L0
  .line 262
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    invoke-direct { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;-><init>(Landroid/accessibilityservice/AccessibilityService;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->shade:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
  .line 263
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->last:[Landroid/service/notification/StatusBarNotification;
    if-eqz v0, :L1
  .line 264
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->shade:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->last:[Landroid/service/notification/StatusBarNotification;
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->setNotifications([Landroid/service/notification/StatusBarNotification;)V
  :L1
  .line 270
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->shade:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    if-nez v0, :L6
    move-object v0, v1
  :L2
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->heads:Lcom/techno/technoui/themes/lollipop/L51Heads;
  .line 271
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/L51Theme;->applySystemHeadsUp()V
  .line 272
    invoke-static { p1 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->isNavBarEnabled(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L3
  .line 273
    new-instance v0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->hook:Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Hook;
    invoke-direct { v0, p1, v1 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;-><init>(Landroid/accessibilityservice/AccessibilityService;Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Hook;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->nav:Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;
  .line 274
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->wm:Landroid/view/WindowManager;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->nav:Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;
    invoke-static { p1 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;->windowParams(Landroid/content/Context;)Landroid/view/WindowManager$LayoutParams;
    move-result-object v2
    invoke-interface { v0, v1, v2 }, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 275
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->nav:Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->wm:Landroid/view/WindowManager;
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/common/navigationbar/NavFix;->watch(Landroid/view/View;Landroid/view/WindowManager;)V
  .line 276
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->nav:Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;
    iget-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->ime:Z
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;->setImeVisible(Z)V
  :L3
  .line 278
    invoke-static { p1 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->isStatusBarEnabled(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L4
  .line 279
    new-instance v0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;
    invoke-direct { v0, p1 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;-><init>(Landroid/accessibilityservice/AccessibilityService;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->status:Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;
  .line 280
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->status:Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->pull:Landroid/view/View$OnTouchListener;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V
  .line 281
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->wm:Landroid/view/WindowManager;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->status:Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;
    invoke-static { p1 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->windowParams(Landroid/content/Context;)Landroid/view/WindowManager$LayoutParams;
    move-result-object v2
    invoke-interface { v0, v1, v2 }, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 282
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->last:[Landroid/service/notification/StatusBarNotification;
    if-eqz v0, :L4
    const-string v0, "off"
    invoke-static { p1 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->notificationsMode(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L4
  .line 283
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->status:Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->last:[Landroid/service/notification/StatusBarNotification;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->setNotifications([Landroid/service/notification/StatusBarNotification;)V
  :L4
  .line 286
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->navGone:Z
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->statusGone:Z
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->fsNav:Z
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->fsStatus:Z
  .line 287
    new-instance v0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->fsl:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector$Listener;
    invoke-direct { v0, p1, v1 }, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;-><init>(Landroid/content/Context;Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector$Listener;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->fs:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;
  .line 288
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->fs:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->attach()V
  .line 289
    return-void
  :L5
  .line 266
    move-exception v0
  .line 267
    const-string v2, "start"
    invoke-virtual { p0, v2, v0 }, Lcom/techno/technoui/themes/lollipop/L51Theme;->report(Ljava/lang/String;Ljava/lang/Throwable;)V
  .line 268
    iput-object v1, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->shade:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    goto/16 :L1
  :L6
  .line 270
    new-instance v0, Lcom/techno/technoui/themes/lollipop/L51Heads;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->shade:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->headsChanged:Ljava/lang/Runnable;
    invoke-direct { v0, p1, v1, v2 }, Lcom/techno/technoui/themes/lollipop/L51Heads;-><init>(Landroid/accessibilityservice/AccessibilityService;Lcom/techno/technoui/themes/lollipop/panel/P51Shade;Ljava/lang/Runnable;)V
    goto/16 :L2
.end method

.method public detach()V
  .catch Ljava/lang/Throwable; { :L0 .. :L6 } :L7
  .registers 4
  .prologue
    const/4 v2, 0
  :L0
  .line 294
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->svc:Landroid/accessibilityservice/AccessibilityService;
    if-eqz v0, :L1
  .line 295
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->prefsListener:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;
    invoke-interface { v0, v1 }, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V
  :L1
  .line 297
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->fs:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;
    if-eqz v0, :L2
  .line 298
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->fs:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->detach()V
  :L2
  .line 300
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->heads:Lcom/techno/technoui/themes/lollipop/L51Heads;
    if-eqz v0, :L3
  .line 301
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->heads:Lcom/techno/technoui/themes/lollipop/L51Heads;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/L51Heads;->detach()V
  :L3
  .line 303
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->shade:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    if-eqz v0, :L4
  .line 304
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->shade:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->destroy()V
  :L4
  .line 306
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->status:Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;
    if-eqz v0, :L5
  .line 307
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->wm:Landroid/view/WindowManager;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->status:Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;
    invoke-interface { v0, v1 }, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
  :L5
  .line 309
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->nav:Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;
    if-eqz v0, :L6
  .line 310
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->wm:Landroid/view/WindowManager;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->nav:Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;
    invoke-interface { v0, v1 }, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
  :L6
  .line 315
    iput-object v2, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->heads:Lcom/techno/technoui/themes/lollipop/L51Heads;
  .line 316
    iput-object v2, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->status:Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;
  .line 317
    iput-object v2, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->nav:Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;
  .line 318
    iput-object v2, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->fs:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;
  .line 319
    return-void
  :L7
  .line 312
    move-exception v0
    goto :L6
.end method

.method public onConfigurationChanged()V
  .registers 2
  .prologue
  .line 323
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->svc:Landroid/accessibilityservice/AccessibilityService;
    if-eqz v0, :L0
  .line 324
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->svc:Landroid/accessibilityservice/AccessibilityService;
  .line 325
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/L51Theme;->detach()V
  .line 326
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/L51Theme;->attach(Landroid/accessibilityservice/AccessibilityService;)V
  :L0
  .line 328
    return-void
.end method

.method public onImeVisibilityChanged(Z)V
  .registers 3
  .prologue
  .line 332
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->ime:Z
  .line 333
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->nav:Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;
    if-eqz v0, :L0
  .line 334
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->nav:Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;->setImeVisible(Z)V
  :L0
  .line 336
    return-void
.end method

.method public onNotificationPosted(Landroid/service/notification/StatusBarNotification;)V
  .registers 3
  .prologue
  .line 340
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->heads:Lcom/techno/technoui/themes/lollipop/L51Heads;
    if-eqz v0, :L0
    if-eqz p1, :L0
  .line 341
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->heads:Lcom/techno/technoui/themes/lollipop/L51Heads;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/L51Heads;->onPosted(Landroid/service/notification/StatusBarNotification;)V
  :L0
  .line 343
    return-void
.end method

.method public onNotificationRemoved(Landroid/service/notification/StatusBarNotification;)V
  .registers 3
  .prologue
  .line 347
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->heads:Lcom/techno/technoui/themes/lollipop/L51Heads;
    if-eqz v0, :L0
    if-eqz p1, :L0
  .line 348
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->heads:Lcom/techno/technoui/themes/lollipop/L51Heads;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/L51Heads;->onRemoved(Landroid/service/notification/StatusBarNotification;)V
  :L0
  .line 350
    return-void
.end method

.method public onNotificationsChanged([Landroid/service/notification/StatusBarNotification;)V
  .catch Ljava/lang/Throwable; { :L1 .. :L2 } :L5
  .registers 5
  .prologue
  .line 354
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->last:[Landroid/service/notification/StatusBarNotification;
  .line 355
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->heads:Lcom/techno/technoui/themes/lollipop/L51Heads;
    if-eqz v0, :L0
  .line 356
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->heads:Lcom/techno/technoui/themes/lollipop/L51Heads;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/L51Heads;->withoutCurrent([Landroid/service/notification/StatusBarNotification;)[Landroid/service/notification/StatusBarNotification;
    move-result-object p1
  :L0
  .line 358
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->shade:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    if-eqz v0, :L2
  :L1
  .line 360
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->shade:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->setNotifications([Landroid/service/notification/StatusBarNotification;)V
  :L2
  .line 365
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->status:Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;
    if-eqz v0, :L4
  .line 366
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->status:Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;
    const-string v1, "off"
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v2 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->notificationsMode(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L3
    const/4 p1, 0
  :L3
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->setNotifications([Landroid/service/notification/StatusBarNotification;)V
  :L4
  .line 368
    return-void
  :L5
  .line 361
    move-exception v0
  .line 362
    const-string v1, "notifications"
    invoke-virtual { p0, v1, v0 }, Lcom/techno/technoui/themes/lollipop/L51Theme;->report(Ljava/lang/String;Ljava/lang/Throwable;)V
    goto :L2
.end method

.method public onWindowsChanged()V
  .registers 2
  .prologue
  .line 372
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->fs:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;
    if-eqz v0, :L0
  .line 373
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->fs:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->evaluate()V
  :L0
  .line 375
    return-void
.end method

.method prefChanged(Ljava/lang/String;)V
  .registers 3
  .prologue
  .line 205
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->svc:Landroid/accessibilityservice/AccessibilityService;
    if-eqz v0, :L0
    if-nez p1, :L1
  :L0
  .line 226
    return-void
  :L1
  .line 208
    const-string v0, "status_bar_enabled"
    invoke-virtual { v0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L2
    const-string v0, "status_bar_thickness"
    invoke-virtual { v0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L2
    const-string v0, "status_bar_side_padding"
  .line 209
    invoke-virtual { v0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L2
    const-string v0, "mock_signal"
    invoke-virtual { v0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L2
    const-string v0, "data_icon_wifi"
  .line 210
    invoke-virtual { v0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L2
    const-string v0, "color_ind"
    invoke-virtual { v0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L2
    const-string v0, "color_ind_color"
    invoke-virtual { v0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L2
  .line 211
    invoke-static { p1 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->isNavBarKey(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L3
  :L2
  .line 212
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/L51Theme;->onConfigurationChanged()V
    goto :L0
  :L3
  .line 213
    invoke-static { p1 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->isFullscreenKey(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L4
  .line 214
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/L51Theme;->applyVisibility()V
    goto :L0
  :L4
  .line 215
    const-string v0, "notifications_mode"
    invoke-virtual { v0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L5
    const-string v0, "l51_heads_up"
    invoke-virtual { v0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L7
  :L5
  .line 216
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->heads:Lcom/techno/technoui/themes/lollipop/L51Heads;
    if-eqz v0, :L6
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->heads:Lcom/techno/technoui/themes/lollipop/L51Heads;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/L51Heads;->enabled()Z
    move-result v0
    if-nez v0, :L6
  .line 217
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->heads:Lcom/techno/technoui/themes/lollipop/L51Heads;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/L51Heads;->close()V
  :L6
  .line 219
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/L51Theme;->applySystemHeadsUp()V
  .line 220
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->last:[Landroid/service/notification/StatusBarNotification;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/L51Theme;->onNotificationsChanged([Landroid/service/notification/StatusBarNotification;)V
    goto :L0
  :L7
  .line 221
    const-string v0, "use_notification_panel"
    invoke-virtual { v0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
  .line 222
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/L51Theme;->useOwnShade()Z
    move-result v0
    if-nez v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->shade:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->shade:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->isOpen()Z
    move-result v0
    if-eqz v0, :L0
  .line 223
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->shade:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->collapse()V
    goto/16 :L0
.end method

.method report(Ljava/lang/String;Ljava/lang/Throwable;)V
  .catch Ljava/lang/Throwable; { :L5 .. :L6 } :L11
  .catch Ljava/lang/Throwable; { :L6 .. :L9 } :L10
  .registers 12
  .prologue
  .line 75
    const-string v1, "p51"
    invoke-static { v1, p1, p2 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  .line 76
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
  .line 77
    if-eqz v3, :L5
  .line 78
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
  .line 79
    invoke-virtual { v3 }, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;
    move-result-object v5
  .line 80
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
  .line 81
    const-string v2, "\n  at "
    invoke-virtual { v4, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    aget-object v6, v5, v1
    invoke-virtual { v2, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
  .line 80
    add-int/lit8 v1, v1, 1
    goto :L1
  :L3
    const/4 v2, 1
    goto :L2
  :L4
  .line 77
    invoke-virtual { v3 }, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;
    move-result-object v1
    move-object v3, v1
    goto :L0
  :L5
  .line 85
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->svc:Landroid/accessibilityservice/AccessibilityService;
    const-string v2, "clipboard"
    invoke-virtual { v1, v2 }, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/content/ClipboardManager;
    const-string v2, "5.1 panel"
  .line 86
    invoke-static { p2 }, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;
    move-result-object v3
    invoke-static { v2, v3 }, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;
    move-result-object v2
    invoke-virtual { v1, v2 }, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V
  :L6
  .line 91
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->svc:Landroid/accessibilityservice/AccessibilityService;
    const-string v2, "window"
  .line 92
    invoke-virtual { v1, v2 }, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v1
    move-object v0, v1
    check-cast v0, Landroid/view/WindowManager;
    move-object v7, v0
  .line 93
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->errorView:Landroid/view/View;
    if-eqz v1, :L8
  :L7
  .line 114
    return-void
  :L8
  .line 96
    new-instance v8, Landroid/widget/TextView;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v8, v1 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 97
    invoke-virtual { v8, v4 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 98
    const/high16 v1, 0x41300000
    invoke-virtual { v8, v1 }, Landroid/widget/TextView;->setTextSize(F)V
  .line 99
    const/4 v1, -1
    invoke-virtual { v8, v1 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 100
    const/high16 v1, 0xee300000
    invoke-virtual { v8, v1 }, Landroid/widget/TextView;->setBackgroundColor(I)V
  .line 101
    const/16 v1, 24
    const/16 v2, 90
    const/16 v3, 24
    const/16 v4, 24
    invoke-virtual { v8, v1, v2, v3, v4 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 102
    new-instance v1, Lcom/techno/technoui/themes/lollipop/L51Theme$4;
    invoke-direct { v1, p0, v7 }, Lcom/techno/technoui/themes/lollipop/L51Theme$4;-><init>(Lcom/techno/technoui/themes/lollipop/L51Theme;Landroid/view/WindowManager;)V
    invoke-virtual { v8, v1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 109
    new-instance v1, Landroid/view/WindowManager$LayoutParams;
    const/4 v2, -1
    const/4 v3, -2
    const/16 v4, 2032
    const/16 v5, 8
    const/4 v6, -3
    invoke-direct/range { v1 .. v6 }, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V
    invoke-interface { v7, v8, v1 }, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 110
    iput-object v8, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->errorView:Landroid/view/View;
  :L9
    goto :L7
  :L10
  .line 111
    move-exception v1
    goto :L7
  :L11
  .line 87
    move-exception v1
    goto :L6
.end method

.method slide(Landroid/view/View;Z)V
  .catch Ljava/lang/Throwable; { :L1 .. :L14 } :L8
  .registers 7
  .prologue
    const/4 v1, 0
  .line 229
    if-nez p1, :L1
  :L0
  .line 254
    return-void
  :L1
  .line 233
    invoke-virtual { p1 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroid/view/WindowManager$LayoutParams;
  .line 234
    if-eqz v0, :L3
  .line 235
    if-eqz p2, :L9
  .line 236
    iget v2, v0, Landroid/view/WindowManager$LayoutParams;->flags:I
    or-int/lit8 v2, v2, 16
    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->flags:I
  :L2
  .line 240
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->wm:Landroid/view/WindowManager;
    invoke-interface { v2, p1, v0 }, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L3
  .line 243
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->nav:Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;
    if-ne p1, v2, :L10
    if-eqz v0, :L10
    iget v2, v0, Landroid/view/WindowManager$LayoutParams;->width:I
    if-lez v2, :L10
    const/4 v2, 1
    move v3, v2
  :L4
  .line 244
    if-eqz p2, :L11
    if-eqz v3, :L11
    iget v2, v0, Landroid/view/WindowManager$LayoutParams;->width:I
    int-to-float v2, v2
  :L5
  .line 246
    if-eqz p2, :L15
    if-nez v3, :L15
    if-eqz v0, :L15
  .line 247
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->status:Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;
    if-ne p1, v1, :L12
    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->height:I
    neg-int v0, v0
    int-to-float v0, v0
  :L6
  .line 249
    invoke-virtual { p1 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v1
    invoke-virtual { v1, v2 }, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v1
    invoke-virtual { v1, v0 }, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const-wide/16 v2, 250
    invoke-virtual { v0, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v1
  .line 250
    if-eqz p2, :L13
    new-instance v0, Landroid/view/animation/AccelerateInterpolator;
    const/high16 v2, 0x3fc00000
    invoke-direct { v0, v2 }, Landroid/view/animation/AccelerateInterpolator;-><init>(F)V
  :L7
    invoke-virtual { v1, v0 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->start()V
    goto :L0
  :L8
  .line 251
    move-exception v0
    goto :L0
  :L9
  .line 238
    iget v2, v0, Landroid/view/WindowManager$LayoutParams;->flags:I
    and-int/lit8 v2, v2, -17
    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->flags:I
    goto :L2
  :L10
  .line 243
    const/4 v2, 0
    move v3, v2
    goto :L4
  :L11
    move v2, v1
  .line 244
    goto :L5
  :L12
  .line 247
    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->height:I
    int-to-float v0, v0
    goto :L6
  :L13
  .line 250
    new-instance v0, Landroid/view/animation/DecelerateInterpolator;
    const/high16 v2, 0x3fc00000
    invoke-direct { v0, v2 }, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V
  :L14
    goto :L7
  :L15
    move v0, v1
    goto :L6
.end method

.method useOwnShade()Z
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L4
  .registers 6
  .prologue
    const/4 v1, 0
    const/4 v0, 1
  :L0
  .line 118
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
  .line 120
    return v0
  :L3
    move v0, v1
  .line 118
    goto :L2
  :L4
  .line 119
    move-exception v2
  .line 120
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/L51Theme;->shade:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    if-nez v2, :L2
    move v0, v1
    goto :L2
.end method
