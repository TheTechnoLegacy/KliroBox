.class public Lcom/techno/technoui/jb/JbExpand;
.super Ljava/lang/Object;


# instance fields
.field private armed:Z

.field private expanding:Z

.field private focusY0:F

.field private final layout:Lcom/techno/technoui/jb/JbNotificationRowLayout;

.field private natural:I

.field private oldH:I

.field private row:Lcom/techno/technoui/jb/JbNotificationRow;

.field private slop:F

.field private small:I

.field private span0:F


# direct methods
.method public constructor <init>(Lcom/techno/technoui/jb/JbNotificationRowLayout;Landroid/content/Context;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/techno/technoui/jb/JbExpand;->layout:Lcom/techno/technoui/jb/JbNotificationRowLayout;

    invoke-static {p2}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/techno/technoui/jb/JbExpand;->slop:F

    return-void
.end method

.method private static focusY(Landroid/view/MotionEvent;)F
    .locals 3

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v1

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v2

    add-float/2addr v1, v2

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    return v1
.end method

.method private rowAt(F)Lcom/techno/technoui/jb/JbNotificationRow;
    .locals 6

    iget-object v0, p0, Lcom/techno/technoui/jb/JbExpand;->layout:Lcom/techno/technoui/jb/JbNotificationRowLayout;

    invoke-virtual {v0}, Lcom/techno/technoui/jb/JbNotificationRowLayout;->getChildCount()I

    move-result v1

    float-to-int v2, p1

    const/4 v3, 0x0

    :cond_0
    if-ge v3, v1, :cond_1

    invoke-virtual {v0, v3}, Lcom/techno/technoui/jb/JbNotificationRowLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v5

    const/16 v0, 0x8

    iget-object v0, p0, Lcom/techno/technoui/jb/JbExpand;->layout:Lcom/techno/technoui/jb/JbNotificationRowLayout;

    invoke-virtual {v4}, Landroid/view/View;->getTop()I

    move-result v5

    if-lt v2, v5, :cond_0

    invoke-virtual {v4}, Landroid/view/View;->getBottom()I

    move-result v5

    if-ge v2, v5, :cond_0

    instance-of v5, v4, Lcom/techno/technoui/jb/JbNotificationRow;

    if-eqz v5, :cond_1

    check-cast v4, Lcom/techno/technoui/jb/JbNotificationRow;

    return-object v4

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method private static span(Landroid/view/MotionEvent;)F
    .locals 5

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v1

    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v3

    sub-float/2addr v1, v3

    invoke-virtual {p0, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v3

    invoke-virtual {p0, v2}, Landroid/view/MotionEvent;->getY(I)F

    move-result v4

    sub-float/2addr v3, v4

    mul-float/2addr v1, v1

    mul-float/2addr v3, v3

    add-float/2addr v1, v3

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v1

    double-to-float v0, v1

    return v0
.end method


# virtual methods
.method public onIntercept(Landroid/view/MotionEvent;)Z
    .locals 5

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/techno/technoui/jb/JbExpand;->armed:Z

    return v1

    :cond_0
    iget-boolean v1, p0, Lcom/techno/technoui/jb/JbExpand;->expanding:Z

    if-eqz v1, :cond_1

    const/4 v1, 0x1

    return v1

    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v1

    const/4 v2, 0x2

    if-ge v1, v2, :cond_2

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/techno/technoui/jb/JbExpand;->armed:Z

    return v1

    :cond_2
    const/4 v1, 0x5

    if-ne v0, v1, :cond_4

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/techno/technoui/jb/JbExpand;->armed:Z

    invoke-static {p1}, Lcom/techno/technoui/jb/JbExpand;->focusY(Landroid/view/MotionEvent;)F

    move-result v1

    iput v1, p0, Lcom/techno/technoui/jb/JbExpand;->focusY0:F

    invoke-static {p1}, Lcom/techno/technoui/jb/JbExpand;->span(Landroid/view/MotionEvent;)F

    move-result v1

    iput v1, p0, Lcom/techno/technoui/jb/JbExpand;->span0:F

    iget-object v1, p0, Lcom/techno/technoui/jb/JbExpand;->layout:Lcom/techno/technoui/jb/JbNotificationRowLayout;

    invoke-virtual {v1}, Lcom/techno/technoui/jb/JbNotificationRowLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-eqz v1, :cond_3

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_3
    const/4 v1, 0x0

    return v1

    :cond_4
    const/4 v1, 0x2

    if-ne v0, v1, :cond_7

    iget-boolean v1, p0, Lcom/techno/technoui/jb/JbExpand;->armed:Z

    if-eqz v1, :cond_7

    invoke-static {p1}, Lcom/techno/technoui/jb/JbExpand;->span(Landroid/view/MotionEvent;)F

    move-result v1

    iget v2, p0, Lcom/techno/technoui/jb/JbExpand;->span0:F

    sub-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    invoke-static {p1}, Lcom/techno/technoui/jb/JbExpand;->focusY(Landroid/view/MotionEvent;)F

    move-result v2

    iget v3, p0, Lcom/techno/technoui/jb/JbExpand;->focusY0:F

    sub-float v3, v2, v3

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    iget v4, p0, Lcom/techno/technoui/jb/JbExpand;->slop:F

    cmpl-float v1, v1, v4

    if-gtz v1, :cond_5

    cmpl-float v3, v3, v4

    if-lez v3, :cond_7

    :cond_5
    invoke-direct {p0, v2}, Lcom/techno/technoui/jb/JbExpand;->rowAt(F)Lcom/techno/technoui/jb/JbNotificationRow;

    move-result-object v1

    if-eqz v1, :cond_7

    invoke-virtual {v1}, Lcom/techno/technoui/jb/JbNotificationRow;->isExpandable()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-virtual {v1}, Lcom/techno/technoui/jb/JbNotificationRow;->getBigHeight()I

    move-result v2

    invoke-virtual {v1}, Lcom/techno/technoui/jb/JbNotificationRow;->getSmallHeight()I

    move-result v3

    if-le v2, v3, :cond_7

    iput-object v1, p0, Lcom/techno/technoui/jb/JbExpand;->row:Lcom/techno/technoui/jb/JbNotificationRow;

    iput v2, p0, Lcom/techno/technoui/jb/JbExpand;->natural:I

    iput v3, p0, Lcom/techno/technoui/jb/JbExpand;->small:I

    invoke-virtual {v1}, Lcom/techno/technoui/jb/JbNotificationRow;->beginPinch()V

    invoke-virtual {v1}, Lcom/techno/technoui/jb/JbNotificationRow;->getContentHeight()I

    move-result v2

    iput v2, p0, Lcom/techno/technoui/jb/JbExpand;->oldH:I

    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/techno/technoui/jb/JbExpand;->expanding:Z

    iget-object v2, p0, Lcom/techno/technoui/jb/JbExpand;->layout:Lcom/techno/technoui/jb/JbNotificationRowLayout;

    invoke-virtual {v2}, Lcom/techno/technoui/jb/JbNotificationRowLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    if-eqz v2, :cond_6

    const/4 v3, 0x1

    invoke-interface {v2, v3}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_6
    const/4 v1, 0x1

    return v1

    :cond_7
    const/4 v1, 0x0

    return v1
.end method

.method public onTouch(Landroid/view/MotionEvent;)Z
    .locals 9

    iget-boolean v0, p0, Lcom/techno/technoui/jb/JbExpand;->expanding:Z

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v1

    const/4 v2, 0x2

    if-lt v1, v2, :cond_3

    invoke-static {p1}, Lcom/techno/technoui/jb/JbExpand;->span(Landroid/view/MotionEvent;)F

    move-result v1

    iget v2, p0, Lcom/techno/technoui/jb/JbExpand;->span0:F

    sub-float/2addr v1, v2

    invoke-static {p1}, Lcom/techno/technoui/jb/JbExpand;->focusY(Landroid/view/MotionEvent;)F

    move-result v2

    iget v3, p0, Lcom/techno/technoui/jb/JbExpand;->focusY0:F

    sub-float/2addr v2, v3

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v3

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v4

    add-float/2addr v3, v4

    const/high16 v4, 0x3f800000    # 1.0f

    add-float/2addr v3, v4

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v4

    mul-float/2addr v4, v2

    div-float/2addr v4, v3

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v5

    mul-float/2addr v5, v1

    div-float/2addr v5, v3

    add-float/2addr v4, v5

    iget v5, p0, Lcom/techno/technoui/jb/JbExpand;->oldH:I

    int-to-float v5, v5

    add-float/2addr v4, v5

    float-to-int v4, v4

    iget v5, p0, Lcom/techno/technoui/jb/JbExpand;->small:I

    if-ge v4, v5, :cond_1

    move v4, v5

    :cond_1
    iget v5, p0, Lcom/techno/technoui/jb/JbExpand;->natural:I

    if-le v4, v5, :cond_2

    move v4, v5

    :cond_2
    iget-object v5, p0, Lcom/techno/technoui/jb/JbExpand;->row:Lcom/techno/technoui/jb/JbNotificationRow;

    invoke-virtual {v5, v4}, Lcom/techno/technoui/jb/JbNotificationRow;->setContentHeight(I)V

    :cond_3
    const/4 v0, 0x1

    return v0

    :cond_4
    const/4 v1, 0x1

    if-eq v0, v1, :cond_5

    const/4 v1, 0x3

    if-eq v0, v1, :cond_5

    const/4 v1, 0x6

    if-ne v0, v1, :cond_3

    :cond_5
    iget-object v1, p0, Lcom/techno/technoui/jb/JbExpand;->row:Lcom/techno/technoui/jb/JbNotificationRow;

    invoke-virtual {v1}, Lcom/techno/technoui/jb/JbNotificationRow;->getContentHeight()I

    move-result v2

    iget v3, p0, Lcom/techno/technoui/jb/JbExpand;->small:I

    iget v4, p0, Lcom/techno/technoui/jb/JbExpand;->natural:I

    iget v5, p0, Lcom/techno/technoui/jb/JbExpand;->oldH:I

    const/4 v6, 0x0

    if-gt v5, v3, :cond_6

    if-le v2, v3, :cond_8

    const/4 v6, 0x1

    goto :goto_0

    :cond_6
    if-ge v2, v4, :cond_7

    goto :goto_0

    :cond_7
    const/4 v6, 0x1

    :cond_8
    :goto_0
    const/4 v7, 0x0

    if-lt v2, v4, :cond_9

    const/4 v7, 0x1

    :cond_9
    invoke-virtual {v1, v6, v7}, Lcom/techno/technoui/jb/JbNotificationRow;->endPinch(ZZ)V

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/techno/technoui/jb/JbExpand;->expanding:Z

    iput-boolean v1, p0, Lcom/techno/technoui/jb/JbExpand;->armed:Z

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/techno/technoui/jb/JbExpand;->row:Lcom/techno/technoui/jb/JbNotificationRow;

    const/4 v0, 0x1

    return v0
.end method
