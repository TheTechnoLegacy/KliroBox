.class public Lcom/techno/technoui/themes/jellybean/notification/JbExpand;
.super Ljava/lang/Object;


# instance fields
.field private armed:Z

.field private expanding:Z

.field private focusY0:F

.field private final layout:Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;

.field private natural:I

.field private oldH:I

.field private row:Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;

.field private slop:F

.field private small:I

.field private span0:F


# direct methods
.method public constructor <init>(Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;Landroid/content/Context;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbExpand;->layout:Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;

    invoke-static {p2}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbExpand;->slop:F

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

.method private rowAt(F)Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;
    .locals 6

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbExpand;->layout:Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;

    invoke-virtual {v0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->getChildCount()I

    move-result v1

    float-to-int v2, p1

    const/4 v3, 0x0

    :cond_0
    if-ge v3, v1, :cond_1

    invoke-virtual {v0, v3}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v5

    const/16 v0, 0x8

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbExpand;->layout:Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;

    invoke-virtual {v4}, Landroid/view/View;->getTop()I

    move-result v5

    if-lt v2, v5, :cond_0

    invoke-virtual {v4}, Landroid/view/View;->getBottom()I

    move-result v5

    if-ge v2, v5, :cond_0

    instance-of v5, v4, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;

    if-eqz v5, :cond_1

    check-cast v4, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;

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
    .locals 1
    const/4 v0, 0x0
    return v0
.end method

.method public onTouch(Landroid/view/MotionEvent;)Z
    .locals 1
    const/4 v0, 0x0
    return v0
.end method
