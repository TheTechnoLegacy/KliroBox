.class public final Lcom/techno/technoui/l51/L51Heads;
.super Ljava/lang/Object;
.source "L51Heads.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/l51/L51Heads$Root;
  }
.end annotation

.field final static ANIM_MS:I = 200

.field final static DECAY_MS:I = 10000

.field final static SENSITIVITY_MS:I = 700

.field final static SNOOZE_MS:I = 60000

.field card:Lcom/techno/technoui/l51/L51Card;

.field final cardHost:Lcom/techno/technoui/l51/L51Card$Host;

.field current:Landroid/service/notification/StatusBarNotification;

.field final d:F

.field final decay:Ljava/lang/Runnable;

.field final h:Landroid/os/Handler;

.field final interrupted:Ljava/util/HashSet;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/HashSet",
      "<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field root:Lcom/techno/technoui/l51/L51Heads$Root;

.field scrim:Landroid/view/View;

.field final shade:Lcom/techno/technoui/l51/L51Shade;

.field final snoozed:Ljava/util/HashMap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/HashMap",
      "<",
      "Ljava/lang/String;",
      "Ljava/lang/Long;",
      ">;"
    }
  .end annotation
.end field

.field final svc:Landroid/accessibilityservice/AccessibilityService;

.field visible:Z

.field final wm:Landroid/view/WindowManager;

