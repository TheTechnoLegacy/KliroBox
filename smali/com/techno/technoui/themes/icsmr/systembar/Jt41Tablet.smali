.class public final Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/themes/common/UiTheme;
.implements Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Host;
.implements Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$Host;
.implements Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker$Host;
.source "Jt41Tablet.java"

.field private bar:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;

.field private fullscreen:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;

.field private ime:Z

.field private last:[Landroid/service/notification/StatusBarNotification;

.field private final listener:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector$Listener;

.field private navHidden:Z

.field private panel:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;

.field private prefs:Landroid/content/SharedPreferences;

.field private status:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status;

.field private statusHidden:Z

.field private strip:Landroid/view/View;

.field private svc:Landroid/accessibilityservice/AccessibilityService;

.field private final ticked:Ljava/util/HashSet;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/HashSet",
      "<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field private ticker:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;

.field private final watch:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

.field private wm:Landroid/view/WindowManager;

.method public constructor <init>()V
  .registers 2
  .prologue
  .line 22
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 34
    new-instance v0, Ljava/util/HashSet;
    invoke-direct { v0 }, Ljava/util/HashSet;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->ticked:Ljava/util/HashSet;
  .line 36
    new-instance v0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet$1;-><init>(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->watch:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;
  .line 54
    new-instance v0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet$2;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet$2;-><init>(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->listener:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector$Listener;
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;)Landroid/accessibilityservice/AccessibilityService;
  .registers 2
  .prologue
  .line 22
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->svc:Landroid/accessibilityservice/AccessibilityService;
    return-object v0
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;)V
  .registers 1
  .prologue
  .line 22
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->applyVisibility()V
    return-void
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;)V
  .registers 1
  .prologue
  .line 22
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->feed()V
    return-void
.end method

.method static synthetic access$302(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;Z)Z
  .registers 2
  .prologue
  .line 22
    iput-boolean p1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->statusHidden:Z
    return p1
.end method

.method static synthetic access$402(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;Z)Z
  .registers 2
  .prologue
  .line 22
    iput-boolean p1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->navHidden:Z
    return p1
.end method

