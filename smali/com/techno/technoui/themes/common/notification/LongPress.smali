.class public final Lcom/techno/technoui/themes/common/notification/LongPress;
.super Ljava/lang/Object;
.source "LongPress.java"

.field final static H:Landroid/os/Handler;

.field static downTime:J

.field static downX:F

.field static downY:F

.field static pending:Ljava/lang/Runnable;

.field static seen:Z

.method static constructor <clinit>()V
  .registers 2
  .prologue
  .line 15
    new-instance v0, Landroid/os/Handler;
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v1
    invoke-direct { v0, v1 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    sput-object v0, Lcom/techno/technoui/themes/common/notification/LongPress;->H:Landroid/os/Handler;
  .line 18
    const-wide/16 v0, -1
    sput-wide v0, Lcom/techno/technoui/themes/common/notification/LongPress;->downTime:J
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .prologue
  .line 14
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static appInfo(Landroid/content/Context;)Z
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L4
  .registers 5
  .prologue
    const/4 v0, 0
  :L0
  .line 32
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    const-string v2, "theme"
    const-string v3, "android_40"
    invoke-interface { v1, v2, v3 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
  .line 33
    const-string v2, "android_41"
    invoke-virtual { v2, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :L2
    const-string v2, "android_41_43"
    invoke-virtual { v2, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :L2
    const-string v2, "android_42"
    invoke-virtual { v2, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :L2
    const-string v2, "android_43"
    invoke-virtual { v2, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
  :L1
    move-result v1
    if-eqz v1, :L3
  :L2
    const/4 v0, 1
  :L3
  .line 35
    return v0
  :L4
  .line 34
    move-exception v1
    goto :L3
.end method

.method static cancel()V
  .registers 2
  .prologue
  .line 44
    sget-object v0, Lcom/techno/technoui/themes/common/notification/LongPress;->pending:Ljava/lang/Runnable;
    if-eqz v0, :L0
  .line 45
    sget-object v0, Lcom/techno/technoui/themes/common/notification/LongPress;->H:Landroid/os/Handler;
    sget-object v1, Lcom/techno/technoui/themes/common/notification/LongPress;->pending:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  .line 46
    const/4 v0, 0
    sput-object v0, Lcom/techno/technoui/themes/common/notification/LongPress;->pending:Ljava/lang/Runnable;
  :L0
  .line 48
    return-void
.end method

.method static enabled(Landroid/content/Context;)Z
  .registers 2
  .prologue
  .line 40
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/notification/LongPress;->styleDirect(Landroid/content/Context;)Z
    move-result v0
    if-nez v0, :L0
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/notification/LongPress;->appInfo(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L2
  :L0
    const/4 v0, 1
  :L1
    return v0
  :L2
    const/4 v0, 0
    goto :L1
.end method

.method static fire(Landroid/view/View;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L3 } :L4
  .catch Ljava/lang/Throwable; { :L5 .. :L6 } :L4
  .registers 12
  :L0
  .prologue
  .line 136
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/notification/LongPress;->stillUnder(Landroid/view/View;)Z
    move-result v2
    if-nez v2, :L2
  :L1
  .line 157
    return-void
  :L2
  .line 139
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    const-string v3, "getNotification"
    const/4 v4, 0
    new-array v4, v4, [Ljava/lang/Class;
    invoke-virtual { v2, v3, v4 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v2
    const/4 v3, 0
    new-array v3, v3, [Ljava/lang/Object;
  .line 140
    invoke-virtual { v2, p0, v3 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    move-object v0, v2
    check-cast v0, Landroid/service/notification/StatusBarNotification;
    move-object v10, v0
  .line 141
    if-eqz v10, :L1
  .line 144
    invoke-static { }, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v2
  .line 145
    const/4 v6, 3
    const/4 v7, 0
    const/4 v8, 0
    const/4 v9, 0
    move-wide v4, v2
    invoke-static/range { v2 .. v9 }, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;
    move-result-object v2
  .line 146
    invoke-virtual { p0, v2 }, Landroid/view/View;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
  .line 147
    invoke-virtual { v2 }, Landroid/view/MotionEvent;->recycle()V
  .line 148
    invoke-virtual { p0 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-static { v2 }, Lcom/techno/technoui/themes/common/notification/LongPress;->styleDirect(Landroid/content/Context;)Z
    move-result v2
    if-nez v2, :L5
    invoke-virtual { p0 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-static { v2 }, Lcom/techno/technoui/themes/common/notification/LongPress;->appInfo(Landroid/content/Context;)Z
    move-result v2
    if-eqz v2, :L5
  .line 149
    invoke-static { p0, v10 }, Lcom/techno/technoui/themes/common/notification/AppInfoPopup;->show(Landroid/view/View;Landroid/service/notification/StatusBarNotification;)V
  :L3
    goto :L1
  :L4
  .line 153
    move-exception v2
  .line 154
    invoke-virtual { p0 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v3
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v5, "Style fire: "
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    const/4 v4, 1
    invoke-static { v3, v2, v4 }, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v2
  .line 155
    invoke-virtual { v2 }, Landroid/widget/Toast;->show()V
    goto :L1
  :L5
  .line 151
    invoke-virtual { p0 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-static { v2, v10 }, Lcom/techno/technoui/themes/common/notification/NotifStyle;->show(Landroid/content/Context;Landroid/service/notification/StatusBarNotification;)V
  :L6
    goto :L1
.end method

.method static inside(Landroid/view/View;Landroid/view/MotionEvent;)Z
  .catch Ljava/lang/Throwable; { :L4 .. :L5 } :L6
  .registers 7
  .prologue
    const/4 v1, 0
  .line 107
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v2
  .line 108
    invoke-virtual { p0 }, Landroid/view/View;->getVisibility()I
    move-result v3
    if-nez v3, :L0
    invoke-virtual { p0 }, Landroid/view/View;->getAlpha()F
    move-result v3
    const/4 v4, 0
    cmpg-float v3, v3, v4
    if-gtz v3, :L2
  :L0
    move v0, v1
  :L1
  .line 123
    return v0
  :L2
  .line 111
    invoke-virtual { p0 }, Landroid/view/View;->getLeft()I
    move-result v3
    int-to-float v3, v3
    cmpg-float v3, v0, v3
    if-ltz v3, :L3
    invoke-virtual { p0 }, Landroid/view/View;->getRight()I
    move-result v3
    int-to-float v3, v3
    cmpl-float v0, v0, v3
    if-gez v0, :L3
    invoke-virtual { p0 }, Landroid/view/View;->getTop()I
    move-result v0
    int-to-float v0, v0
    cmpg-float v0, v2, v0
    if-ltz v0, :L3
    invoke-virtual { p0 }, Landroid/view/View;->getBottom()I
    move-result v0
    int-to-float v0, v0
    cmpl-float v0, v2, v0
    if-ltz v0, :L4
  :L3
    move v0, v1
  .line 112
    goto :L1
  :L4
  .line 116
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v0
    const-string v3, "getContentHeight"
    const/4 v4, 0
    new-array v4, v4, [Ljava/lang/Class;
    invoke-virtual { v0, v3, v4 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v0
    const/4 v3, 0
    new-array v3, v3, [Ljava/lang/Object;
    invoke-virtual { v0, p0, v3 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Integer;
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
  .line 117
    if-lez v0, :L7
    invoke-virtual { p0 }, Landroid/view/View;->getTop()I
  :L5
    move-result v3
    add-int/2addr v0, v3
    int-to-float v0, v0
    cmpl-float v0, v2, v0
    if-ltz v0, :L7
    move v0, v1
  .line 118
    goto :L1
  :L6
  .line 120
    move-exception v0
  :L7
  .line 123
    const/4 v0, 1
    goto :L1
.end method

.method static stillUnder(Landroid/view/View;)Z
  .registers 7
  .prologue
    const/4 v0, 1
    const/4 v1, 0
  .line 128
    const/4 v2, 2
    new-array v2, v2, [I
  .line 129
    invoke-virtual { p0, v2 }, Landroid/view/View;->getLocationOnScreen([I)V
  .line 130
    invoke-virtual { p0 }, Landroid/view/View;->isShown()Z
    move-result v3
    if-eqz v3, :L1
    sget v3, Lcom/techno/technoui/themes/common/notification/LongPress;->downX:F
    aget v4, v2, v1
    int-to-float v4, v4
    cmpl-float v3, v3, v4
    if-ltz v3, :L1
    sget v3, Lcom/techno/technoui/themes/common/notification/LongPress;->downX:F
    aget v4, v2, v1
    invoke-virtual { p0 }, Landroid/view/View;->getWidth()I
    move-result v5
    add-int/2addr v4, v5
    int-to-float v4, v4
    cmpg-float v3, v3, v4
    if-gez v3, :L1
    sget v3, Lcom/techno/technoui/themes/common/notification/LongPress;->downY:F
    aget v4, v2, v0
    int-to-float v4, v4
    cmpl-float v3, v3, v4
    if-ltz v3, :L1
    sget v3, Lcom/techno/technoui/themes/common/notification/LongPress;->downY:F
    aget v2, v2, v0
  .line 131
    invoke-virtual { p0 }, Landroid/view/View;->getHeight()I
    move-result v4
    add-int/2addr v2, v4
    int-to-float v2, v2
    cmpg-float v2, v3, v2
    if-gez v2, :L1
  :L0
  .line 130
    return v0
  :L1
    move v0, v1
  .line 131
    goto :L0
.end method

.method static styleDirect(Landroid/content/Context;)Z
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 5
  .prologue
    const/4 v0, 0
  :L0
  .line 23
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/recents/Rc;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    const-string v2, "notif_style_direct"
    const/4 v3, 0
    invoke-interface { v1, v2, v3 }, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
  :L1
    move-result v0
  :L2
  .line 25
    return v0
  :L3
  .line 24
    move-exception v1
    goto :L2
.end method

.method public static track(Ljava/lang/Object;Landroid/view/MotionEvent;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L4 } :L5
  .catch Ljava/lang/Throwable; { :L7 .. :L11 } :L5
  .registers 11
  .prologue
    const/4 v8, 1
  :L0
  .line 52
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v2
  .line 53
    if-nez v2, :L6
  .line 54
    sget-object v2, Lcom/techno/technoui/themes/common/notification/LongPress;->pending:Ljava/lang/Runnable;
    if-eqz v2, :L2
    sget-wide v2, Lcom/techno/technoui/themes/common/notification/LongPress;->downTime:J
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getDownTime()J
    move-result-wide v4
    cmp-long v2, v2, v4
    if-nez v2, :L2
  :L1
  .line 103
    return-void
  :L2
  .line 57
    invoke-static { }, Lcom/techno/technoui/themes/common/notification/LongPress;->cancel()V
  .line 58
    invoke-static { }, Lcom/techno/technoui/themes/common/notification/AppInfoPopup;->dismissOpen()V
  .line 59
    instance-of v2, p0, Landroid/view/ViewGroup;
    if-eqz v2, :L1
  .line 62
    move-object v0, p0
    check-cast v0, Landroid/view/ViewGroup;
    move-object v2, v0
  .line 63
    invoke-virtual { v2 }, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;
    move-result-object v3
    invoke-static { v3 }, Lcom/techno/technoui/themes/common/notification/LongPress;->enabled(Landroid/content/Context;)Z
    move-result v3
    if-eqz v3, :L1
  .line 66
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v3
    const-string v4, "getChildAtPosition"
    const/4 v5, 1
    new-array v5, v5, [Ljava/lang/Class;
    const/4 v6, 0
    const-class v7, Landroid/view/MotionEvent;
    aput-object v7, v5, v6
    invoke-virtual { v3, v4, v5 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v3
    const/4 v4, 1
    new-array v4, v4, [Ljava/lang/Object;
    const/4 v5, 0
    aput-object p1, v4, v5
  .line 67
    invoke-virtual { v3, p0, v4 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Landroid/view/View;
  .line 68
    if-eqz v3, :L1
    invoke-static { v3, p1 }, Lcom/techno/technoui/themes/common/notification/LongPress;->inside(Landroid/view/View;Landroid/view/MotionEvent;)Z
    move-result v4
    if-eqz v4, :L1
  .line 71
    sget-boolean v4, Lcom/techno/technoui/themes/common/notification/LongPress;->seen:Z
    if-nez v4, :L3
    invoke-virtual { v2 }, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;
    move-result-object v4
    invoke-static { v4 }, Lcom/techno/technoui/themes/common/notification/LongPress;->styleDirect(Landroid/content/Context;)Z
    move-result v4
    if-eqz v4, :L3
  .line 72
    const/4 v4, 1
    sput-boolean v4, Lcom/techno/technoui/themes/common/notification/LongPress;->seen:Z
  .line 73
    invoke-virtual { v2 }, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;
    move-result-object v2
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v5, "Style: hold detected on "
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
  .line 74
    invoke-virtual { v3 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    const/4 v5, 0
  .line 73
    invoke-static { v2, v4, v5 }, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v2
  .line 74
    invoke-virtual { v2 }, Landroid/widget/Toast;->show()V
  :L3
  .line 76
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getRawX()F
    move-result v2
    sput v2, Lcom/techno/technoui/themes/common/notification/LongPress;->downX:F
  .line 77
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v2
    sput v2, Lcom/techno/technoui/themes/common/notification/LongPress;->downY:F
  .line 78
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getDownTime()J
    move-result-wide v4
    sput-wide v4, Lcom/techno/technoui/themes/common/notification/LongPress;->downTime:J
  .line 79
    new-instance v2, Lcom/techno/technoui/themes/common/notification/LongPress$1;
    invoke-direct { v2, v3 }, Lcom/techno/technoui/themes/common/notification/LongPress$1;-><init>(Landroid/view/View;)V
    sput-object v2, Lcom/techno/technoui/themes/common/notification/LongPress;->pending:Ljava/lang/Runnable;
  .line 86
    sget-object v2, Lcom/techno/technoui/themes/common/notification/LongPress;->H:Landroid/os/Handler;
    sget-object v3, Lcom/techno/technoui/themes/common/notification/LongPress;->pending:Ljava/lang/Runnable;
    invoke-static { }, Landroid/view/ViewConfiguration;->getLongPressTimeout()I
    move-result v4
    int-to-long v4, v4
    invoke-virtual { v2, v3, v4, v5 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
  :L4
    goto/16 :L1
  :L5
  .line 97
    move-exception v2
  .line 98
    instance-of v3, p0, Landroid/view/ViewGroup;
    if-eqz v3, :L1
  .line 99
    check-cast p0, Landroid/view/ViewGroup;
    invoke-virtual { p0 }, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;
    move-result-object v3
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v5, "Style track: "
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-static { v3, v2, v8 }, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v2
  .line 100
    invoke-virtual { v2 }, Landroid/widget/Toast;->show()V
    goto/16 :L1
  :L6
  .line 87
    const/4 v3, 2
    if-ne v2, v3, :L9
  :L7
  .line 88
    sget-object v2, Lcom/techno/technoui/themes/common/notification/LongPress;->pending:Ljava/lang/Runnable;
    if-eqz v2, :L1
    instance-of v2, p0, Landroid/view/ViewGroup;
    if-eqz v2, :L1
  .line 89
    move-object v0, p0
    check-cast v0, Landroid/view/ViewGroup;
    move-object v2, v0
    invoke-virtual { v2 }, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-static { v2 }, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I
    move-result v2
  .line 90
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getRawX()F
    move-result v3
    sget v4, Lcom/techno/technoui/themes/common/notification/LongPress;->downX:F
    sub-float/2addr v3, v4
    invoke-static { v3 }, Ljava/lang/Math;->abs(F)F
    move-result v3
    int-to-float v4, v2
    cmpl-float v3, v3, v4
    if-gtz v3, :L8
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v3
    sget v4, Lcom/techno/technoui/themes/common/notification/LongPress;->downY:F
    sub-float/2addr v3, v4
    invoke-static { v3 }, Ljava/lang/Math;->abs(F)F
    move-result v3
    int-to-float v2, v2
    cmpl-float v2, v3, v2
    if-lez v2, :L1
  :L8
  .line 91
    invoke-static { }, Lcom/techno/technoui/themes/common/notification/LongPress;->cancel()V
    goto/16 :L1
  :L9
  .line 94
    if-eq v2, v8, :L10
    const/4 v3, 3
    if-ne v2, v3, :L1
  :L10
  .line 95
    invoke-static { }, Lcom/techno/technoui/themes/common/notification/LongPress;->cancel()V
  :L11
    goto/16 :L1
.end method