.method public constructor <init>(Landroid/accessibilityservice/AccessibilityService;Lcom/techno/technoui/l51/L51Shade;)V
  .registers 5
  .prologue
  .line 69
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 51
    new-instance v0, Landroid/os/Handler;
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v1
    invoke-direct { v0, v1 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    iput-object v0, p0, Lcom/techno/technoui/l51/L51Heads;->h:Landroid/os/Handler;
  .line 52
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/l51/L51Heads;->snoozed:Ljava/util/HashMap;
  .line 53
    new-instance v0, Ljava/util/HashSet;
    invoke-direct { v0 }, Ljava/util/HashSet;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/l51/L51Heads;->interrupted:Ljava/util/HashSet;
  .line 62
    new-instance v0, Lcom/techno/technoui/l51/L51Heads$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/l51/L51Heads$1;-><init>(Lcom/techno/technoui/l51/L51Heads;)V
    iput-object v0, p0, Lcom/techno/technoui/l51/L51Heads;->decay:Ljava/lang/Runnable;
  .line 288
    new-instance v0, Lcom/techno/technoui/l51/L51Heads$4;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/l51/L51Heads$4;-><init>(Lcom/techno/technoui/l51/L51Heads;)V
    iput-object v0, p0, Lcom/techno/technoui/l51/L51Heads;->cardHost:Lcom/techno/technoui/l51/L51Card$Host;
  .line 70
    iput-object p1, p0, Lcom/techno/technoui/l51/L51Heads;->svc:Landroid/accessibilityservice/AccessibilityService;
  .line 71
    iput-object p2, p0, Lcom/techno/technoui/l51/L51Heads;->shade:Lcom/techno/technoui/l51/L51Shade;
  .line 72
    const-string v0, "window"
    invoke-virtual { p1, v0 }, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/WindowManager;
    iput-object v0, p0, Lcom/techno/technoui/l51/L51Heads;->wm:Landroid/view/WindowManager;
  .line 73
    invoke-virtual { p1 }, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    iput v0, p0, Lcom/techno/technoui/l51/L51Heads;->d:F
  .line 74
    return-void
.end method

.method public detach()V
  .registers 3
  .prologue
  .line 284
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Heads;->h:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Heads;->decay:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  .line 285
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Heads;->hide(Z)V
  .line 286
    return-void
.end method

.method dp(F)I
  .registers 3
  .prologue
  .line 77
    iget v0, p0, Lcom/techno/technoui/l51/L51Heads;->d:F
    mul-float/2addr v0, p1
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
    return v0
.end method

.method hide(Z)V
  .registers 12
  .prologue
    const-wide/16 v8, 200
    const/high16 v6, 0x40000000
    const/4 v5, 0
    const/4 v2, 0
  .line 236
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Heads;->h:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Heads;->decay:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  .line 237
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Heads;->root:Lcom/techno/technoui/l51/L51Heads$Root;
    if-nez v0, :L1
  :L0
  .line 262
    return-void
  :L1
  .line 240
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/l51/L51Heads;->visible:Z
  .line 241
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Heads;->root:Lcom/techno/technoui/l51/L51Heads$Root;
  .line 242
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Heads;->scrim:Landroid/view/View;
  .line 243
    iput-object v2, p0, Lcom/techno/technoui/l51/L51Heads;->root:Lcom/techno/technoui/l51/L51Heads$Root;
  .line 244
    iput-object v2, p0, Lcom/techno/technoui/l51/L51Heads;->scrim:Landroid/view/View;
  .line 245
    iput-object v2, p0, Lcom/techno/technoui/l51/L51Heads;->card:Lcom/techno/technoui/l51/L51Card;
  .line 246
    iput-object v2, p0, Lcom/techno/technoui/l51/L51Heads;->current:Landroid/service/notification/StatusBarNotification;
  .line 247
    if-nez p1, :L2
  .line 248
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/l51/L51Heads;->kill(Landroid/view/View;Landroid/view/View;)V
    goto :L0
  :L2
  .line 251
    const/high16 v2, 0xbf000000
    const/high16 v3, 0x437a0000
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/l51/L51Heads;->dp(F)I
    move-result v3
    int-to-float v3, v3
    mul-float/2addr v2, v3
  .line 252
    invoke-virtual { v0 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v3
    invoke-virtual { v3, v2 }, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v3
    invoke-virtual { v3, v5 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v3
    invoke-virtual { v3, v8, v9 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v3
    new-instance v4, Landroid/view/animation/AccelerateInterpolator;
    invoke-direct { v4, v6 }, Landroid/view/animation/AccelerateInterpolator;-><init>(F)V
    invoke-virtual { v3, v4 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    move-result-object v3
    new-instance v4, Lcom/techno/technoui/l51/L51Heads$3;
    invoke-direct { v4, p0, v0, v1 }, Lcom/techno/technoui/l51/L51Heads$3;-><init>(Lcom/techno/technoui/l51/L51Heads;Landroid/view/View;Landroid/view/View;)V
  .line 253
    invoke-virtual { v3, v4 }, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
  .line 258
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->start()V
  .line 259
    if-eqz v1, :L0
  .line 260
    invoke-virtual { v1 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v2 }, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v5 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v8, v9 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    new-instance v1, Landroid/view/animation/AccelerateInterpolator;
    invoke-direct { v1, v6 }, Landroid/view/animation/AccelerateInterpolator;-><init>(F)V
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->start()V
    goto :L0
.end method

.method kill(Landroid/view/View;Landroid/view/View;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L5
  .catch Ljava/lang/Throwable; { :L2 .. :L3 } :L4
  .registers 4
  :L0
  .prologue
  .line 266
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Heads;->wm:Landroid/view/WindowManager;
    invoke-interface { v0, p1 }, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
  :L1
  .line 271
    if-eqz p2, :L3
  :L2
  .line 272
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Heads;->wm:Landroid/view/WindowManager;
    invoke-interface { v0, p2 }, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
  :L3
  .line 277
    return-void
  :L4
  .line 274
    move-exception v0
    goto :L3
  :L5
  .line 267
    move-exception v0
    goto :L1
.end method

.method public onPosted(Landroid/service/notification/StatusBarNotification;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L4 } :L5
  .registers 5
  :L0
  .prologue
  .line 134
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Heads;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v0 }, Lcom/techno/technoui/ics/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "l51_heads_up"
    const/4 v2, 1
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    if-nez v0, :L2
  :L1
  .line 150
    return-void
  :L2
  .line 137
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v0
  .line 139
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Heads;->interrupted:Ljava/util/HashSet;
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L3
    iget v0, v0, Landroid/app/Notification;->flags:I
    and-int/lit8 v0, v0, 8
    if-nez v0, :L1
  :L3
  .line 142
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/l51/L51Heads;->shouldInterrupt(Landroid/service/notification/StatusBarNotification;)Z
    move-result v0
    if-eqz v0, :L1
  .line 145
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Heads;->interrupted:Ljava/util/HashSet;
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
  .line 146
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/l51/L51Heads;->show(Landroid/service/notification/StatusBarNotification;)V
  :L4
    goto :L1
  :L5
  .line 147
    move-exception v0
    goto :L1
.end method

.method public onRemoved(Landroid/service/notification/StatusBarNotification;)V
  .registers 4
  .prologue
  .line 153
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Heads;->interrupted:Ljava/util/HashSet;
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z
  .line 154
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Heads;->current:Landroid/service/notification/StatusBarNotification;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Heads;->current:Landroid/service/notification/StatusBarNotification;
    invoke-virtual { v0 }, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
  .line 155
    const/4 v0, 1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Heads;->hide(Z)V
  :L0
  .line 157
    return-void
.end method

.method removeNow()V
  .registers 2
  .prologue
  .line 280
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Heads;->hide(Z)V
  .line 281
    return-void
.end method

.method resetDecay()V
  .registers 5
  .prologue
  .line 228
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Heads;->h:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Heads;->decay:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  .line 229
    iget-boolean v0, p0, Lcom/techno/technoui/l51/L51Heads;->visible:Z
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Heads;->current:Landroid/service/notification/StatusBarNotification;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Heads;->current:Landroid/service/notification/StatusBarNotification;
    invoke-virtual { v0 }, Landroid/service/notification/StatusBarNotification;->isClearable()Z
    move-result v0
    if-eqz v0, :L0
  .line 230
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Heads;->h:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Heads;->decay:Ljava/lang/Runnable;
    const-wide/16 v2, 10000
    invoke-virtual { v0, v1, v2, v3 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
  :L0
  .line 232
    return-void
.end method

.method shouldInterrupt(Landroid/service/notification/StatusBarNotification;)Z
  .catch Ljava/lang/Throwable; { :L3 .. :L4 } :L18
  .catch Ljava/lang/Throwable; { :L7 .. :L8 } :L30
  .catch Ljava/lang/Throwable; { :L11 .. :L12 } :L31
  .catch Ljava/lang/Throwable; { :L13 .. :L14 } :L32
  .registers 12
  .prologue
    const/4 v2, 0
    const/4 v1, 1
  .line 82
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v5
  .line 83
    iget v0, v5, Landroid/app/Notification;->flags:I
    and-int/lit16 v0, v0, 512
    if-eqz v0, :L1
  :L0
  .line 128
    return v2
  :L1
  .line 86
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Heads;->snoozed:Ljava/util/HashMap;
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v0, v3 }, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Long;
  .line 87
    if-eqz v0, :L2
  .line 88
    invoke-virtual { v0 }, Ljava/lang/Long;->longValue()J
    move-result-wide v6
    invoke-static { }, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v8
    cmp-long v0, v6, v8
    if-gtz v0, :L0
  .line 91
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Heads;->snoozed:Ljava/util/HashMap;
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v0, v3 }, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
  :L2
  .line 94
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v3, 24
    if-lt v0, v3, :L21
  :L3
  .line 96
    sget-object v0, Lcom/techno/technoui/UiNotificationListener;->instance:Lcom/techno/technoui/UiNotificationListener;
    invoke-virtual { v0 }, Lcom/techno/technoui/UiNotificationListener;->getCurrentRanking()Landroid/service/notification/NotificationListenerService$RankingMap;
    move-result-object v0
  .line 97
    new-instance v3, Landroid/service/notification/NotificationListenerService$Ranking;
    invoke-direct { v3 }, Landroid/service/notification/NotificationListenerService$Ranking;-><init>()V
  .line 98
    if-eqz v0, :L33
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v0, v4, v3 }, Landroid/service/notification/NotificationListenerService$RankingMap;->getRanking(Ljava/lang/String;Landroid/service/notification/NotificationListenerService$Ranking;)Z
    move-result v0
    if-eqz v0, :L33
  .line 99
    invoke-virtual { v3 }, Landroid/service/notification/NotificationListenerService$Ranking;->getImportance()I
  :L4
    move-result v0
    const/4 v3, 4
    if-lt v0, v3, :L17
    move v0, v1
  :L5
    move v3, v0
  :L6
  .line 109
    iget-object v0, v5, Landroid/app/Notification;->fullScreenIntent:Landroid/app/PendingIntent;
    if-eqz v0, :L28
    move v4, v1
  :L7
  .line 112
    iget-object v0, v5, Landroid/app/Notification;->extras:Landroid/os/Bundle;
    if-eqz v0, :L9
    iget-object v0, v5, Landroid/app/Notification;->extras:Landroid/os/Bundle;
    const-string v5, "headsup"
    const/4 v6, 1
    invoke-virtual { v0, v5, v6 }, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I
  :L8
    move-result v0
    if-eqz v0, :L29
  :L9
    move v0, v1
  :L10
    move v5, v0
  :L11
  .line 118
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Heads;->svc:Landroid/accessibilityservice/AccessibilityService;
    const-string v6, "power"
    invoke-virtual { v0, v6 }, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/os/PowerManager;
    invoke-virtual { v0 }, Landroid/os/PowerManager;->isInteractive()Z
  :L12
    move-result v0
    move v6, v0
  :L13
  .line 124
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Heads;->svc:Landroid/accessibilityservice/AccessibilityService;
    const-string v7, "keyguard"
    invoke-virtual { v0, v7 }, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/KeyguardManager;
    invoke-virtual { v0 }, Landroid/app/KeyguardManager;->isKeyguardLocked()Z
  :L14
    move-result v0
  :L15
  .line 128
    if-nez v4, :L16
    if-eqz v3, :L0
  :L16
    if-eqz v5, :L0
    if-eqz v6, :L0
    if-nez v0, :L0
    move v2, v1
    goto/16 :L0
  :L17
    move v0, v2
  .line 99
    goto :L5
  :L18
  .line 101
    move-exception v0
  .line 102
    iget v0, v5, Landroid/app/Notification;->priority:I
    if-lt v0, v1, :L20
    move v0, v1
  :L19
    move v3, v0
  .line 103
    goto :L6
  :L20
    move v0, v2
  .line 102
    goto :L19
  :L21
  .line 105
    iget v0, v5, Landroid/app/Notification;->defaults:I
    and-int/lit8 v0, v0, 3
    if-nez v0, :L22
    iget-object v0, v5, Landroid/app/Notification;->sound:Landroid/net/Uri;
    if-nez v0, :L22
    iget-object v0, v5, Landroid/app/Notification;->vibrate:[J
    if-eqz v0, :L26
  :L22
    move v0, v1
  :L23
  .line 107
    iget v3, v5, Landroid/app/Notification;->priority:I
    if-lt v3, v1, :L27
    if-nez v0, :L24
    iget-object v0, v5, Landroid/app/Notification;->tickerText:Ljava/lang/CharSequence;
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L27
  :L24
    move v0, v1
  :L25
    move v3, v0
    goto :L6
  :L26
    move v0, v2
  .line 105
    goto :L23
  :L27
    move v0, v2
  .line 107
    goto :L25
  :L28
    move v4, v2
  .line 109
    goto :L7
  :L29
    move v0, v2
  .line 112
    goto :L10
  :L30
  .line 113
    move-exception v0
    move v5, v1
    goto :L11
  :L31
  .line 119
    move-exception v0
    move v6, v1
    goto :L13
  :L32
  .line 125
    move-exception v0
    move v0, v2
    goto :L15
  :L33
    move v0, v2
    goto :L5
.end method

.method show(Landroid/service/notification/StatusBarNotification;)V
  .catch Ljava/lang/Throwable; { :L1 .. :L2 } :L4
  .registers 13
  .prologue
    const/4 v10, -2
    const/high16 v9, 0x40000000
    const/4 v1, -1
    const/4 v8, 0
    const/4 v7, 0
  .line 161
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Heads;->root:Lcom/techno/technoui/l51/L51Heads$Root;
    if-eqz v0, :L0
  .line 162
    invoke-virtual { p0 }, Lcom/techno/technoui/l51/L51Heads;->removeNow()V
  :L0
  .line 164
    iput-object p1, p0, Lcom/techno/technoui/l51/L51Heads;->current:Landroid/service/notification/StatusBarNotification;
  .line 165
    const/high16 v0, 0x41000000
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Heads;->dp(F)I
    move-result v6
  .line 167
    new-instance v0, Landroid/view/View;
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Heads;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v0, v2 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/l51/L51Heads;->scrim:Landroid/view/View;
  .line 168
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;
    sget-object v2, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;
    const/4 v3, 2
    new-array v3, v3, [I
    fill-array-data v3, :L5
    invoke-direct { v0, v2, v3 }, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V
  .line 169
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Heads;->scrim:Landroid/view/View;
    invoke-virtual { v2, v0 }, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 170
    new-instance v0, Landroid/view/WindowManager$LayoutParams;
    const/high16 v2, 0x437a0000
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/l51/L51Heads;->dp(F)I
    move-result v2
    const/16 v3, 2032
    const v4, 16778008
    const/4 v5, -3
    invoke-direct/range { v0 .. v5 }, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V
  .line 175
    const/16 v2, 48
    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I
  .line 176
    const-string v2, "Heads Up scrim"
    invoke-virtual { v0, v2 }, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V
  .line 178
    new-instance v2, Lcom/techno/technoui/l51/L51Heads$Root;
    iget-object v3, p0, Lcom/techno/technoui/l51/L51Heads;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v2, p0, v3 }, Lcom/techno/technoui/l51/L51Heads$Root;-><init>(Lcom/techno/technoui/l51/L51Heads;Landroid/content/Context;)V
    iput-object v2, p0, Lcom/techno/technoui/l51/L51Heads;->root:Lcom/techno/technoui/l51/L51Heads$Root;
  .line 179
    new-instance v2, Landroid/widget/FrameLayout;
    iget-object v3, p0, Lcom/techno/technoui/l51/L51Heads;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v2, v3 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 180
    invoke-virtual { v2, v6, v7, v6, v7 }, Landroid/widget/FrameLayout;->setPadding(IIII)V
  .line 181
    const/high16 v3, 0x41000000
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/l51/L51Heads;->dp(F)I
    move-result v3
    int-to-float v3, v3
    invoke-virtual { v2, v3 }, Landroid/widget/FrameLayout;->setElevation(F)V
  .line 182
    new-instance v3, Lcom/techno/technoui/l51/L51Heads$2;
    invoke-direct { v3, p0 }, Lcom/techno/technoui/l51/L51Heads$2;-><init>(Lcom/techno/technoui/l51/L51Heads;)V
    invoke-virtual { v2, v3 }, Landroid/widget/FrameLayout;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V
  .line 189
    new-instance v3, Lcom/techno/technoui/l51/L51Card;
    iget-object v4, p0, Lcom/techno/technoui/l51/L51Heads;->svc:Landroid/accessibilityservice/AccessibilityService;
    iget-object v5, p0, Lcom/techno/technoui/l51/L51Heads;->cardHost:Lcom/techno/technoui/l51/L51Card$Host;
    const/4 v6, 1
    invoke-direct { v3, v4, p1, v5, v6 }, Lcom/techno/technoui/l51/L51Card;-><init>(Landroid/content/Context;Landroid/service/notification/StatusBarNotification;Lcom/techno/technoui/l51/L51Card$Host;Z)V
    iput-object v3, p0, Lcom/techno/technoui/l51/L51Heads;->card:Lcom/techno/technoui/l51/L51Card;
  .line 190
    iget-object v3, p0, Lcom/techno/technoui/l51/L51Heads;->card:Lcom/techno/technoui/l51/L51Card;
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v4, v1, v10 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v2, v3, v4 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 191
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v3, v1, v10 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
  .line 192
    const/16 v4, 48
    iput v4, v3, Landroid/widget/FrameLayout$LayoutParams;->gravity:I
  .line 193
    iget-object v4, p0, Lcom/techno/technoui/l51/L51Heads;->root:Lcom/techno/technoui/l51/L51Heads$Root;
    invoke-virtual { v4, v2, v3 }, Lcom/techno/technoui/l51/L51Heads$Root;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 194
    iget-object v3, p0, Lcom/techno/technoui/l51/L51Heads;->root:Lcom/techno/technoui/l51/L51Heads$Root;
    iput-object v2, v3, Lcom/techno/technoui/l51/L51Heads$Root;->holder:Landroid/view/View;
  .line 195
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Heads;->root:Lcom/techno/technoui/l51/L51Heads$Root;
    invoke-virtual { v2, v7 }, Lcom/techno/technoui/l51/L51Heads$Root;->setClipChildren(Z)V
  .line 196
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Heads;->root:Lcom/techno/technoui/l51/L51Heads$Root;
    invoke-virtual { v2, v7 }, Lcom/techno/technoui/l51/L51Heads$Root;->setClipToPadding(Z)V
  .line 197
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Heads;->root:Lcom/techno/technoui/l51/L51Heads$Root;
    const/high16 v3, 0x41800000
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/l51/L51Heads;->dp(F)I
    move-result v3
    invoke-virtual { v2, v7, v7, v7, v3 }, Lcom/techno/technoui/l51/L51Heads$Root;->setPadding(IIII)V
  .line 198
    new-instance v2, Landroid/view/WindowManager$LayoutParams;
    const/16 v5, 2032
    const v6, 25297704
    const/4 v7, -3
    move v3, v1
    move v4, v10
    invoke-direct/range { v2 .. v7 }, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V
  .line 204
    const/16 v1, 48
    iput v1, v2, Landroid/view/WindowManager$LayoutParams;->gravity:I
  .line 205
    const-string v1, "Heads Up"
    invoke-virtual { v2, v1 }, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V
  :L1
  .line 207
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Heads;->wm:Landroid/view/WindowManager;
    iget-object v3, p0, Lcom/techno/technoui/l51/L51Heads;->scrim:Landroid/view/View;
    invoke-interface { v1, v3, v0 }, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 208
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Heads;->wm:Landroid/view/WindowManager;
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Heads;->root:Lcom/techno/technoui/l51/L51Heads$Root;
    invoke-interface { v0, v1, v2 }, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L2
  .line 213
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Heads;->root:Lcom/techno/technoui/l51/L51Heads$Root;
    invoke-static { }, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v2
    const-wide/16 v4, 700
    add-long/2addr v2, v4
    iput-wide v2, v0, Lcom/techno/technoui/l51/L51Heads$Root;->startTouch:J
  .line 214
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/l51/L51Heads;->visible:Z
  .line 216
    const/high16 v0, 0xbf000000
    const/high16 v1, 0x437a0000
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/l51/L51Heads;->dp(F)I
    move-result v1
    int-to-float v1, v1
    mul-float/2addr v0, v1
  .line 217
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Heads;->scrim:Landroid/view/View;
    invoke-virtual { v1, v8 }, Landroid/view/View;->setAlpha(F)V
  .line 218
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Heads;->root:Lcom/techno/technoui/l51/L51Heads$Root;
    invoke-virtual { v1, v8 }, Lcom/techno/technoui/l51/L51Heads$Root;->setAlpha(F)V
  .line 219
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Heads;->root:Lcom/techno/technoui/l51/L51Heads$Root;
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/l51/L51Heads$Root;->setTranslationY(F)V
  .line 220
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Heads;->scrim:Landroid/view/View;
    invoke-virtual { v1, v0 }, Landroid/view/View;->setTranslationY(F)V
  .line 221
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Heads;->root:Lcom/techno/technoui/l51/L51Heads$Root;
    invoke-virtual { v0 }, Lcom/techno/technoui/l51/L51Heads$Root;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v8 }, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const-wide/16 v2, 200
    invoke-virtual { v0, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    new-instance v1, Landroid/view/animation/OvershootInterpolator;
    invoke-direct { v1, v9 }, Landroid/view/animation/OvershootInterpolator;-><init>(F)V
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->start()V
  .line 222
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Heads;->root:Lcom/techno/technoui/l51/L51Heads$Root;
    invoke-virtual { v0 }, Lcom/techno/technoui/l51/L51Heads$Root;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/high16 v1, 0x3f800000
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const-wide/16 v2, 200
    invoke-virtual { v0, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    new-instance v1, Landroid/view/animation/DecelerateInterpolator;
    invoke-direct { v1, v9 }, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->start()V
  .line 223
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Heads;->scrim:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v8 }, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/high16 v1, 0x3f800000
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const-wide/16 v2, 200
    invoke-virtual { v0, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    new-instance v1, Landroid/view/animation/OvershootInterpolator;
    invoke-direct { v1, v9 }, Landroid/view/animation/OvershootInterpolator;-><init>(F)V
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->start()V
  .line 224
    invoke-virtual { p0 }, Lcom/techno/technoui/l51/L51Heads;->resetDecay()V
  :L3
  .line 225
    return-void
  :L4
  .line 209
    move-exception v0
  .line 210
    invoke-virtual { p0 }, Lcom/techno/technoui/l51/L51Heads;->removeNow()V
    goto :L3
  .line 168
  :L5
  .array-data 4
    0x55000000
    0x0
  .end array-data
.end method

.method snooze()V
  .registers 7
  .prologue
  .line 323
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Heads;->current:Landroid/service/notification/StatusBarNotification;
    if-eqz v0, :L0
  .line 324
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Heads;->snoozed:Ljava/util/HashMap;
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Heads;->current:Landroid/service/notification/StatusBarNotification;
    invoke-virtual { v1 }, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;
    move-result-object v1
    invoke-static { }, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v2
    const-wide/32 v4, 60000
    add-long/2addr v2, v4
    invoke-static { v2, v3 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L0
  .line 326
    const/4 v0, 1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Heads;->hide(Z)V
  .line 327
    return-void
.end method