.method private addStrip()V
  .catch Ljava/lang/Throwable; { :L1 .. :L2 } :L4
  .registers 8
  .prologue
    const/4 v1, -1
  .line 106
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v0 }, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v2, "status_bar_height"
    const-string v3, "dimen"
    const-string v4, "android"
    invoke-virtual { v0, v2, v3, v4 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
  .line 107
    if-lez v0, :L3
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v2 }, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    invoke-virtual { v2, v0 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v2
  :L0
  .line 108
    new-instance v6, Landroid/view/View;
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v6, v0 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
  .line 109
    const/high16 v0, 0xff000000
    invoke-virtual { v6, v0 }, Landroid/view/View;->setBackgroundColor(I)V
  .line 110
    new-instance v0, Landroid/view/WindowManager$LayoutParams;
    const/16 v3, 2032
    const/16 v4, 824
    move v5, v1
    invoke-direct/range { v0 .. v5 }, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V
  .line 111
    const/16 v1, 48
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I
  .line 112
    const-string v1, "JtTopStrip"
    invoke-virtual { v0, v1 }, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V
  :L1
  .line 114
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->wm:Landroid/view/WindowManager;
    invoke-interface { v1, v6, v0 }, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 115
    iput-object v6, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->strip:Landroid/view/View;
  :L2
  .line 119
    return-void
  :L3
  .line 107
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->svc:Landroid/accessibilityservice/AccessibilityService;
    const/high16 v2, 0x41c00000
    invoke-static { v0, v2 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R;->dp(Landroid/content/Context;F)I
    move-result v2
    goto :L0
  :L4
  .line 116
    move-exception v0
  .line 117
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->strip:Landroid/view/View;
    goto :L2
.end method

.method private applyVisibility()V
  .registers 5
  .prologue
    const/16 v1, 8
    const/4 v2, 0
  .line 122
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->svc:Landroid/accessibilityservice/AccessibilityService;
    if-nez v0, :L1
  :L0
  .line 138
    return-void
  :L1
  .line 125
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->strip:Landroid/view/View;
    if-eqz v0, :L3
  .line 126
    iget-object v3, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->strip:Landroid/view/View;
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->statusHidden:Z
    if-eqz v0, :L8
    move v0, v1
  :L2
    invoke-virtual { v3, v0 }, Landroid/view/View;->setVisibility(I)V
  :L3
  .line 129
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->statusHidden:Z
    if-eqz v0, :L9
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->navHidden:Z
    if-eqz v0, :L9
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->isNavBarHiddenInFullscreen(Landroid/content/Context;)Z
    move-result v0
    if-nez v0, :L4
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->svc:Landroid/accessibilityservice/AccessibilityService;
  .line 130
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->isStatusBarHiddenInFullscreen(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L9
  :L4
    const/4 v0, 1
  :L5
  .line 131
    iget-object v3, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->bar:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;
    if-eqz v3, :L7
  .line 132
    iget-object v3, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->bar:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;
    if-eqz v0, :L10
  :L6
    invoke-virtual { v3, v1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->setVisibility(I)V
  :L7
  .line 134
    if-eqz v0, :L0
  .line 135
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->panel:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->collapse()V
  .line 136
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->ticker:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->halt()V
    goto :L0
  :L8
    move v0, v2
  .line 126
    goto :L2
  :L9
    move v0, v2
  .line 130
    goto :L5
  :L10
    move v1, v2
  .line 132
    goto :L6
.end method

.method private dnd()Z
  .registers 4
  .prologue
  .line 200
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->prefs:Landroid/content/SharedPreferences;
    const-string v1, "jt41_dnd"
    const/4 v2, 0
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    return v0
.end method

.method private feed()V
  .registers 5
  .prologue
  .line 204
    const-string v0, "off"
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->mode()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
  .line 205
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->bar:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;
    if-eqz v0, :L0
  .line 206
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->bar:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->last:[Landroid/service/notification/StatusBarNotification;
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->dnd()Z
    move-result v3
    invoke-virtual { v0, v2, v3, v1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->setNotifications([Landroid/service/notification/StatusBarNotification;ZZ)V
  :L0
  .line 208
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->panel:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;
    if-eqz v0, :L2
  .line 209
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->panel:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;
    if-eqz v1, :L4
    const/4 v0, 0
  :L1
    invoke-virtual { v2, v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->setNotifications([Landroid/service/notification/StatusBarNotification;)V
  :L2
  .line 211
    if-eqz v1, :L3
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->ticker:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;
    if-eqz v0, :L3
  .line 212
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->ticker:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->halt()V
  :L3
  .line 214
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->svc:Landroid/accessibilityservice/AccessibilityService;
    const-string v1, "replace"
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->mode()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/common/notification/IcsHeadsUp;->apply(Landroid/content/Context;Z)V
  .line 215
    return-void
  :L4
  .line 209
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->last:[Landroid/service/notification/StatusBarNotification;
    goto :L1
.end method

.method private mode()Ljava/lang/String;
  .registers 2
  .prologue
  .line 196
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->notificationsMode(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method private remove(Landroid/view/View;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .prologue
  .line 173
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->wm:Landroid/view/WindowManager;
    invoke-interface { v0, p1 }, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
  :L1
  .line 177
    return-void
  :L2
  .line 174
    move-exception v0
    goto :L1
.end method

.method public attach(Landroid/accessibilityservice/AccessibilityService;)V
  .catch Ljava/lang/Throwable; { :L1 .. :L4 } :L6
  .registers 9
  .prologue
    const/4 v6, 0
  .line 65
    iput-object p1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->svc:Landroid/accessibilityservice/AccessibilityService;
  .line 66
    const-string v0, "window"
    invoke-virtual { p1, v0 }, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/WindowManager;
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->wm:Landroid/view/WindowManager;
  .line 67
    invoke-static { p1 }, Lcom/techno/technoui/themes/common/recents/Rc;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->prefs:Landroid/content/SharedPreferences;
  .line 68
    new-instance v0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status;
    invoke-direct { v0, p1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->status:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status;
  .line 69
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->status:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status;->start()V
  .line 70
    new-instance v0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->status:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status;
    invoke-direct { v0, p1, v1, p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;-><init>(Landroid/accessibilityservice/AccessibilityService;Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status;Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$Host;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->panel:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;
  .line 71
    new-instance v0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;
    invoke-direct { v0, p1, p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;-><init>(Landroid/accessibilityservice/AccessibilityService;Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker$Host;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->ticker:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;
  .line 72
    invoke-static { p1 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->isNavBarEnabled(Landroid/content/Context;)Z
    move-result v4
    invoke-static { p1 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->isStatusBarEnabled(Landroid/content/Context;)Z
    move-result v5
  .line 73
    if-nez v4, :L0
    if-eqz v5, :L4
  :L0
  .line 74
    new-instance v0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;
    iget-object v3, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->status:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status;
    move-object v1, p1
    move-object v2, p0
    invoke-direct/range { v0 .. v5 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;-><init>(Landroid/accessibilityservice/AccessibilityService;Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Host;Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status;ZZ)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->bar:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;
  .line 75
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->bar:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;
    const/high16 v1, 0xff000000
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->setBackgroundColor(I)V
  .line 76
    new-instance v0, Landroid/view/WindowManager$LayoutParams;
    const/4 v1, -1
    invoke-static { p1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->height(Landroid/content/Context;)I
    move-result v2
    const/16 v3, 2032
    const v4, 16778024
    const/4 v5, -3
    invoke-direct/range { v0 .. v5 }, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V
  .line 77
    const/16 v1, 80
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I
  .line 78
    const-string v1, "SystemBar"
    invoke-virtual { v0, v1 }, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V
  .line 79
    invoke-static { p1, v0 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->navInset(Landroid/content/Context;Landroid/view/WindowManager$LayoutParams;)V
  :L1
  .line 81
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->wm:Landroid/view/WindowManager;
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->bar:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;
    invoke-interface { v1, v2, v0 }, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 84
    invoke-static { p1 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "system_bar_transparent"
    const/4 v2, 0
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
  .line 85
    if-eqz v0, :L2
  .line 86
    invoke-virtual { p1 }, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    const-string v2, "kk_nav_background"
    const-string v3, "drawable"
    invoke-virtual { p1 }, Landroid/accessibilityservice/AccessibilityService;->getPackageName()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v1, v2, v3, v4 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
  .line 87
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->bar:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;
    invoke-virtual { v2, v1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->setBackgroundResource(I)V
  :L2
  .line 89
    if-eqz v0, :L5
    invoke-static { p1 }, Lcom/techno/technoui/themes/common/systembar/SysBar;->nonRoot(Landroid/content/Context;)Z
    move-result v0
    if-nez v0, :L5
    const/4 v0, 1
  :L3
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/systembar/SysBar;->sys(Z)V
  .line 90
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->bar:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->wm:Landroid/view/WindowManager;
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/common/navigationbar/NavFix;->watch(Landroid/view/View;Landroid/view/WindowManager;)V
  .line 91
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->bar:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;
    iget-boolean v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->ime:Z
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->setImeVisible(Z)V
  :L4
  .line 96
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->addStrip()V
  .line 97
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->feed()V
  .line 98
    iput-boolean v6, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->navHidden:Z
    iput-boolean v6, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->statusHidden:Z
  .line 99
    new-instance v0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->listener:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector$Listener;
    invoke-direct { v0, p1, v1 }, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;-><init>(Landroid/content/Context;Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector$Listener;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->fullscreen:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;
  .line 100
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->fullscreen:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->attach()V
  .line 101
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->prefs:Landroid/content/SharedPreferences;
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->watch:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;
    invoke-interface { v0, v1 }, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V
  .line 102
    return-void
  :L5
    move v0, v6
  .line 89
    goto :L3
  :L6
  .line 92
    move-exception v0
  .line 93
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->bar:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;
    goto :L4
.end method

.method public detach()V
  .registers 4
  .prologue
    const/4 v2, 0
  .line 142
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->prefs:Landroid/content/SharedPreferences;
    if-eqz v0, :L0
  .line 143
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->prefs:Landroid/content/SharedPreferences;
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->watch:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;
    invoke-interface { v0, v1 }, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V
  :L0
  .line 145
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->fullscreen:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;
    if-eqz v0, :L1
  .line 146
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->fullscreen:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->detach()V
  .line 147
    iput-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->fullscreen:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;
  :L1
  .line 149
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->ticker:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;
    if-eqz v0, :L2
  .line 150
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->ticker:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->halt()V
  :L2
  .line 152
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->panel:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;
    if-eqz v0, :L3
  .line 153
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->panel:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->destroy()V
  .line 154
    iput-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->panel:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;
  :L3
  .line 156
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->bar:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;
    if-eqz v0, :L4
  .line 157
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->bar:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->destroy()V
  .line 158
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->bar:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->remove(Landroid/view/View;)V
  .line 159
    iput-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->bar:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;
  :L4
  .line 161
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->strip:Landroid/view/View;
    if-eqz v0, :L5
  .line 162
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->strip:Landroid/view/View;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->remove(Landroid/view/View;)V
  .line 163
    iput-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->strip:Landroid/view/View;
  :L5
  .line 165
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->status:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status;
    if-eqz v0, :L6
  .line 166
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->status:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status;->stop()V
  :L6
  .line 168
    iput-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->ticker:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;
  .line 169
    return-void
.end method

.method public interceptKey(I)Z
  .registers 5
  .prologue
    const/4 v0, 1
    const/4 v1, 0
  .line 266
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->panel:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;
    if-eqz v2, :L2
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->panel:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->isOpen()Z
    move-result v2
    if-eqz v2, :L2
  .line 267
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->panel:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->collapse()V
  .line 268
    if-ne p1, v0, :L1
  :L0
  .line 270
    return v0
  :L1
    move v0, v1
  .line 268
    goto :L0
  :L2
    move v0, v1
  .line 270
    goto :L0
.end method

.method public onConfigurationChanged()V
  .registers 2
  .prologue
  .line 181
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->svc:Landroid/accessibilityservice/AccessibilityService;
    if-eqz v0, :L0
  .line 182
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->detach()V
  .line 183
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->attach(Landroid/accessibilityservice/AccessibilityService;)V
  :L0
  .line 185
    return-void
.end method

.method public onDoNotDisturbChanged()V
  .registers 2
  .prologue
  .line 294
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->dnd()Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->ticker:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;
    if-eqz v0, :L0
  .line 295
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->ticker:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->halt()V
  :L0
  .line 297
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->feed()V
  .line 298
    return-void
.end method

.method public onImeVisibilityChanged(Z)V
  .registers 3
  .prologue
  .line 189
    iput-boolean p1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->ime:Z
  .line 190
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->bar:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;
    if-eqz v0, :L0
  .line 191
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->bar:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->setImeVisible(Z)V
  :L0
  .line 193
    return-void
.end method

.method public onKeyUsed(I)V
  .registers 2
  .prologue
  .line 275
    return-void
.end method

.method public onNotificationPosted(Landroid/service/notification/StatusBarNotification;)V
  .registers 6
  .prologue
  .line 219
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->ticker:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->bar:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->panel:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->isOpen()Z
    move-result v0
    if-nez v0, :L0
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->dnd()Z
    move-result v0
    if-nez v0, :L0
    const-string v0, "off"
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->mode()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->svc:Landroid/accessibilityservice/AccessibilityService;
  .line 220
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->isStatusBarEnabled(Landroid/content/Context;)Z
    move-result v0
    if-nez v0, :L1
  :L0
  .line 238
    return-void
  :L1
  .line 223
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v2
  .line 224
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->ticked:Ljava/util/HashSet;
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L5
    const/4 v0, 1
  :L2
  .line 225
    if-eqz v0, :L3
    iget v0, v2, Landroid/app/Notification;->flags:I
    and-int/lit8 v0, v0, 8
    if-nez v0, :L0
  :L3
  .line 228
    iget-object v0, v2, Landroid/app/Notification;->tickerText:Ljava/lang/CharSequence;
  .line 229
    if-nez v0, :L4
    const-string v1, "replace"
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->mode()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v1, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L4
    iget v1, v2, Landroid/app/Notification;->priority:I
    if-ltz v1, :L4
    iget v1, v2, Landroid/app/Notification;->flags:I
    and-int/lit8 v1, v1, 2
    if-nez v1, :L4
  .line 231
    iget-object v0, v2, Landroid/app/Notification;->extras:Landroid/os/Bundle;
    const-string v1, "android.title"
    invoke-virtual { v0, v1 }, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;
    move-result-object v1
  .line 232
    iget-object v0, v2, Landroid/app/Notification;->extras:Landroid/os/Bundle;
    const-string v2, "android.text"
    invoke-virtual { v0, v2 }, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;
    move-result-object v0
  .line 233
    if-nez v1, :L6
  :L4
  .line 235
    if-eqz v0, :L0
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->bar:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->getVisibility()I
    move-result v1
    if-nez v1, :L0
  .line 236
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->ticker:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;
    invoke-virtual { v1, p1, v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->add(Landroid/service/notification/StatusBarNotification;Ljava/lang/CharSequence;)V
    goto :L0
  :L5
  .line 224
    const/4 v0, 0
    goto :L2
  :L6
  .line 233
    if-nez v0, :L7
    move-object v0, v1
    goto :L4
  :L7
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, ": "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto :L4
.end method

.method public onNotificationRemoved(Landroid/service/notification/StatusBarNotification;)V
  .registers 5
  .prologue
  .line 242
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->ticked:Ljava/util/HashSet;
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z
  .line 243
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->ticker:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;
    if-eqz v0, :L0
  .line 244
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->ticker:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;
    move-result-object v1
    const/4 v2, 1
    invoke-virtual { v0, v1, v2 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->remove(Ljava/lang/String;Z)V
  :L0
  .line 246
    return-void
.end method

.method public onNotificationsChanged([Landroid/service/notification/StatusBarNotification;)V
  .registers 3
  .prologue
  .line 250
    iput-object p1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->last:[Landroid/service/notification/StatusBarNotification;
  .line 251
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->svc:Landroid/accessibilityservice/AccessibilityService;
    if-eqz v0, :L0
  .line 252
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->feed()V
  :L0
  .line 254
    return-void
.end method

.method public onPanelShown(Z)V
  .registers 4
  .prologue
  .line 287
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->bar:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;
    if-eqz v0, :L1
  .line 288
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->bar:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;
    if-nez p1, :L2
    const/4 v0, 1
  :L0
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->setTriggerVisible(Z)V
  :L1
  .line 290
    return-void
  :L2
  .line 288
    const/4 v0, 0
    goto :L0
.end method

.method public onTicking(Z)V
  .registers 3
  .prologue
  .line 302
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->bar:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;
    if-eqz v0, :L0
  .line 303
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->bar:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->setTickerShowing(Z)V
  :L0
  .line 305
    return-void
.end method

.method public onWindowsChanged()V
  .registers 2
  .prologue
  .line 258
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->fullscreen:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;
    if-eqz v0, :L0
  .line 259
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->fullscreen:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->evaluate()V
  :L0
  .line 261
    return-void
.end method

.method public openPanel()V
  .registers 4
  .prologue
  .line 279
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->panel:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->prefs:Landroid/content/SharedPreferences;
    const-string v1, "use_notification_panel"
    const/4 v2, 1
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    if-eqz v0, :L0
  .line 280
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->ticker:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->halt()V
  .line 281
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->panel:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->expand()V
  :L0
  .line 283
    return-void
.end method
