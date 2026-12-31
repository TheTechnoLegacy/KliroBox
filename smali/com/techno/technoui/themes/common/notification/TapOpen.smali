.class public final Lcom/techno/technoui/themes/common/notification/TapOpen;
.super Ljava/lang/Object;
.source "TapOpen.java"

.field static active:Z

.field static downT:J

.field static downX:F

.field static downY:F

.method public constructor <init>()V
  .registers 1
  .prologue
  .line 14
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static intercept(Ljava/lang/Object;Landroid/view/MotionEvent;)Z
  .catch Ljava/lang/Throwable; { :L3 .. :L4 } :L10
  .catch Ljava/lang/Throwable; { :L6 .. :L7 } :L9
  .registers 8
  .prologue
    const/4 v1, 1
    const/4 v0, 0
  .line 38
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v2
  .line 39
    if-nez v2, :L2
  .line 40
    sput-boolean v0, Lcom/techno/technoui/themes/common/notification/TapOpen;->active:Z
  .line 41
    invoke-static { }, Lcom/techno/technoui/themes/common/notification/TapOpen;->tapMode()Z
    move-result v2
    if-eqz v2, :L0
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/notification/TapOpen;->isOpen(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L1
  :L0
  .line 72
    return v0
  :L1
  .line 44
    sput-boolean v1, Lcom/techno/technoui/themes/common/notification/TapOpen;->active:Z
  .line 45
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getRawX()F
    move-result v0
    sput v0, Lcom/techno/technoui/themes/common/notification/TapOpen;->downX:F
  .line 46
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v0
    sput v0, Lcom/techno/technoui/themes/common/notification/TapOpen;->downY:F
  .line 47
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getEventTime()J
    move-result-wide v2
    sput-wide v2, Lcom/techno/technoui/themes/common/notification/TapOpen;->downT:J
    move v0, v1
  .line 48
    goto :L0
  :L2
  .line 50
    sget-boolean v3, Lcom/techno/technoui/themes/common/notification/TapOpen;->active:Z
    if-eqz v3, :L0
  .line 53
    if-ne v2, v1, :L8
  .line 54
    sput-boolean v0, Lcom/techno/technoui/themes/common/notification/TapOpen;->active:Z
  .line 55
    const/16 v0, 24
  :L3
  .line 57
    sget-object v2, Lcom/techno/technoui/UiAccessibilityService;->instance:Lcom/techno/technoui/UiAccessibilityService;
    invoke-static { v2 }, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I
  :L4
    move-result v0
  :L5
  .line 61
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getRawX()F
    move-result v2
    sget v3, Lcom/techno/technoui/themes/common/notification/TapOpen;->downX:F
    sub-float/2addr v2, v3
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v3
    sget v4, Lcom/techno/technoui/themes/common/notification/TapOpen;->downY:F
    sub-float/2addr v3, v4
  .line 62
    mul-float/2addr v2, v2
    mul-float/2addr v3, v3
    add-float/2addr v2, v3
    mul-int/2addr v0, v0
    int-to-float v0, v0
    const/high16 v3, 0x40800000
    mul-float/2addr v0, v3
    cmpg-float v0, v2, v0
    if-gtz v0, :L7
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getEventTime()J
    move-result-wide v2
    sget-wide v4, Lcom/techno/technoui/themes/common/notification/TapOpen;->downT:J
    sub-long/2addr v2, v4
    const-wide/16 v4, 500
    cmp-long v0, v2, v4
    if-gez v0, :L7
  :L6
  .line 64
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v0
    const-string v2, "expand"
    const/4 v3, 0
    new-array v3, v3, [Ljava/lang/Class;
    invoke-virtual { v0, v2, v3 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v0
    const/4 v2, 0
    new-array v2, v2, [Ljava/lang/Object;
    invoke-virtual { v0, p0, v2 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  :L7
    move v0, v1
  .line 72
    goto :L0
  :L8
  .line 69
    const/4 v3, 3
    if-ne v2, v3, :L7
  .line 70
    sput-boolean v0, Lcom/techno/technoui/themes/common/notification/TapOpen;->active:Z
    goto :L7
  :L9
  .line 65
    move-exception v0
    goto :L7
  :L10
  .line 58
    move-exception v2
    goto :L5
.end method

.method static isOpen(Ljava/lang/Object;)Z
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 5
  .prologue
    const/4 v1, 0
  :L0
  .line 30
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v0
    const-string v2, "isOpen"
    const/4 v3, 0
    new-array v3, v3, [Ljava/lang/Class;
    invoke-virtual { v0, v2, v3 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v0
    const/4 v2, 0
    new-array v2, v2, [Ljava/lang/Object;
    invoke-virtual { v0, p0, v2 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Boolean;
    invoke-virtual { v0 }, Ljava/lang/Boolean;->booleanValue()Z
  :L1
    move-result v0
  :L2
  .line 32
    return v0
  :L3
  .line 31
    move-exception v0
    move v0, v1
  .line 32
    goto :L2
.end method

.method public static tapMode()Z
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 5
  .prologue
    const/4 v0, 0
  :L0
  .line 21
    sget-object v1, Lcom/techno/technoui/UiAccessibilityService;->instance:Lcom/techno/technoui/UiAccessibilityService;
  .line 22
    if-eqz v1, :L2
    const-string v2, "tap"
    invoke-static { v1 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    const-string v3, "notif_open_mode"
    const-string v4, "drag"
    invoke-interface { v1, v3, v4 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v2, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
  :L1
    move-result v1
    if-eqz v1, :L2
    const/4 v0, 1
  :L2
  .line 24
    return v0
  :L3
  .line 23
    move-exception v1
    goto :L2
.end method
