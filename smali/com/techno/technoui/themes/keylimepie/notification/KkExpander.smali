.class public Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;
.super Ljava/lang/Object;
.source "KkExpander.java"

.field private final static BLINDS:I = 1

.field private final static GLOW_BASE:F = 0.5F

.field private final static GLOW_DURATION:J = 150L

.field private final static PINCH:I = 2

.field private baseY:F

.field private bottomGlow:Landroid/view/View;

.field private final ctx:Landroid/content/Context;

.field private curGlow:F

.field private final density:F

.field private downX:F

.field private downY:F

.field private expanding:Z

.field private focus0:F

.field private glowAnimating:Z

.field private final glows:Ljava/util/WeakHashMap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/WeakHashMap",
      "<",
      "Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;",
      "[",
      "Landroid/view/View;",
      ">;"
    }
  .end annotation
.end field

.field private natural:I

.field private oldH:I

.field private pinchArmed:Z

.field private final popThreshold:F

.field private popped:Z

.field private prevGlow:F

.field private row:Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;

.field private final scroll:Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;

.field private final slop:F

.field private small:I

.field private span0:F

.field private final spanMin:F

.field private style:I

.field private topGlow:Landroid/view/View;

.field private watching:Z

.method public constructor <init>(Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;Landroid/content/Context;)V
  .registers 5
  .prologue
  .line 26
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 168
    new-instance v0, Ljava/util/WeakHashMap;
    invoke-direct { v0 }, Ljava/util/WeakHashMap;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->glows:Ljava/util/WeakHashMap;
  .line 27
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->scroll:Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;
    iput-object p2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->ctx:Landroid/content/Context;
    invoke-virtual { p2 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->density:F
  .line 28
    invoke-static { p2 }, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I
    move-result v0
    int-to-float v0, v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->slop:F
  .line 29
    const/high16 v0, 0x42000000
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->density:F
    mul-float/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->popThreshold:F
    const/high16 v0, 0x41c80000
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->density:F
    mul-float/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->spanMin:F
  .line 30
    return-void
.end method

.method static synthetic access$002(Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;Z)Z
  .registers 2
  .prologue
  .line 15
    iput-boolean p1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->glowAnimating:Z
    return p1
.end method

.method private calculateGlow(FF)F
  .registers 8
  .prologue
    const/high16 v4, 0x3f800000
    const/high16 v3, 0x3f000000
  .line 149
    sub-float v0, p1, p2
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v0
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->small:I
    int-to-float v1, v1
    const/high16 v2, 0x40000000
    mul-float/2addr v1, v2
    div-float/2addr v0, v1
  .line 150
    const/high16 v1, 0x41000000
    mul-float/2addr v0, v1
    const/high16 v1, 0x40a00000
    sub-float/2addr v0, v1
    neg-float v0, v0
    float-to-double v0, v0
    invoke-static { v0, v1 }, Ljava/lang/Math;->exp(D)D
    move-result-wide v0
    double-to-float v0, v0
    add-float/2addr v0, v4
    div-float v0, v4, v0
  .line 151
    mul-float/2addr v0, v3
    add-float/2addr v0, v3
    return v0
.end method

.method private static canExpand(Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;)Z
  .registers 3
  .prologue
  .line 47
    if-eqz p0, :L1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->isExpandable()Z
    move-result v0
    if-eqz v0, :L1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->getBigHeight()I
    move-result v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->getSmallHeight()I
    move-result v1
    if-le v0, v1, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method private clamp(F)I
  .registers 4
  .prologue
  .line 122
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->small:I
    int-to-float v0, v0
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->natural:I
    int-to-float v1, v1
    invoke-static { v1, p1 }, Ljava/lang/Math;->min(FF)F
    move-result v1
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    float-to-int v0, v0
    return v0
.end method

.method private ensureGlow(Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;)V
  .registers 7
  .prologue
    const/4 v4, 1
    const/4 v3, 0
  .line 170
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->glows:Ljava/util/WeakHashMap;
    invoke-virtual { v0, p1 }, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Landroid/view/View;
  .line 171
    if-nez v0, :L0
  .line 172
    const/4 v0, 2
    new-array v0, v0, [Landroid/view/View;
    const-string v1, "jb_top_divider_glow"
    const/16 v2, 10
    invoke-direct { p0, p1, v1, v2 }, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->glow(Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;Ljava/lang/String;I)Landroid/view/View;
    move-result-object v1
    aput-object v1, v0, v3
    const-string v1, "jb_bottom_divider_glow"
    const/16 v2, 12
    invoke-direct { p0, p1, v1, v2 }, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->glow(Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;Ljava/lang/String;I)Landroid/view/View;
    move-result-object v1
    aput-object v1, v0, v4
  .line 173
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->glows:Ljava/util/WeakHashMap;
    invoke-virtual { v1, p1, v0 }, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L0
  .line 175
    aget-object v1, v0, v3
    iput-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->topGlow:Landroid/view/View;
    aget-object v0, v0, v4
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->bottomGlow:Landroid/view/View;
    const/4 v0, 0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->curGlow:F
  .line 176
    return-void
.end method

.method private finish(Z)V
  .registers 7
  .prologue
    const/4 v1, 1
    const/4 v2, 0
  .line 134
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->expanding:Z
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->row:Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;
    if-nez v0, :L2
  :L0
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->reset()V
  :L1
  .line 146
    return-void
  :L2
  .line 135
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->row:Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->getContentHeight()I
    move-result v3
  .line 136
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->oldH:I
    iget v4, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->small:I
    if-gt v0, v4, :L7
    move v0, v1
  :L3
  .line 138
    if-nez p1, :L4
    iget v4, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->style:I
    if-ne v4, v1, :L9
    iget-boolean v4, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->popped:Z
    if-nez v4, :L9
  :L4
    if-eqz v0, :L8
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->small:I
  :L5
  .line 141
    const/4 v3, 0
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->setGlow(F)V
  .line 142
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->natural:I
    if-ne v0, v3, :L13
    move v0, v1
  :L6
  .line 143
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->row:Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;
  .line 144
    iput-boolean v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->expanding:Z
    const/4 v3, 0
    iput-object v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->row:Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;
    iput v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->style:I
  .line 145
    invoke-virtual { v1, v0, v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->endPinch(ZZ)V
    goto :L1
  :L7
    move v0, v2
  .line 136
    goto :L3
  :L8
  .line 138
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->natural:I
    goto :L5
  :L9
  .line 139
    if-eqz v0, :L11
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->small:I
    if-le v3, v0, :L10
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->natural:I
    goto :L5
  :L10
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->small:I
    goto :L5
  :L11
  .line 140
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->natural:I
    if-ge v3, v0, :L12
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->small:I
    goto :L5
  :L12
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->natural:I
    goto :L5
  :L13
    move v0, v2
  .line 142
    goto :L6
.end method

.method private static focusY(Landroid/view/MotionEvent;)F
  .registers 5
  .prologue
  .line 31
    const/4 v1, 0
    invoke-virtual { p0 }, Landroid/view/MotionEvent;->getPointerCount()I
    move-result v2
    const/4 v0, 0
  :L0
    if-ge v0, v2, :L1
    invoke-virtual { p0, v0 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v3
    add-float/2addr v1, v3
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
    int-to-float v0, v2
    div-float v0, v1, v0
    return v0
.end method

.method private glow(Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;Ljava/lang/String;I)Landroid/view/View;
  .registers 9
  .prologue
  .line 159
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->ctx:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v1, "drawable"
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->ctx:Landroid/content/Context;
    invoke-virtual { v2 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, p2, v1, v2 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
  .line 160
    new-instance v1, Landroid/view/View;
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->ctx:Landroid/content/Context;
    invoke-direct { v1, v2 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
  .line 161
    if-eqz v0, :L0
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->ctx:Landroid/content/Context;
    invoke-virtual { v2 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    invoke-virtual { v2, v0 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v1, v0 }, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
  :L0
  .line 162
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;
    const/4 v2, -1
    const/high16 v3, 0x40400000
    iget v4, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->density:F
    mul-float/2addr v3, v4
    invoke-static { v3 }, Ljava/lang/Math;->round(F)I
    move-result v3
    invoke-direct { v0, v2, v3 }, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V
  .line 163
    invoke-virtual { v0, p3 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
  .line 164
    const/4 v2, 0
    invoke-virtual { v1, v2 }, Landroid/view/View;->setAlpha(F)V
    const/4 v2, 4
    invoke-virtual { v1, v2 }, Landroid/view/View;->setVisibility(I)V
  .line 165
    iget-object v2, p1, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->row:Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;
    invoke-virtual { v2, v1, v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 166
    return-object v1
.end method

.method private reset()V
  .registers 3
  .prologue
    const/4 v1, 0
  .line 49
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->row:Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;
    iput-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->expanding:Z
    iput-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->watching:Z
    iput-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->pinchArmed:Z
    iput-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->popped:Z
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->style:I
    return-void
.end method

.method private rowAt(F)Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;
  .registers 9
  .prologue
    const/4 v3, 0
    const/4 v1, 0
  .line 37
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->scroll:Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getChildCount()I
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->scroll:Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    instance-of v0, v0, Landroid/view/ViewGroup;
    if-nez v0, :L1
  :L0
  .line 45
    return-object v3
  :L1
  .line 38
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->scroll:Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
  .line 39
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->scroll:Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollY()I
    move-result v2
    int-to-float v2, v2
    add-float/2addr v2, p1
    invoke-virtual { v0 }, Landroid/view/ViewGroup;->getTop()I
    move-result v4
    int-to-float v4, v4
    sub-float/2addr v2, v4
    float-to-int v4, v2
    move v2, v1
  :L2
  .line 40
    invoke-virtual { v0 }, Landroid/view/ViewGroup;->getChildCount()I
    move-result v1
    if-ge v2, v1, :L0
  .line 41
    invoke-virtual { v0, v2 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v1
  .line 42
    invoke-virtual { v1 }, Landroid/view/View;->getVisibility()I
    move-result v5
    const/16 v6, 8
    if-ne v5, v6, :L4
  :L3
  .line 40
    add-int/lit8 v1, v2, 1
    move v2, v1
    goto :L2
  :L4
  .line 43
    invoke-virtual { v1 }, Landroid/view/View;->getTop()I
    move-result v5
    if-lt v4, v5, :L3
    invoke-virtual { v1 }, Landroid/view/View;->getBottom()I
    move-result v5
    if-ge v4, v5, :L3
    instance-of v0, v1, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;
    if-eqz v0, :L6
    move-object v0, v1
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;
    iget-object v0, v0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;->grow:Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;
  :L5
    move-object v3, v0
    goto :L0
  :L6
    move-object v0, v3
    goto :L5
.end method

.method private setGlow(F)V
  .registers 11
  .prologue
    const/4 v3, 4
    const/4 v8, 2
    const/4 v5, 0
    const/4 v1, 1
    const/4 v2, 0
  .line 179
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->topGlow:Landroid/view/View;
    if-nez v0, :L1
  :L0
  .line 200
    return-void
  :L1
  .line 180
    cmpl-float v0, p1, v5
    if-lez v0, :L7
    move v0, v1
  :L2
  .line 181
    iget-boolean v4, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->glowAnimating:Z
    if-nez v4, :L8
    cmpl-float v4, p1, v5
    if-eqz v4, :L3
    iget v4, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->prevGlow:F
    cmpl-float v4, v4, v5
    if-nez v4, :L8
  :L3
    move v4, v1
  :L4
  .line 182
    if-eqz v4, :L9
  .line 183
    iput-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->glowAnimating:Z
  .line 184
    if-eqz v0, :L5
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->topGlow:Landroid/view/View;
    invoke-virtual { v3, v2 }, Landroid/view/View;->setVisibility(I)V
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->bottomGlow:Landroid/view/View;
    invoke-virtual { v3, v2 }, Landroid/view/View;->setVisibility(I)V
  :L5
  .line 185
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->topGlow:Landroid/view/View;
    iget-object v4, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->bottomGlow:Landroid/view/View;
  .line 186
    const-string v5, "alpha"
    new-array v6, v8, [F
    invoke-virtual { v3 }, Landroid/view/View;->getAlpha()F
    move-result v7
    aput v7, v6, v2
    aput p1, v6, v1
    invoke-static { v3, v5, v6 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object v5
  .line 187
    const-string v6, "alpha"
    new-array v7, v8, [F
    invoke-virtual { v4 }, Landroid/view/View;->getAlpha()F
    move-result v8
    aput v8, v7, v2
    aput p1, v7, v1
    invoke-static { v4, v6, v7 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object v1
  .line 188
    const-wide/16 v6, 150
    invoke-virtual { v5, v6, v7 }, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;
    const-wide/16 v6, 150
    invoke-virtual { v1, v6, v7 }, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;
  .line 189
    new-instance v2, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander$1;
    invoke-direct { v2, p0, v0, v3, v4 }, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander$1;-><init>(Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;ZLandroid/view/View;Landroid/view/View;)V
    invoke-virtual { v5, v2 }, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 193
    invoke-virtual { v5 }, Landroid/animation/ObjectAnimator;->start()V
    invoke-virtual { v1 }, Landroid/animation/ObjectAnimator;->start()V
  :L6
  .line 199
    iput p1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->prevGlow:F
    goto :L0
  :L7
    move v0, v2
  .line 180
    goto :L2
  :L8
    move v4, v2
  .line 181
    goto :L4
  :L9
  .line 194
    iget-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->glowAnimating:Z
    if-nez v1, :L6
  .line 195
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->topGlow:Landroid/view/View;
    invoke-virtual { v1, p1 }, Landroid/view/View;->setAlpha(F)V
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->bottomGlow:Landroid/view/View;
    invoke-virtual { v1, p1 }, Landroid/view/View;->setAlpha(F)V
  .line 196
    iget-object v4, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->topGlow:Landroid/view/View;
    if-eqz v0, :L12
    move v1, v2
  :L10
    invoke-virtual { v4, v1 }, Landroid/view/View;->setVisibility(I)V
  .line 197
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->bottomGlow:Landroid/view/View;
    if-eqz v0, :L13
  :L11
    invoke-virtual { v1, v2 }, Landroid/view/View;->setVisibility(I)V
    goto :L6
  :L12
    move v1, v3
  .line 196
    goto :L10
  :L13
    move v2, v3
  .line 197
    goto :L11
.end method

.method private static span(Landroid/view/MotionEvent;)F
  .registers 3
  .prologue
  .line 34
    invoke-static { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->spanX(Landroid/view/MotionEvent;)F
    move-result v0
    invoke-static { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->spanY(Landroid/view/MotionEvent;)F
    move-result v1
    mul-float/2addr v0, v0
    mul-float/2addr v1, v1
    add-float/2addr v0, v1
    float-to-double v0, v0
    invoke-static { v0, v1 }, Ljava/lang/Math;->sqrt(D)D
    move-result-wide v0
    double-to-float v0, v0
    return v0
.end method

.method private static spanX(Landroid/view/MotionEvent;)F
  .registers 3
  .prologue
  .line 32
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Landroid/view/MotionEvent;->getX(I)F
    move-result v0
    const/4 v1, 1
    invoke-virtual { p0, v1 }, Landroid/view/MotionEvent;->getX(I)F
    move-result v1
    sub-float/2addr v0, v1
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v0
    return v0
.end method

.method private static spanY(Landroid/view/MotionEvent;)F
  .registers 3
  .prologue
  .line 33
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v0
    const/4 v1, 1
    invoke-virtual { p0, v1 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v1
    sub-float/2addr v0, v1
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v0
    return v0
.end method

.method private start(Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;I)Z
  .registers 5
  .prologue
    const/4 v0, 1
  .line 125
    if-eqz p1, :L0
    invoke-static { p1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->canExpand(Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;)Z
    move-result v1
    if-nez v1, :L2
  :L0
    const/4 v0, 0
  :L1
  .line 130
    return v0
  :L2
  .line 126
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->row:Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;
    iput p2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->style:I
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->getSmallHeight()I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->small:I
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->getBigHeight()I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->natural:I
  .line 127
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->beginPinch()V
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->getContentHeight()I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->oldH:I
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->expanding:Z
  .line 128
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->ensureGlow(Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;)V
    const/4 v1, 0
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->prevGlow:F
    const/high16 v1, 0x3f000000
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->setGlow(F)V
  .line 129
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->scroll:Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->requestDisallowInterceptTouchEvent(Z)V
    goto :L1
.end method

.method private vibrate()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 5
  :L0
  .prologue
  .line 155
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->ctx:Landroid/content/Context;
    const-string v1, "vibrator"
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/os/Vibrator;
    if-eqz v0, :L1
    const-wide/16 v2, 10
    invoke-virtual { v0, v2, v3 }, Landroid/os/Vibrator;->vibrate(J)V
  :L1
  .line 156
    return-void
  :L2
  .line 155
    move-exception v0
    goto :L1
.end method

.method public onIntercept(Landroid/view/MotionEvent;)Z
  .registers 9
  .prologue
    const/4 v6, 2
    const/4 v1, 1
    const/4 v2, 0
  .line 52
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v0
  .line 53
    packed-switch v0, :L14
  :L0
  .line 87
    iget-boolean v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->expanding:Z
  :L1
    return v2
  :L2
  .line 55
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->expanding:Z
    if-eqz v0, :L3
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->finish(Z)V
  :L3
  .line 56
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->reset()V
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->downX:F
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->downY:F
  .line 57
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->downY:F
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->rowAt(F)Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;
    goto :L1
  :L4
  .line 61
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->expanding:Z
    if-nez v0, :L1
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getPointerCount()I
    move-result v0
    if-ne v0, v6, :L1
  .line 62
    invoke-static { p1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->focusY(Landroid/view/MotionEvent;)F
    move-result v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->rowAt(F)Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;
    move-result-object v0
  .line 63
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->canExpand(Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;)Z
    move-result v3
    if-eqz v3, :L1
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->row:Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;
    iput-boolean v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->watching:Z
    iput-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->pinchArmed:Z
    invoke-static { p1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->span(Landroid/view/MotionEvent;)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->span0:F
    invoke-static { p1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->focusY(Landroid/view/MotionEvent;)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->focus0:F
    goto :L1
  :L5
  .line 67
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->expanding:Z
    if-eqz v0, :L6
    move v2, v1
    goto :L1
  :L6
  .line 68
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->pinchArmed:Z
    if-eqz v0, :L10
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getPointerCount()I
    move-result v0
    if-lt v0, v6, :L10
  .line 69
    invoke-static { p1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->span(Landroid/view/MotionEvent;)F
    move-result v0
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->span0:F
    sub-float v3, v0, v3
    invoke-static { p1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->focusY(Landroid/view/MotionEvent;)F
    move-result v0
    iget v4, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->focus0:F
    sub-float v4, v0, v4
  .line 71
    invoke-static { p1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->spanX(Landroid/view/MotionEvent;)F
    move-result v0
    iget v5, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->spanMin:F
    cmpl-float v0, v0, v5
    if-lez v0, :L9
    invoke-static { p1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->spanX(Landroid/view/MotionEvent;)F
    move-result v0
    invoke-static { p1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->spanY(Landroid/view/MotionEvent;)F
    move-result v5
    cmpl-float v0, v0, v5
    if-lez v0, :L9
    move v0, v1
  :L7
  .line 72
    invoke-static { v3 }, Ljava/lang/Math;->abs(F)F
    move-result v3
    iget v5, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->slop:F
    cmpl-float v3, v3, v5
    if-gtz v3, :L8
    if-eqz v0, :L1
    invoke-static { v4 }, Ljava/lang/Math;->abs(F)F
    move-result v0
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->slop:F
    cmpl-float v0, v0, v3
    if-lez v0, :L1
  :L8
  .line 73
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->row:Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;
    invoke-direct { p0, v0, v6 }, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->start(Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;I)Z
    move-result v0
    if-eqz v0, :L1
    invoke-static { p1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->span(Landroid/view/MotionEvent;)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->span0:F
    invoke-static { p1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->focusY(Landroid/view/MotionEvent;)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->focus0:F
    move v2, v1
    goto/16 :L1
  :L9
    move v0, v2
  .line 71
    goto :L7
  :L10
  .line 75
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->watching:Z
    if-eqz v0, :L1
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getPointerCount()I
    move-result v0
    if-ne v0, v1, :L1
  .line 76
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v0
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->downY:F
    sub-float/2addr v0, v3
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v3
    iget v4, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->downX:F
    sub-float/2addr v3, v4
  .line 77
    iget v4, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->slop:F
    cmpl-float v4, v0, v4
    if-lez v4, :L1
    invoke-static { v3 }, Ljava/lang/Math;->abs(F)F
    move-result v3
    cmpl-float v0, v0, v3
    if-lez v0, :L1
  .line 78
    iput-boolean v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->watching:Z
  .line 79
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->row:Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->start(Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;I)Z
    move-result v0
    if-eqz v0, :L1
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->baseY:F
    iput-boolean v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->popped:Z
    move v2, v1
    goto/16 :L1
  :L11
  .line 84
    iget-boolean v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->expanding:Z
    if-eqz v3, :L13
    const/4 v3, 3
    if-ne v0, v3, :L12
    move v2, v1
  :L12
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->finish(Z)V
    move v2, v1
    goto/16 :L1
  :L13
  .line 85
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->reset()V
    goto/16 :L1
  .line 53
  :L14
  .packed-switch 0
    :L2
    :L11
    :L5
    :L11
    :L0
    :L4
  .end packed-switch
.end method

.method public onTouch(Landroid/view/MotionEvent;)Z
  .registers 8
  .prologue
    const/4 v3, 3
    const/4 v5, 0
    const/4 v0, 0
    const/4 v4, 2
    const/4 v1, 1
  .line 91
    iget-boolean v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->expanding:Z
    if-nez v2, :L1
    move v1, v0
  :L0
  .line 119
    return v1
  :L1
  .line 92
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v2
  .line 93
    if-ne v2, v4, :L4
  .line 94
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->style:I
    if-ne v0, v1, :L3
  .line 95
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v0
  .line 96
    iget-boolean v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->popped:Z
    if-nez v2, :L2
  .line 97
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->baseY:F
    sub-float v2, v0, v2
  .line 98
    const/high16 v3, 0x40800000
    invoke-static { v2, v5 }, Ljava/lang/Math;->max(FF)F
    move-result v4
    mul-float/2addr v3, v4
    invoke-direct { p0, v3, v5 }, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->calculateGlow(FF)F
    move-result v3
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->setGlow(F)V
  .line 99
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->popThreshold:F
    cmpl-float v2, v2, v3
    if-lez v2, :L0
    iput-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->popped:Z
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->vibrate()V
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->baseY:F
    const/high16 v0, 0x3f000000
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->setGlow(F)V
    goto :L0
  :L2
  .line 101
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->baseY:F
    sub-float/2addr v0, v2
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->oldH:I
    int-to-float v2, v2
    add-float/2addr v0, v2
  .line 102
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->clamp(F)I
    move-result v2
  .line 103
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->row:Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;
    invoke-virtual { v3, v2 }, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->setContentHeight(I)V
  .line 104
    int-to-float v2, v2
    invoke-direct { p0, v0, v2 }, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->calculateGlow(FF)F
    move-result v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->setGlow(F)V
    goto :L0
  :L3
  .line 106
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getPointerCount()I
    move-result v0
    if-lt v0, v4, :L0
  .line 107
    invoke-static { p1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->focusY(Landroid/view/MotionEvent;)F
    move-result v0
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->focus0:F
    sub-float/2addr v0, v2
    invoke-static { p1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->span(Landroid/view/MotionEvent;)F
    move-result v2
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->span0:F
    sub-float/2addr v2, v3
  .line 108
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v3
    invoke-static { v2 }, Ljava/lang/Math;->abs(F)F
    move-result v4
    add-float/2addr v3, v4
    const/high16 v4, 0x3f800000
    add-float/2addr v3, v4
  .line 109
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v4
    mul-float/2addr v0, v4
    div-float/2addr v0, v3
    invoke-static { v2 }, Ljava/lang/Math;->abs(F)F
    move-result v4
    mul-float/2addr v2, v4
    div-float/2addr v2, v3
    add-float/2addr v0, v2
  .line 110
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->oldH:I
    int-to-float v2, v2
    add-float/2addr v0, v2
  .line 111
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->clamp(F)I
    move-result v2
  .line 112
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->row:Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;
    invoke-virtual { v3, v2 }, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->setContentHeight(I)V
  .line 113
    int-to-float v2, v2
    invoke-direct { p0, v0, v2 }, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->calculateGlow(FF)F
    move-result v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->setGlow(F)V
    goto/16 :L0
  :L4
  .line 117
    if-eq v2, v1, :L5
    if-ne v2, v3, :L7
  :L5
    if-ne v2, v3, :L6
    move v0, v1
  :L6
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->finish(Z)V
    goto/16 :L0
  :L7
  .line 118
    const/4 v3, 6
    if-ne v2, v3, :L0
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->style:I
    if-ne v2, v4, :L0
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getPointerCount()I
    move-result v2
    if-gt v2, v4, :L0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->finish(Z)V
    goto/16 :L0
.end method
