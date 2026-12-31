.class public final Lcom/techno/technoui/themes/lollipop/L51Heads;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$Callback;
.source "L51Heads.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/lollipop/L51Heads$Root;
  }
.end annotation

.field final static ANIM_MS:I = 200

.field final static DECAY_MS:I = 10000

.field final static SENSITIVITY_MS:I = 700

.field final static SNOOZE_MS:I = 60000

.field final changed:Ljava/lang/Runnable;

.field current:Landroid/service/notification/StatusBarNotification;

.field final d:F

.field final decay:Ljava/lang/Runnable;

.field final h:Landroid/os/Handler;

.field holder:Landroid/widget/FrameLayout;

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

.field root:Lcom/techno/technoui/themes/lollipop/L51Heads$Root;

.field row:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;

.field scrim:Landroid/view/View;

.field final shade:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;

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

.field final wm:Landroid/view/WindowManager;

.method constructor <init>(Landroid/accessibilityservice/AccessibilityService;Lcom/techno/technoui/themes/lollipop/panel/P51Shade;Ljava/lang/Runnable;)V
  .registers 6
  .prologue
  .line 79
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 62
    new-instance v0, Landroid/os/Handler;
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v1
    invoke-direct { v0, v1 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->h:Landroid/os/Handler;
  .line 63
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->snoozed:Ljava/util/HashMap;
  .line 64
    new-instance v0, Ljava/util/HashSet;
    invoke-direct { v0 }, Ljava/util/HashSet;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->interrupted:Ljava/util/HashSet;
  .line 72
    new-instance v0, Lcom/techno/technoui/themes/lollipop/L51Heads$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/L51Heads$1;-><init>(Lcom/techno/technoui/themes/lollipop/L51Heads;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->decay:Ljava/lang/Runnable;
  .line 80
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->svc:Landroid/accessibilityservice/AccessibilityService;
  .line 81
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->shade:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
  .line 82
    iput-object p3, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->changed:Ljava/lang/Runnable;
  .line 83
    const-string v0, "window"
    invoke-virtual { p1, v0 }, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/WindowManager;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->wm:Landroid/view/WindowManager;
  .line 84
    invoke-virtual { p1 }, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->d:F
  .line 85
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/lollipop/L51Heads;Landroid/service/notification/StatusBarNotification;)V
  .registers 2
  .prologue
  .line 51
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/L51Heads;->cancel(Landroid/service/notification/StatusBarNotification;)V
    return-void
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/lollipop/L51Heads;Landroid/view/View;)V
  .registers 2
  .prologue
  .line 51
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/L51Heads;->remove(Landroid/view/View;)V
    return-void
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/lollipop/L51Heads;)V
  .registers 1
  .prologue
  .line 51
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/L51Heads;->snooze()V
    return-void
.end method

.method static synthetic access$300(Lcom/techno/technoui/themes/lollipop/L51Heads;)V
  .registers 1
  .prologue
  .line 51
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/L51Heads;->openShade()V
    return-void
.end method

.method static synthetic access$400(Lcom/techno/technoui/themes/lollipop/L51Heads;)V
  .registers 1
  .prologue
  .line 51
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/L51Heads;->resetDecay()V
    return-void
.end method

