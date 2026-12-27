.class public Lcom/techno/technoui/themes/common/notification/FastSwipe;
.super Ljava/lang/Object;
.source "FastSwipe.java"

# static fields
.field static downT:J
.field static downY:F

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

# Records where/when a gesture started.
.method public static track(Landroid/view/MotionEvent;)V
    .locals 2
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getAction()I
    move-result v0
    if-nez v0, :cond_0
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getRawY()F
    move-result v0
    sput v0, Lcom/techno/technoui/themes/common/notification/FastSwipe;->downY:F
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getEventTime()J
    move-result-wide v0
    sput-wide v0, Lcom/techno/technoui/themes/common/notification/FastSwipe;->downT:J
    :cond_0
    return-void
.end method

# If the whole gesture was fast but the release velocity collapsed (jitter / tiny reverse at lift-off),
# use the gesture's average velocity so a fast swipe is not treated as a drag back.
.method public static adjust(Landroid/view/MotionEvent;F)F
    .locals 6
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getEventTime()J
    move-result-wide v0
    sget-wide v2, Lcom/techno/technoui/themes/common/notification/FastSwipe;->downT:J
    sub-long/2addr v0, v2
    const-wide/16 v2, 0x0
    cmp-long v4, v0, v2
    if-lez v4, :cond_ret
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getRawY()F
    move-result v4
    sget v5, Lcom/techno/technoui/themes/common/notification/FastSwipe;->downY:F
    sub-float/2addr v4, v5
    const/high16 v5, 0x447a0000
    mul-float/2addr v4, v5
    long-to-float v0, v0
    div-float/2addr v4, v0
    invoke-static {v4}, Ljava/lang/Math;->abs(F)F
    move-result v0
    const/high16 v1, 0x44340000
    cmpg-float v2, v0, v1
    if-ltz v2, :cond_ret
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F
    move-result v1
    const/high16 v2, 0x3f000000
    mul-float/2addr v2, v0
    cmpl-float v3, v1, v2
    if-gez v3, :cond_ret
    return v4
    :cond_ret
    return p1
.end method
