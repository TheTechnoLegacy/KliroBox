.class public Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;
.super Ljava/lang/Object;
.source "IcsFullscreenDetector.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector$Listener;
    }
.end annotation


# static fields
.field private static final CONFIRM_MS:I = 0xfa

.field private static final RESTART_MS:I = 0x3e8


# instance fields
.field private final context:Landroid/content/Context;

.field private final handler:Landroid/os/Handler;

.field private final listener:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector$Listener;

.field private navHidden:Z

.field private senNav:Z

.field private senSeenNav:Z

.field private senSeenStatus:Z

.field private senStatus:Z

.field private sensor:Landroid/view/View;

.field private sensorStartMs:J

.field private shownNav:Z

.field private shownStatus:Z

.field private statusHidden:Z

.field private winNav:Z

.field private winSeenNav:Z

.field private winSeenStatus:Z

.field private winStatus:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector$Listener;)V
    .locals 2

    .prologue
    const/4 v1, 0x1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->listener:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector$Listener;

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->handler:Landroid/os/Handler;

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->winStatus:Z

    iput-boolean v1, p0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->winNav:Z

    iput-boolean v1, p0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->senStatus:Z

    iput-boolean v1, p0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->senNav:Z

    iput-boolean v1, p0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->shownStatus:Z

    iput-boolean v1, p0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->shownNav:Z

    const-string v0, "status"

    invoke-static {p1, v0}, Lcom/techno/technoui/themes/common/systembar/FsSeen;->load(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->winSeenStatus:Z

    const-string v0, "nav"

    invoke-static {p1, v0}, Lcom/techno/technoui/themes/common/systembar/FsSeen;->load(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->winSeenNav:Z

    return-void
.end method

.method private apply(ZZ)V
    .locals 3

    .prologue
    iput-boolean p1, p0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->shownStatus:Z

    iput-boolean p2, p0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->shownNav:Z

    xor-int/lit8 v0, p1, 0x1

    xor-int/lit8 v1, p2, 0x1

    iget-boolean v2, p0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->statusHidden:Z

    if-ne v0, v2, :cond_0

    iget-boolean v2, p0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->navHidden:Z

    if-eq v1, v2, :cond_1

    :cond_0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->statusHidden:Z

    iput-boolean v1, p0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->navHidden:Z

    iget-object v2, p0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->listener:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector$Listener;

    invoke-interface {v2, v0, v1}, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector$Listener;->onSystemBarsChanged(ZZ)V

    :cond_1
    return-void
.end method

.method private dp(F)I
    .locals 2

    .prologue
    iget-object v0, p0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method private scan()V
    .locals 18

    .prologue
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->context:Landroid/content/Context;

    instance-of v2, v1, Landroid/accessibilityservice/AccessibilityService;

    if-nez v2, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    check-cast v1, Landroid/accessibilityservice/AccessibilityService;

    invoke-virtual {v1}, Landroid/accessibilityservice/AccessibilityService;->getWindows()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-direct {v0}, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->screen()Landroid/graphics/Rect;

    move-result-object v2

    const/high16 v3, 0x40400000    # 3.0f

    invoke-direct {v0, v3}, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->dp(F)I

    move-result v3

    const/high16 v4, 0x42b40000    # 90.0f

    invoke-direct {v0, v4}, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->dp(F)I

    move-result v4

    const/high16 v5, 0x41200000    # 10.0f

    invoke-direct {v0, v5}, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->dp(F)I

    move-result v5

    new-instance v6, Landroid/graphics/Rect;

    invoke-direct {v6}, Landroid/graphics/Rect;-><init>()V

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v16, 0x0

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_2
    :goto_1
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_8

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/view/accessibility/AccessibilityWindowInfo;

    invoke-virtual {v10}, Landroid/view/accessibility/AccessibilityWindowInfo;->getType()I

    move-result v11

    const/4 v12, 0x4

    if-eq v11, v12, :overlay

    const/4 v12, 0x3

    if-ne v11, v12, :cond_2

    invoke-virtual {v10, v6}, Landroid/view/accessibility/AccessibilityWindowInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    const v13, 0x3f666666    # 0.9f

    invoke-virtual {v6}, Landroid/graphics/Rect;->width()I

    move-result v14

    int-to-float v14, v14

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v15

    int-to-float v15, v15

    mul-float/2addr v15, v13

    const/4 v11, 0x0

    cmpl-float v14, v14, v15

    if-ltz v14, :cond_3

    const/4 v11, 0x1

    :cond_3
    invoke-virtual {v6}, Landroid/graphics/Rect;->height()I

    move-result v14

    int-to-float v14, v14

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v15

    int-to-float v15, v15

    mul-float/2addr v15, v13

    const/4 v12, 0x0

    cmpl-float v14, v14, v15

    if-ltz v14, :cond_4

    const/4 v12, 0x1

    :cond_4
    if-eqz v11, :cond_5

    iget v14, v6, Landroid/graphics/Rect;->top:I

    if-gt v14, v3, :cond_5

    invoke-virtual {v6}, Landroid/graphics/Rect;->height()I

    move-result v14

    if-lt v14, v5, :cond_5

    if-gt v14, v4, :cond_5

    const/4 v7, 0x1

    :cond_5
    if-eqz v11, :cond_6

    iget v14, v6, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v15

    sub-int/2addr v15, v3

    if-lt v14, v15, :cond_6

    invoke-virtual {v6}, Landroid/graphics/Rect;->height()I

    move-result v14

    if-lt v14, v5, :cond_6

    if-gt v14, v4, :cond_6

    const/4 v8, 0x1

    :cond_6
    if-eqz v12, :cond_2

    iget v14, v6, Landroid/graphics/Rect;->right:I

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v15

    sub-int/2addr v15, v3

    if-ge v14, v15, :cond_7

    iget v14, v6, Landroid/graphics/Rect;->left:I

    if-gt v14, v3, :cond_2

    :cond_7
    invoke-virtual {v6}, Landroid/graphics/Rect;->width()I

    move-result v14

    if-lt v14, v5, :cond_2

    if-gt v14, v4, :cond_2

    const/4 v8, 0x1

    goto :goto_1

    :cond_8
    # a full-screen overlay (our open panel) drops the bars under it from the window list:
    # a bar that is missing then is unknown, so keep the last answer
    if-eqz v16, :not_covered

    if-nez v7, :status_known

    iget-boolean v7, v0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->winStatus:Z

    :status_known
    if-nez v8, :not_covered

    iget-boolean v8, v0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->winNav:Z

    :not_covered
    if-eqz v7, :cond_9

    const/4 v14, 0x1

    iput-boolean v14, v0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->winSeenStatus:Z

    iget-object v13, v0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->context:Landroid/content/Context;

    const-string v15, "status"

    invoke-static {v13, v15}, Lcom/techno/technoui/themes/common/systembar/FsSeen;->save(Landroid/content/Context;Ljava/lang/String;)V

    :cond_9
    if-eqz v8, :cond_a

    const/4 v14, 0x1

    iput-boolean v14, v0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->winSeenNav:Z

    iget-object v13, v0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->context:Landroid/content/Context;

    const-string v15, "nav"

    invoke-static {v13, v15}, Lcom/techno/technoui/themes/common/systembar/FsSeen;->save(Landroid/content/Context;Ljava/lang/String;)V

    :cond_a
    iput-boolean v7, v0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->winStatus:Z

    iput-boolean v8, v0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->winNav:Z

    goto/16 :goto_0

    :overlay
    invoke-virtual {v10, v6}, Landroid/view/accessibility/AccessibilityWindowInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    iget v14, v6, Landroid/graphics/Rect;->top:I

    if-gt v14, v3, :cond_2

    invoke-virtual {v6}, Landroid/graphics/Rect;->width()I

    move-result v14

    mul-int/lit8 v14, v14, 0xa

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v15

    mul-int/lit8 v15, v15, 0x9

    if-lt v14, v15, :cond_2

    invoke-virtual {v6}, Landroid/graphics/Rect;->height()I

    move-result v14

    mul-int/lit8 v14, v14, 0x2

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v15

    if-lt v14, v15, :cond_2

    const/16 v16, 0x1

    goto/16 :goto_1
.end method

.method private screen()Landroid/graphics/Rect;
    .locals 5

    .prologue
    const/4 v3, 0x0

    iget-object v0, p0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->context:Landroid/content/Context;

    const-string v1, "window"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    if-lt v1, v2, :cond_0

    invoke-interface {v0}, Landroid/view/WindowManager;->getCurrentWindowMetrics()Landroid/view/WindowMetrics;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/WindowMetrics;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    new-instance v1, Landroid/graphics/Point;

    invoke-direct {v1}, Landroid/graphics/Point;-><init>()V

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    new-instance v0, Landroid/graphics/Rect;

    iget v2, v1, Landroid/graphics/Point;->x:I

    iget v1, v1, Landroid/graphics/Point;->y:I

    invoke-direct {v0, v3, v3, v2, v1}, Landroid/graphics/Rect;-><init>(IIII)V

    goto :goto_0
.end method

.method private startSensor()V
    .locals 8

    .prologue
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-ge v0, v1, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-direct {p0}, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->stopSensor()V

    :try_start_0
    iget-object v0, p0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->context:Landroid/content/Context;

    const-string v1, "window"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    new-instance v1, Landroid/view/View;

    iget-object v2, p0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->context:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v2, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector$2;

    invoke-direct {v2, p0}, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector$2;-><init>(Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    new-instance v2, Landroid/view/WindowManager$LayoutParams;

    const/4 v3, 0x1

    const/4 v4, -0x1

    const/16 v5, 0x7f0

    const/16 v6, 0x318

    const/4 v7, -0x3

    invoke-direct/range {v2 .. v7}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    const v3, 0x800033

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->gravity:I

    const-string v3, "IcsFullscreenSensor"

    invoke-virtual {v2, v3}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    const/4 v3, 0x3

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iput-object v1, p0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->sensor:Landroid/view/View;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->sensorStartMs:J
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method private stopSensor()V
    .locals 3

    .prologue
    iget-object v0, p0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->sensor:Landroid/view/View;

    if-nez v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    iget-object v1, p0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->context:Landroid/content/Context;

    const-string v2, "window"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/WindowManager;

    invoke-interface {v1, v0}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->sensor:Landroid/view/View;

    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method


# virtual methods
.method public attach()V
    .locals 1

    .prologue
    :try_start_0
    invoke-direct {p0}, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->startSensor()V

    invoke-virtual {p0}, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->evaluate()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public detach()V
    .locals 2

    .prologue
    iget-object v0, p0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->handler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    invoke-direct {p0}, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->stopSensor()V

    return-void
.end method

.method public evaluate()V
    .locals 6

    :try_start_0
    invoke-virtual {p0}, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->evaluateOnce()V

    iget-object v1, p0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->handler:Landroid/os/Handler;

    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    new-instance v2, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector$3;

    invoke-direct {v2, p0}, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector$3;-><init>(Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;)V

    const-wide/16 v3, 0x32

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    new-instance v2, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector$3;

    invoke-direct {v2, p0}, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector$3;-><init>(Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;)V

    const-wide/16 v3, 0x96

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    new-instance v2, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector$3;

    invoke-direct {v2, p0}, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector$3;-><init>(Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;)V

    const-wide/16 v3, 0x12c

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    new-instance v2, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector$3;

    invoke-direct {v2, p0}, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector$3;-><init>(Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;)V

    const-wide/16 v3, 0x258

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public evaluateOnce()V
    .locals 2

    :try_start_0
    invoke-direct {p0}, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->scan()V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->update(Z)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public onSensorInsets(ZZ)V
    .locals 3

    .prologue
    const/4 v0, 0x1

    if-eqz p1, :cond_0

    iput-boolean v0, p0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->senSeenStatus:Z

    :cond_0
    if-eqz p2, :cond_1

    iput-boolean v0, p0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->senSeenNav:Z

    :cond_1
    iput-boolean p1, p0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->senStatus:Z

    iput-boolean p2, p0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->senNav:Z

    iget-object v1, p0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->handler:Landroid/os/Handler;

    new-instance v2, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector$1;

    const/4 v0, 0x0

    invoke-direct {v2, p0, v0}, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector$1;-><init>(Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;Z)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public update(Z)V
    .locals 8

    .prologue
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1e

    if-lt v2, v3, :cond_1

    iget-object v2, p0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->sensor:Landroid/view/View;

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->sensorStartMs:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x3e8

    cmp-long v2, v2, v4

    if-ltz v2, :cond_1

    :cond_0
    invoke-direct {p0}, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->startSensor()V

    :cond_1
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->winSeenStatus:Z

    if-eqz v0, :cond_5

    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->winStatus:Z

    :goto_0
    # a bar hidden by insets can stay in the window list: trust the inset sensor once it has seen the bar
    iget-boolean v1, p0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->senSeenStatus:Z

    if-eqz v1, :sen_done

    iget-boolean v1, p0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->senStatus:Z

    if-nez v1, :sen_done

    const/4 v0, 0x0

    :sen_done
    iget-boolean v1, p0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->winSeenNav:Z

    if-eqz v1, :cond_7

    iget-boolean v1, p0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->winNav:Z

    :goto_1
    const/4 p1, 0x1

    if-nez p1, :cond_4

    if-eqz v0, :cond_2

    if-nez v1, :cond_4

    :cond_2
    iget-boolean v2, p0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->shownStatus:Z

    if-ne v0, v2, :cond_3

    iget-boolean v2, p0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->shownNav:Z

    if-eq v1, v2, :cond_4

    :cond_3
    iget-boolean v2, p0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->shownStatus:Z

    or-int/2addr v0, v2

    iget-boolean v2, p0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->shownNav:Z

    or-int/2addr v1, v2

    invoke-direct {p0, v0, v1}, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->apply(ZZ)V

    iget-object v2, p0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->handler:Landroid/os/Handler;

    new-instance v3, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector$1;

    const/4 v4, 0x1

    invoke-direct {v3, p0, v4}, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector$1;-><init>(Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;Z)V

    const-wide/16 v4, 0xfa

    invoke-virtual {v2, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_4
    invoke-direct {p0, v0, v1}, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->apply(ZZ)V

    return-void

    :cond_5
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->senSeenStatus:Z

    if-eqz v0, :cond_6

    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->senStatus:Z

    goto :goto_0

    :cond_6
    const/4 v0, 0x1

    goto :goto_0

    :cond_7
    iget-boolean v1, p0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->senSeenNav:Z

    if-eqz v1, :cond_8

    iget-boolean v1, p0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->senNav:Z

    goto :goto_1

    :cond_8
    const/4 v1, 0x1

    goto :goto_1
.end method