.method private bind(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;Landroid/service/notification/StatusBarNotification;Z)Z
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L11
  .catch Ljava/lang/Throwable; { :L8 .. :L10 } :L11
  .registers 14
  .prologue
    const/4 v3, 1
    const/4 v4, 0
    const/4 v2, 0
  .line 250
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->expanded:I
    invoke-virtual { p1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;
  .line 251
    new-instance v1, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->getContext()Landroid/content/Context;
    move-result-object v5
    new-instance v6, Lcom/techno/technoui/themes/lollipop/L51Heads$4;
    invoke-direct { v6, p0 }, Lcom/techno/technoui/themes/lollipop/L51Heads$4;-><init>(Lcom/techno/technoui/themes/lollipop/L51Heads;)V
    invoke-direct { v1, v5, v6 }, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;-><init>(Landroid/content/Context;Ljava/lang/Runnable;)V
  :L0
  .line 259
    invoke-virtual { v1, p2, v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->contracted(Landroid/service/notification/StatusBarNotification;Landroid/view/ViewGroup;)Landroid/view/View;
    move-result-object v5
  .line 260
    invoke-virtual { p2 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v6
  .line 261
    iget-object v7, v6, Landroid/app/Notification;->headsUpContentView:Landroid/widget/RemoteViews;
    if-eqz v7, :L8
  .line 262
    iget-object v1, v6, Landroid/app/Notification;->headsUpContentView:Landroid/widget/RemoteViews;
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->getContext()Landroid/content/Context;
    move-result-object v6
    invoke-virtual { v1, v6, v0 }, Landroid/widget/RemoteViews;->apply(Landroid/content/Context;Landroid/view/ViewGroup;)Landroid/view/View;
  :L1
    move-result-object v1
  :L2
  .line 282
    if-nez p3, :L3
  .line 283
    invoke-virtual { v0, v4 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->reset(Z)V
  :L3
  .line 285
    invoke-virtual { v0, v5 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->setContractedChild(Landroid/view/View;)V
  .line 286
    if-eqz v1, :L4
  .line 287
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->setExpandedChild(Landroid/view/View;)V
  :L4
  .line 289
    const/high16 v0, 0x42800000
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/L51Heads;->dp(F)I
    move-result v0
  .line 290
    const/high16 v5, 0x43000000
    invoke-virtual { p0, v5 }, Lcom/techno/technoui/themes/lollipop/L51Heads;->dp(F)I
    move-result v5
  .line 291
    invoke-virtual { p1, v0, v5 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->setHeightRange(II)V
  .line 292
    if-eqz v1, :L12
    move v0, v3
  :L5
    invoke-virtual { p1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->setExpandable(Z)V
  .line 293
    invoke-virtual { p1, p2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->setStatusBarNotification(Landroid/service/notification/StatusBarNotification;)V
  .line 294
    invoke-virtual { p2 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v0
    iget-object v0, v0, Landroid/app/Notification;->contentIntent:Landroid/app/PendingIntent;
  .line 295
    if-nez v0, :L13
  :L6
    invoke-virtual { p1, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 309
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->veto:I
    invoke-virtual { p1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->findViewById(I)Landroid/view/View;
    move-result-object v0
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  .line 310
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->notifyContentUpdated()V
  .line 311
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->requestLayout()V
  .line 314
    new-instance v0, Lcom/techno/technoui/themes/lollipop/L51Heads$6;
    invoke-direct { v0, p0, p1 }, Lcom/techno/technoui/themes/lollipop/L51Heads$6;-><init>(Lcom/techno/technoui/themes/lollipop/L51Heads;Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;)V
    invoke-virtual { p1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->post(Ljava/lang/Runnable;)Z
  :L7
  .line 320
    return v3
  :L8
  .line 263
    iget-object v7, v6, Landroid/app/Notification;->actions:[Landroid/app/Notification$Action;
    if-eqz v7, :L14
    iget-object v6, v6, Landroid/app/Notification;->actions:[Landroid/app/Notification$Action;
    array-length v6, v6
    if-lez v6, :L14
  .line 265
    invoke-virtual { p2 }, Landroid/service/notification/StatusBarNotification;->clone()Landroid/service/notification/StatusBarNotification;
    move-result-object v6
  .line 266
    invoke-virtual { v6 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v7
  .line 267
    const/4 v8, 0
    iput-object v8, v7, Landroid/app/Notification;->contentView:Landroid/widget/RemoteViews;
  .line 268
    const/4 v8, 0
    iput-object v8, v7, Landroid/app/Notification;->bigContentView:Landroid/widget/RemoteViews;
  .line 269
    iget-object v8, v7, Landroid/app/Notification;->extras:Landroid/os/Bundle;
    if-eqz v8, :L9
  .line 270
    iget-object v8, v7, Landroid/app/Notification;->extras:Landroid/os/Bundle;
    const-string v9, "android.picture"
    invoke-virtual { v8, v9 }, Landroid/os/Bundle;->remove(Ljava/lang/String;)V
  .line 271
    iget-object v8, v7, Landroid/app/Notification;->extras:Landroid/os/Bundle;
    const-string v9, "android.textLines"
    invoke-virtual { v8, v9 }, Landroid/os/Bundle;->remove(Ljava/lang/String;)V
  .line 272
    iget-object v8, v7, Landroid/app/Notification;->extras:Landroid/os/Bundle;
    const-string v9, "android.bigText"
    invoke-virtual { v8, v9 }, Landroid/os/Bundle;->remove(Ljava/lang/String;)V
  .line 273
    iget-object v8, v7, Landroid/app/Notification;->extras:Landroid/os/Bundle;
    const-string v9, "android.title.big"
    invoke-virtual { v8, v9 }, Landroid/os/Bundle;->remove(Ljava/lang/String;)V
  .line 274
    iget-object v7, v7, Landroid/app/Notification;->extras:Landroid/os/Bundle;
    const-string v8, "android.summaryText"
    invoke-virtual { v7, v8 }, Landroid/os/Bundle;->remove(Ljava/lang/String;)V
  :L9
  .line 276
    invoke-virtual { v1, v6, v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->expanded(Landroid/service/notification/StatusBarNotification;Landroid/view/ViewGroup;)Landroid/view/View;
  :L10
    move-result-object v1
    goto/16 :L2
  :L11
  .line 278
    move-exception v0
  .line 279
    const-string v1, "p51"
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "heads up row "
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { p2 }, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-static { v1, v2, v0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    move v3, v4
  .line 280
    goto :L7
  :L12
    move v0, v4
  .line 292
    goto/16 :L5
  :L13
  .line 295
    new-instance v2, Lcom/techno/technoui/themes/lollipop/L51Heads$5;
    invoke-direct { v2, p0, v0, p2 }, Lcom/techno/technoui/themes/lollipop/L51Heads$5;-><init>(Lcom/techno/technoui/themes/lollipop/L51Heads;Landroid/app/PendingIntent;Landroid/service/notification/StatusBarNotification;)V
    goto/16 :L6
  :L14
    move-object v1, v2
    goto/16 :L2
.end method

.method private cancel(Landroid/service/notification/StatusBarNotification;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .prologue
  .line 325
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/UiNotificationListener;->cancel(Ljava/lang/String;)V
  :L1
  .line 329
    return-void
  :L2
  .line 326
    move-exception v0
    goto :L1
.end method

.method private enter()V
  .registers 11
  .prologue
    const-wide/16 v8, 200
    const/4 v0, 0
    const/high16 v6, 0x3f800000
    const/4 v5, 0
  .line 341
    const/high16 v1, 0x42fa0000
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/lollipop/L51Heads;->dp(F)I
    move-result v1
    neg-int v1, v1
    int-to-float v1, v1
  .line 342
    const/4 v2, 2
    new-array v2, v2, [Landroid/view/View;
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->root:Lcom/techno/technoui/themes/lollipop/L51Heads$Root;
    aput-object v3, v2, v0
    const/4 v3, 1
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->scrim:Landroid/view/View;
    aput-object v4, v2, v3
    array-length v3, v2
  :L0
    if-ge v0, v3, :L1
    aget-object v4, v2, v0
  .line 343
    invoke-virtual { v4, v1 }, Landroid/view/View;->setTranslationY(F)V
  .line 344
    invoke-virtual { v4, v5 }, Landroid/view/View;->setAlpha(F)V
  .line 342
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
  .line 346
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->root:Lcom/techno/technoui/themes/lollipop/L51Heads$Root;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/L51Heads$Root;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v5 }, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v8, v9 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    new-instance v1, Landroid/view/animation/OvershootInterpolator;
    invoke-direct { v1 }, Landroid/view/animation/OvershootInterpolator;-><init>()V
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->start()V
  .line 347
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->scrim:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v5 }, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v8, v9 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    new-instance v1, Landroid/view/animation/OvershootInterpolator;
    invoke-direct { v1 }, Landroid/view/animation/OvershootInterpolator;-><init>()V
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->start()V
  .line 348
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->root:Lcom/techno/technoui/themes/lollipop/L51Heads$Root;
    new-instance v1, Landroid/view/animation/DecelerateInterpolator;
    invoke-direct { v1 }, Landroid/view/animation/DecelerateInterpolator;-><init>()V
    invoke-direct { p0, v0, v6, v1 }, Lcom/techno/technoui/themes/lollipop/L51Heads;->fade(Landroid/view/View;FLandroid/animation/TimeInterpolator;)V
  .line 349
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->scrim:Landroid/view/View;
    new-instance v1, Landroid/view/animation/DecelerateInterpolator;
    invoke-direct { v1 }, Landroid/view/animation/DecelerateInterpolator;-><init>()V
    invoke-direct { p0, v0, v6, v1 }, Lcom/techno/technoui/themes/lollipop/L51Heads;->fade(Landroid/view/View;FLandroid/animation/TimeInterpolator;)V
  .line 350
    return-void
.end method

.method private fade(Landroid/view/View;FLandroid/animation/TimeInterpolator;)V
  .registers 8
  .prologue
  .line 353
    sget-object v0, Landroid/view/View;->ALPHA:Landroid/util/Property;
    const/4 v1, 2
    new-array v1, v1, [F
    const/4 v2, 0
    invoke-virtual { p1 }, Landroid/view/View;->getAlpha()F
    move-result v3
    aput v3, v1, v2
    const/4 v2, 1
    aput p2, v1, v2
    invoke-static { p1, v0, v1 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;
    move-result-object v0
  .line 354
    const-wide/16 v2, 200
    invoke-virtual { v0, v2, v3 }, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;
  .line 355
    invoke-virtual { v0, p3 }, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 356
    invoke-virtual { v0 }, Landroid/animation/ObjectAnimator;->start()V
  .line 357
    return-void
.end method

.method private openShade()V
  .registers 4
  .prologue
  .line 420
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "use_notification_panel"
    const/4 v2, 1
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    if-eqz v0, :L1
  .line 421
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->shade:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->expand()V
  :L0
  .line 425
    return-void
  :L1
  .line 423
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->svc:Landroid/accessibilityservice/AccessibilityService;
    const/4 v1, 4
    invoke-virtual { v0, v1 }, Landroid/accessibilityservice/AccessibilityService;->performGlobalAction(I)Z
    goto :L0
.end method

.method private remove(Landroid/view/View;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 3
  .prologue
  .line 388
    if-eqz p1, :L1
  :L0
  .line 390
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->wm:Landroid/view/WindowManager;
    invoke-interface { v0, p1 }, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V
  :L1
  .line 395
    return-void
  :L2
  .line 391
    move-exception v0
    goto :L1
.end method

.method private removeWindows()V
  .registers 4
  .prologue
    const/4 v2, 0
  .line 398
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->h:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->decay:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  .line 399
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->root:Lcom/techno/technoui/themes/lollipop/L51Heads$Root;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/L51Heads;->remove(Landroid/view/View;)V
  .line 400
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->scrim:Landroid/view/View;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/L51Heads;->remove(Landroid/view/View;)V
  .line 401
    iput-object v2, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->root:Lcom/techno/technoui/themes/lollipop/L51Heads$Root;
  .line 402
    iput-object v2, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->scrim:Landroid/view/View;
  .line 403
    iput-object v2, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->holder:Landroid/widget/FrameLayout;
  .line 404
    iput-object v2, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->row:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;
  .line 405
    return-void
.end method

.method private resetDecay()V
  .registers 5
  .prologue
  .line 333
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->h:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->decay:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  .line 334
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->current:Landroid/service/notification/StatusBarNotification;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->current:Landroid/service/notification/StatusBarNotification;
    invoke-virtual { v0 }, Landroid/service/notification/StatusBarNotification;->isClearable()Z
    move-result v0
    if-eqz v0, :L0
  .line 335
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->h:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->decay:Ljava/lang/Runnable;
    const-wide/16 v2, 10000
    invoke-virtual { v0, v1, v2, v3 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
  :L0
  .line 337
    return-void
.end method

.method private show(Landroid/service/notification/StatusBarNotification;)V
  .registers 10
  .prologue
    const/4 v6, 0
    const/4 v5, 1
    const/4 v7, -2
    const/4 v1, -1
    const/4 v4, 0
  .line 182
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/L51Heads;->removeWindows()V
  .line 183
    new-instance v0, Landroid/view/ContextThemeWrapper;
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->svc:Landroid/accessibilityservice/AccessibilityService;
    const v3, 16974372
    invoke-direct { v0, v2, v3 }, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V
  .line 184
    new-instance v2, Lcom/techno/technoui/themes/lollipop/L51Heads$Root;
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v2, p0, v3 }, Lcom/techno/technoui/themes/lollipop/L51Heads$Root;-><init>(Lcom/techno/technoui/themes/lollipop/L51Heads;Landroid/content/Context;)V
    iput-object v2, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->root:Lcom/techno/technoui/themes/lollipop/L51Heads$Root;
  .line 185
    new-instance v2, Landroid/widget/FrameLayout;
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v2, v3 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
    iput-object v2, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->holder:Landroid/widget/FrameLayout;
  .line 186
    invoke-static { v0 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v0
    sget v2, Lcom/techno/technoui/themes/lollipop/panel/R$layout;->status_bar_notification_row:I
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->holder:Landroid/widget/FrameLayout;
  .line 187
    invoke-virtual { v0, v2, v3, v4 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->row:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;
  .line 188
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->row:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;
    new-instance v2, Lcom/techno/technoui/themes/lollipop/L51Heads$2;
    invoke-direct { v2, p0 }, Lcom/techno/technoui/themes/lollipop/L51Heads$2;-><init>(Lcom/techno/technoui/themes/lollipop/L51Heads;)V
  .line 192
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;
    move-result-object v3
  .line 188
    invoke-virtual { v0, v2, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->setExpansionLogger(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow$ExpansionLogger;Ljava/lang/String;)V
  .line 193
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->row:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;
    invoke-direct { p0, v0, p1, v5 }, Lcom/techno/technoui/themes/lollipop/L51Heads;->bind(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;Landroid/service/notification/StatusBarNotification;Z)Z
    move-result v0
    if-nez v0, :L1
  .line 194
    iput-object v6, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->root:Lcom/techno/technoui/themes/lollipop/L51Heads$Root;
  .line 195
    iput-object v6, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->holder:Landroid/widget/FrameLayout;
  .line 196
    iput-object v6, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->row:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;
  :L0
  .line 246
    return-void
  :L1
  .line 199
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->row:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;
    invoke-virtual { v0, v5 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->setSystemExpanded(Z)V
  .line 200
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->row:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;
    invoke-virtual { v0, v5 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->setHeadsUp(Z)V
  .line 202
    const/high16 v0, 0x41000000
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/L51Heads;->dp(F)I
    move-result v0
  .line 203
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->holder:Landroid/widget/FrameLayout;
    invoke-virtual { v2, v0, v4, v0, v4 }, Landroid/widget/FrameLayout;->setPadding(IIII)V
  .line 204
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->holder:Landroid/widget/FrameLayout;
    const/high16 v2, 0x41000000
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/lollipop/L51Heads;->dp(F)I
    move-result v2
    int-to-float v2, v2
    invoke-virtual { v0, v2 }, Landroid/widget/FrameLayout;->setElevation(F)V
  .line 205
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->holder:Landroid/widget/FrameLayout;
    invoke-virtual { v0, v4 }, Landroid/widget/FrameLayout;->setClipChildren(Z)V
  .line 206
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->holder:Landroid/widget/FrameLayout;
    invoke-virtual { v0, v4 }, Landroid/widget/FrameLayout;->setClipToPadding(Z)V
  .line 207
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->holder:Landroid/widget/FrameLayout;
    new-instance v2, Lcom/techno/technoui/themes/lollipop/L51Heads$3;
    invoke-direct { v2, p0 }, Lcom/techno/technoui/themes/lollipop/L51Heads$3;-><init>(Lcom/techno/technoui/themes/lollipop/L51Heads;)V
    invoke-virtual { v0, v2 }, Landroid/widget/FrameLayout;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V
  .line 214
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->holder:Landroid/widget/FrameLayout;
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->row:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v3, v1, v7 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v2, v3 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 215
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->root:Lcom/techno/technoui/themes/lollipop/L51Heads$Root;
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->holder:Landroid/widget/FrameLayout;
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v3, v1, v7 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v2, v3 }, Lcom/techno/technoui/themes/lollipop/L51Heads$Root;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 216
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->root:Lcom/techno/technoui/themes/lollipop/L51Heads$Root;
    invoke-virtual { v0, v4 }, Lcom/techno/technoui/themes/lollipop/L51Heads$Root;->setClipChildren(Z)V
  .line 217
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->root:Lcom/techno/technoui/themes/lollipop/L51Heads$Root;
    invoke-virtual { v0, v4 }, Lcom/techno/technoui/themes/lollipop/L51Heads$Root;->setClipToPadding(Z)V
  .line 218
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->root:Lcom/techno/technoui/themes/lollipop/L51Heads$Root;
    const/high16 v2, 0x41800000
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/lollipop/L51Heads;->dp(F)I
    move-result v2
    invoke-virtual { v0, v4, v4, v4, v2 }, Lcom/techno/technoui/themes/lollipop/L51Heads$Root;->setPadding(IIII)V
  .line 222
    new-instance v0, Landroid/view/View;
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v0, v2 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->scrim:Landroid/view/View;
  .line 223
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->scrim:Landroid/view/View;
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;
    sget-object v3, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;
    const/4 v4, 2
    new-array v4, v4, [I
    fill-array-data v4, :L4
    invoke-direct { v2, v3, v4 }, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V
    invoke-virtual { v0, v2 }, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 225
    new-instance v0, Landroid/view/WindowManager$LayoutParams;
    const/high16 v2, 0x437a0000
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/lollipop/L51Heads;->dp(F)I
    move-result v2
    const/16 v3, 2032
    const v4, 16778008
    const/4 v5, -3
    invoke-direct/range { v0 .. v5 }, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V
  .line 227
    const/16 v2, 48
    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I
  .line 228
    const-string v2, "Heads Up scrim"
    invoke-virtual { v0, v2 }, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V
  .line 230
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v2 }, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object v2
    iget v2, v2, Landroid/content/res/Configuration;->smallestScreenWidthDp:I
    const/16 v3, 600
    if-lt v2, v3, :L3
    const/high16 v1, 0x43d00000
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/lollipop/L51Heads;->dp(F)I
    move-result v2
  :L2
  .line 231
    new-instance v1, Landroid/view/WindowManager$LayoutParams;
    const/16 v4, 2032
    const v5, 25297704
    const/4 v6, -3
    move v3, v7
    invoke-direct/range { v1 .. v6 }, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V
  .line 235
    const/16 v2, 49
    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I
  .line 236
    const-string v2, "Heads Up"
    invoke-virtual { v1, v2 }, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V
  .line 237
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->wm:Landroid/view/WindowManager;
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->scrim:Landroid/view/View;
    invoke-interface { v2, v3, v0 }, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 238
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->wm:Landroid/view/WindowManager;
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->root:Lcom/techno/technoui/themes/lollipop/L51Heads$Root;
    invoke-interface { v0, v2, v1 }, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 240
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->current:Landroid/service/notification/StatusBarNotification;
  .line 241
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->interrupted:Ljava/util/HashSet;
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
  .line 242
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->root:Lcom/techno/technoui/themes/lollipop/L51Heads$Root;
    invoke-static { }, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v2
    const-wide/16 v4, 700
    add-long/2addr v2, v4
    iput-wide v2, v0, Lcom/techno/technoui/themes/lollipop/L51Heads$Root;->startTouch:J
  .line 243
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/L51Heads;->enter()V
  .line 244
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/L51Heads;->resetDecay()V
  .line 245
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->changed:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
    goto/16 :L0
  :L3
    move v2, v1
  .line 230
    goto :L2
  .line 223
  :L4
  .array-data 4
    0x55000000
    0x0
  .end array-data
.end method

.method private snooze()V
  .registers 7
  .prologue
  .line 413
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->current:Landroid/service/notification/StatusBarNotification;
    if-eqz v0, :L0
  .line 414
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->snoozed:Ljava/util/HashMap;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->current:Landroid/service/notification/StatusBarNotification;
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
  .line 416
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/L51Heads;->close()V
  .line 417
    return-void
.end method

.method public canChildBeDismissed(Landroid/view/View;)Z
  .registers 3
  .prologue
  .line 440
    const/4 v0, 1
    return v0
.end method

.method close()V
  .registers 9
  .prologue
    const-wide/16 v6, 200
    const/4 v5, 0
    const/4 v2, 0
  .line 361
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->h:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->decay:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  .line 362
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->root:Lcom/techno/technoui/themes/lollipop/L51Heads$Root;
    if-nez v0, :L1
  :L0
  .line 385
    return-void
  :L1
  .line 365
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->root:Lcom/techno/technoui/themes/lollipop/L51Heads$Root;
  .line 366
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->scrim:Landroid/view/View;
  .line 367
    iput-object v2, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->root:Lcom/techno/technoui/themes/lollipop/L51Heads$Root;
  .line 368
    iput-object v2, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->scrim:Landroid/view/View;
  .line 369
    iput-object v2, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->holder:Landroid/widget/FrameLayout;
  .line 370
    iput-object v2, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->row:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;
  .line 371
    iput-object v2, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->current:Landroid/service/notification/StatusBarNotification;
  .line 372
    const/high16 v2, 0x42fa0000
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/lollipop/L51Heads;->dp(F)I
    move-result v2
    neg-int v2, v2
    int-to-float v2, v2
  .line 373
    invoke-virtual { v0 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v3
    invoke-virtual { v3, v2 }, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v3
    invoke-virtual { v3, v6, v7 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v3
    new-instance v4, Landroid/view/animation/OvershootInterpolator;
    invoke-direct { v4 }, Landroid/view/animation/OvershootInterpolator;-><init>()V
    invoke-virtual { v3, v4 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    move-result-object v3
    new-instance v4, Lcom/techno/technoui/themes/lollipop/L51Heads$7;
    invoke-direct { v4, p0, v0, v1 }, Lcom/techno/technoui/themes/lollipop/L51Heads$7;-><init>(Lcom/techno/technoui/themes/lollipop/L51Heads;Landroid/view/View;Landroid/view/View;)V
  .line 374
    invoke-virtual { v3, v4 }, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;
    move-result-object v3
  .line 380
    invoke-virtual { v3 }, Landroid/view/ViewPropertyAnimator;->start()V
  .line 381
    invoke-virtual { v1 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v3
    invoke-virtual { v3, v2 }, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v2
    invoke-virtual { v2, v6, v7 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v2
    new-instance v3, Landroid/view/animation/OvershootInterpolator;
    invoke-direct { v3 }, Landroid/view/animation/OvershootInterpolator;-><init>()V
    invoke-virtual { v2, v3 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/view/ViewPropertyAnimator;->start()V
  .line 382
    new-instance v2, Landroid/view/animation/AccelerateInterpolator;
    invoke-direct { v2 }, Landroid/view/animation/AccelerateInterpolator;-><init>()V
    invoke-direct { p0, v0, v5, v2 }, Lcom/techno/technoui/themes/lollipop/L51Heads;->fade(Landroid/view/View;FLandroid/animation/TimeInterpolator;)V
  .line 383
    new-instance v0, Landroid/view/animation/AccelerateInterpolator;
    invoke-direct { v0 }, Landroid/view/animation/AccelerateInterpolator;-><init>()V
    invoke-direct { p0, v1, v5, v0 }, Lcom/techno/technoui/themes/lollipop/L51Heads;->fade(Landroid/view/View;FLandroid/animation/TimeInterpolator;)V
  .line 384
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->changed:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
    goto :L0
.end method

.method detach()V
  .registers 2
  .prologue
  .line 408
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/L51Heads;->removeWindows()V
  .line 409
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->current:Landroid/service/notification/StatusBarNotification;
  .line 410
    return-void
.end method

.method dp(F)I
  .registers 3
  .prologue
  .line 88
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->d:F
    mul-float/2addr v0, p1
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
    return v0
.end method

.method enabled()Z
  .registers 4
  .prologue
    const/4 v0, 1
  .line 92
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v1 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    const-string v2, "l51_heads_up"
    invoke-interface { v1, v2, v0 }, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v1
    if-eqz v1, :L1
    const-string v1, "off"
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->svc:Landroid/accessibilityservice/AccessibilityService;
  .line 93
    invoke-static { v2 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->notificationsMode(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L1
  :L0
  .line 92
    return v0
  :L1
  .line 93
    const/4 v0, 0
    goto :L0
.end method

.method public getChildAtPosition(Landroid/view/MotionEvent;)Landroid/view/View;
  .registers 3
  .prologue
  .line 430
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->holder:Landroid/widget/FrameLayout;
    return-object v0
.end method

.method public getChildContentView(Landroid/view/View;)Landroid/view/View;
  .registers 2
  .prologue
  .line 435
    return-object p1
.end method

.method public getFalsingThresholdFactor()F
  .registers 2
  .prologue
  .line 450
    const/high16 v0, 0x3f800000
    return v0
.end method

.method public isAntiFalsingNeeded()Z
  .registers 2
  .prologue
  .line 445
    const/4 v0, 0
    return v0
.end method

.method public onBeginDrag(Landroid/view/View;)V
  .registers 4
  .prologue
  .line 455
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->h:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->decay:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  .line 456
    return-void
.end method

.method public onChildDismissed(Landroid/view/View;)V
  .registers 5
  .prologue
  .line 461
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->holder:Landroid/widget/FrameLayout;
    if-ne p1, v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->current:Landroid/service/notification/StatusBarNotification;
    if-nez v0, :L1
  :L0
  .line 472
    return-void
  :L1
  .line 464
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->current:Landroid/service/notification/StatusBarNotification;
  .line 465
    invoke-virtual { v0 }, Landroid/service/notification/StatusBarNotification;->isClearable()Z
    move-result v1
  .line 466
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/L51Heads;->removeWindows()V
  .line 467
    const/4 v2, 0
    iput-object v2, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->current:Landroid/service/notification/StatusBarNotification;
  .line 468
    if-eqz v1, :L2
  .line 469
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/L51Heads;->cancel(Landroid/service/notification/StatusBarNotification;)V
  :L2
  .line 471
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->changed:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
    goto :L0
.end method

.method public onChildSnappedBack(Landroid/view/View;)V
  .registers 2
  .prologue
  .line 481
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/L51Heads;->resetDecay()V
  .line 482
    return-void
.end method

.method public onDragCancelled(Landroid/view/View;)V
  .registers 3
  .prologue
  .line 476
    const/high16 v0, 0x3f800000
    invoke-virtual { p1, v0 }, Landroid/view/View;->setAlpha(F)V
  .line 477
    return-void
.end method

.method onPosted(Landroid/service/notification/StatusBarNotification;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L10 } :L11
  .catch Ljava/lang/Throwable; { :L13 .. :L14 } :L11
  .registers 7
  .prologue
    const/4 v0, 1
    const/4 v1, 0
  :L0
  .line 148
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->current:Landroid/service/notification/StatusBarNotification;
    if-eqz v2, :L6
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->current:Landroid/service/notification/StatusBarNotification;
    invoke-virtual { v2 }, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v2, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L6
    move v3, v0
  :L1
  .line 150
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->interrupted:Ljava/util/HashSet;
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v2, v4 }, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L2
  .line 151
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v2
    iget v2, v2, Landroid/app/Notification;->flags:I
    and-int/lit8 v2, v2, 8
    if-nez v2, :L7
  :L2
    move v2, v0
  :L3
  .line 152
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/L51Heads;->enabled()Z
    move-result v4
    if-eqz v4, :L8
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/lollipop/L51Heads;->shouldInterrupt(Landroid/service/notification/StatusBarNotification;)Z
    move-result v4
    if-eqz v4, :L8
  :L4
  .line 153
    if-eqz v3, :L12
  .line 154
    if-nez v0, :L9
  .line 155
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/L51Heads;->close()V
  :L5
  .line 171
    return-void
  :L6
    move v3, v1
  .line 148
    goto :L1
  :L7
    move v2, v1
  .line 151
    goto :L3
  :L8
    move v0, v1
  .line 152
    goto :L4
  :L9
  .line 158
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->current:Landroid/service/notification/StatusBarNotification;
  .line 159
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->row:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;
    const/4 v1, 0
    invoke-direct { p0, v0, p1, v1 }, Lcom/techno/technoui/themes/lollipop/L51Heads;->bind(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;Landroid/service/notification/StatusBarNotification;Z)Z
    move-result v0
    if-eqz v0, :L5
    if-eqz v2, :L5
  .line 160
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/L51Heads;->resetDecay()V
  :L10
    goto :L5
  :L11
  .line 165
    move-exception v0
  .line 166
    const-string v1, "p51"
    const-string v2, "heads up"
    invoke-static { v1, v2, v0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  .line 167
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/L51Heads;->removeWindows()V
  .line 168
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->current:Landroid/service/notification/StatusBarNotification;
  .line 169
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->changed:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
    goto :L5
  :L12
  .line 162
    if-eqz v0, :L5
    if-eqz v2, :L5
  :L13
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->shade:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->isOpen()Z
    move-result v0
    if-nez v0, :L5
  .line 163
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/L51Heads;->show(Landroid/service/notification/StatusBarNotification;)V
  :L14
    goto :L5
.end method

.method onRemoved(Landroid/service/notification/StatusBarNotification;)V
  .registers 4
  .prologue
  .line 174
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->interrupted:Ljava/util/HashSet;
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z
  .line 175
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->current:Landroid/service/notification/StatusBarNotification;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->current:Landroid/service/notification/StatusBarNotification;
    invoke-virtual { v0 }, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
  .line 176
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/L51Heads;->close()V
  :L0
  .line 178
    return-void
.end method

.method shouldInterrupt(Landroid/service/notification/StatusBarNotification;)Z
  .catch Ljava/lang/Throwable; { :L8 .. :L9 } :L19
  .registers 12
  .prologue
    const/4 v1, 1
    const/4 v2, 0
  .line 112
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v5
  .line 113
    iget v0, v5, Landroid/app/Notification;->flags:I
    and-int/lit16 v0, v0, 512
    if-eqz v0, :L1
  :L0
  .line 142
    return v2
  :L1
  .line 116
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->snoozed:Ljava/util/HashMap;
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v0, v3 }, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Long;
  .line 117
    if-eqz v0, :L2
  .line 118
    invoke-virtual { v0 }, Ljava/lang/Long;->longValue()J
    move-result-wide v6
    invoke-static { }, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v8
    cmp-long v0, v6, v8
    if-gtz v0, :L0
  .line 121
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->snoozed:Ljava/util/HashMap;
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v0, v3 }, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
  :L2
  .line 123
    iget v0, v5, Landroid/app/Notification;->priority:I
    if-lt v0, v1, :L15
    move v0, v1
  :L3
  .line 124
    iget v3, v5, Landroid/app/Notification;->defaults:I
    and-int/lit8 v3, v3, 3
    if-nez v3, :L4
    iget-object v3, v5, Landroid/app/Notification;->sound:Landroid/net/Uri;
    if-nez v3, :L4
    iget-object v3, v5, Landroid/app/Notification;->vibrate:[J
    if-eqz v3, :L16
  :L4
    move v3, v1
  :L5
  .line 126
    if-eqz v0, :L17
    if-nez v3, :L6
    iget-object v0, v5, Landroid/app/Notification;->tickerText:Ljava/lang/CharSequence;
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L17
  :L6
    move v0, v1
  :L7
  .line 127
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v4, 24
    if-lt v3, v4, :L21
  :L8
  .line 130
    sget-object v3, Lcom/techno/technoui/UiNotificationListener;->instance:Lcom/techno/technoui/UiNotificationListener;
    invoke-virtual { v3 }, Lcom/techno/technoui/UiNotificationListener;->getCurrentRanking()Landroid/service/notification/NotificationListenerService$RankingMap;
    move-result-object v3
  .line 131
    new-instance v4, Landroid/service/notification/NotificationListenerService$Ranking;
    invoke-direct { v4 }, Landroid/service/notification/NotificationListenerService$Ranking;-><init>()V
  .line 132
    if-eqz v3, :L10
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;
    move-result-object v6
    invoke-virtual { v3, v6, v4 }, Landroid/service/notification/NotificationListenerService$RankingMap;->getRanking(Ljava/lang/String;Landroid/service/notification/NotificationListenerService$Ranking;)Z
    move-result v3
    if-eqz v3, :L10
  .line 133
    invoke-virtual { v4 }, Landroid/service/notification/NotificationListenerService$Ranking;->getImportance()I
  :L9
    move-result v0
    const/4 v3, 4
    if-lt v0, v3, :L18
    move v0, v1
  :L10
    move v3, v0
  :L11
  .line 139
    iget-object v0, v5, Landroid/app/Notification;->extras:Landroid/os/Bundle;
    if-eqz v0, :L12
    iget-object v0, v5, Landroid/app/Notification;->extras:Landroid/os/Bundle;
    const-string v4, "headsup"
    invoke-virtual { v0, v4, v1 }, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I
    move-result v0
    if-eqz v0, :L20
  :L12
    move v4, v1
  :L13
  .line 140
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->svc:Landroid/accessibilityservice/AccessibilityService;
    const-string v6, "power"
    invoke-virtual { v0, v6 }, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/os/PowerManager;
    invoke-virtual { v0 }, Landroid/os/PowerManager;->isInteractive()Z
    move-result v6
  .line 141
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->svc:Landroid/accessibilityservice/AccessibilityService;
    const-string v7, "keyguard"
    invoke-virtual { v0, v7 }, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/KeyguardManager;
  .line 142
    iget-object v5, v5, Landroid/app/Notification;->fullScreenIntent:Landroid/app/PendingIntent;
    if-nez v5, :L14
    if-eqz v3, :L0
  :L14
    if-eqz v4, :L0
    if-eqz v6, :L0
    invoke-virtual { v0 }, Landroid/app/KeyguardManager;->isKeyguardLocked()Z
    move-result v0
    if-nez v0, :L0
    move v2, v1
    goto/16 :L0
  :L15
    move v0, v2
  .line 123
    goto :L3
  :L16
    move v3, v2
  .line 124
    goto :L5
  :L17
    move v0, v2
  .line 126
    goto :L7
  :L18
    move v0, v2
  .line 133
    goto :L10
  :L19
  .line 135
    move-exception v3
    move v3, v0
    goto :L11
  :L20
    move v4, v2
  .line 139
    goto :L13
  :L21
    move v3, v0
    goto :L11
.end method

.method public updateSwipeProgress(Landroid/view/View;ZF)Z
  .registers 5
  .prologue
  .line 486
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->scrim:Landroid/view/View;
    if-eqz v0, :L0
  .line 487
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->scrim:Landroid/view/View;
    invoke-virtual { v0, p3 }, Landroid/view/View;->setAlpha(F)V
  :L0
  .line 489
    const/4 v0, 0
    return v0
.end method

.method withoutCurrent([Landroid/service/notification/StatusBarNotification;)[Landroid/service/notification/StatusBarNotification;
  .registers 8
  .prologue
  .line 98
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->current:Landroid/service/notification/StatusBarNotification;
    if-eqz v0, :L0
    if-nez p1, :L2
  :L0
    move-object v0, p1
  :L1
  .line 107
    return-object v0
  :L2
  .line 101
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
  .line 102
    array-length v2, p1
    const/4 v0, 0
  :L3
    if-ge v0, v2, :L5
    aget-object v3, p1, v0
  .line 103
    if-eqz v3, :L4
    invoke-virtual { v3 }, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;
    move-result-object v4
    iget-object v5, p0, Lcom/techno/technoui/themes/lollipop/L51Heads;->current:Landroid/service/notification/StatusBarNotification;
    invoke-virtual { v5 }, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v4, v5 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-nez v4, :L4
  .line 104
    invoke-virtual { v1, v3 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  :L4
  .line 102
    add-int/lit8 v0, v0, 1
    goto :L3
  :L5
  .line 107
    invoke-virtual { v1 }, Ljava/util/ArrayList;->size()I
    move-result v0
    new-array v0, v0, [Landroid/service/notification/StatusBarNotification;
    invoke-virtual { v1, v0 }, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Landroid/service/notification/StatusBarNotification;
    goto :L1
.end method
