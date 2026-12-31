.class public Lcom/techno/technoui/themes/keylimepie/quicksettings/QsBatt;
.super Landroid/graphics/drawable/Drawable;
.source "QsBatt.java"

.field final static BOLT:[F

.field final static EMPTY:I = 4

.field final static FULL:I = 96

.field final static SUB:F = 0.4F

.field final bolt:Landroid/graphics/Paint;

.field final fill:Landroid/graphics/Paint;

.field final frame:Landroid/graphics/Paint;

.field final h:I

.field final level:I

.field final pad:I

.field final plugged:Z

.field final w:I

.field final warn:Landroid/graphics/Paint;

.field final warnStr:Ljava/lang/String;

.method static constructor <clinit>()V
  .registers 1
  .prologue
  .line 12
    const/16 v0, 14
    new-array v0, v0, [F
    fill-array-data v0, :L0
    sput-object v0, Lcom/techno/technoui/themes/keylimepie/quicksettings/QsBatt;->BOLT:[F
    return-void
  :L0
  .array-data 4
    0x42920000
    0x0
    0x43c40000
    0x0
    0x43490000
    0x43818000
    0x43dd0000
    0x43818000
    0x40800000
    0x442fc000
    0x431d0000
    0x43a70000
    0x0
    0x43a70000
  .end array-data
.end method

.method constructor <init>(Landroid/content/Context;IZ)V
  .registers 9
  .prologue
    const/4 v4, 0
    const/4 v3, 1
  .line 20
    invoke-direct { p0 }, Landroid/graphics/drawable/Drawable;-><init>()V
  .line 16
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0, v3 }, Landroid/graphics/Paint;-><init>(I)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/quicksettings/QsBatt;->frame:Landroid/graphics/Paint;
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0, v3 }, Landroid/graphics/Paint;-><init>(I)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/quicksettings/QsBatt;->fill:Landroid/graphics/Paint;
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0, v3 }, Landroid/graphics/Paint;-><init>(I)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/quicksettings/QsBatt;->bolt:Landroid/graphics/Paint;
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0, v3 }, Landroid/graphics/Paint;-><init>(I)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/quicksettings/QsBatt;->warn:Landroid/graphics/Paint;
  .line 21
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
  .line 22
    const/high16 v1, 0x41b00000
    mul-float/2addr v1, v0
    invoke-static { v1 }, Ljava/lang/Math;->round(F)I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/quicksettings/QsBatt;->w:I
  .line 23
    const/high16 v1, 0x42000000
    mul-float/2addr v1, v0
    invoke-static { v1 }, Ljava/lang/Math;->round(F)I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/quicksettings/QsBatt;->h:I
  .line 24
    const/high16 v1, 0x40400000
    mul-float/2addr v0, v1
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/quicksettings/QsBatt;->pad:I
  .line 25
    iput p2, p0, Lcom/techno/technoui/themes/keylimepie/quicksettings/QsBatt;->level:I
  .line 26
    iput-boolean p3, p0, Lcom/techno/technoui/themes/keylimepie/quicksettings/QsBatt;->plugged:Z
  .line 27
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/quicksettings/QsBatt;->frame:Landroid/graphics/Paint;
    const v1, 1728053247
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 28
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/quicksettings/QsBatt;->frame:Landroid/graphics/Paint;
    sget-object v1, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
  .line 29
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/quicksettings/QsBatt;->frame:Landroid/graphics/Paint;
    invoke-virtual { v0, v4 }, Landroid/graphics/Paint;->setStrokeWidth(F)V
  .line 30
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/quicksettings/QsBatt;->frame:Landroid/graphics/Paint;
    new-instance v1, Landroid/graphics/PorterDuffXfermode;
    sget-object v2, Landroid/graphics/PorterDuff$Mode;->DST_ATOP:Landroid/graphics/PorterDuff$Mode;
    invoke-direct { v1, v2 }, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;
  .line 31
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/quicksettings/QsBatt;->fill:Landroid/graphics/Paint;
    sget-object v1, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
  .line 32
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/quicksettings/QsBatt;->fill:Landroid/graphics/Paint;
    invoke-virtual { v0, v4 }, Landroid/graphics/Paint;->setStrokeWidth(F)V
  .line 33
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/quicksettings/QsBatt;->bolt:Landroid/graphics/Paint;
    const/high16 v1, 0xb2000000
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 34
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/quicksettings/QsBatt;->warn:Landroid/graphics/Paint;
    const v1, -52480
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 35
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/quicksettings/QsBatt;->warn:Landroid/graphics/Paint;
    const-string v1, "sans-serif"
    invoke-static { v1, v3 }, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;
  .line 36
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/quicksettings/QsBatt;->warn:Landroid/graphics/Paint;
    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V
  .line 37
    const-string v0, "!"
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/quicksettings/QsBatt;->warnStr:Ljava/lang/String;
  .line 38
    return-void
.end method

.method public static apply(Landroid/content/Context;Landroid/widget/ImageView;IZ)V
  .catch Ljava/lang/Throwable; { :L0 .. :L3 } :L4
  .registers 5
  .prologue
  .line 93
    if-eqz p1, :L1
  :L0
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/quicksettings/QsCfg;->sysIcons(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L2
  :L1
  .line 97
    return-void
  :L2
  .line 94
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/quicksettings/QsBatt;
    invoke-direct { v0, p0, p2, p3 }, Lcom/techno/technoui/themes/keylimepie/quicksettings/QsBatt;-><init>(Landroid/content/Context;IZ)V
    invoke-virtual { p1, v0 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  :L3
    goto :L1
  :L4
  .line 95
    move-exception v0
    goto :L1
.end method

.method public draw(Landroid/graphics/Canvas;)V
  .registers 15
  .prologue
    const/high16 v10, 0x40000000
    const/high16 v11, 0x3e800000
    const/high16 v7, 0x3f800000
    const/4 v8, 0
    const v12, 1053609165
  .line 47
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/quicksettings/QsBatt;->getBounds()Landroid/graphics/Rect;
    move-result-object v9
  .line 48
    iget v0, v9, Landroid/graphics/Rect;->left:I
    int-to-float v1, v0
    iget v0, v9, Landroid/graphics/Rect;->top:I
    int-to-float v2, v0
    iget v0, v9, Landroid/graphics/Rect;->right:I
    int-to-float v3, v0
    iget v0, v9, Landroid/graphics/Rect;->bottom:I
    int-to-float v4, v0
    const/4 v5, 0
    const/16 v6, 31
    move-object v0, p1
    invoke-virtual/range { v0 .. v6 }, Landroid/graphics/Canvas;->saveLayer(FFFFLandroid/graphics/Paint;I)I
    move-result v2
  .line 50
    iget v0, v9, Landroid/graphics/Rect;->left:I
    int-to-float v0, v0
    invoke-virtual { v9 }, Landroid/graphics/Rect;->width()I
    move-result v1
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/quicksettings/QsBatt;->w:I
    sub-int/2addr v1, v3
    int-to-float v1, v1
    div-float/2addr v1, v10
    add-float/2addr v0, v1
    iget v1, v9, Landroid/graphics/Rect;->top:I
    int-to-float v1, v1
    invoke-virtual { v9 }, Landroid/graphics/Rect;->height()I
    move-result v3
    iget v4, p0, Lcom/techno/technoui/themes/keylimepie/quicksettings/QsBatt;->h:I
    sub-int/2addr v3, v4
    int-to-float v3, v3
    div-float/2addr v3, v10
    add-float/2addr v1, v3
  .line 51
    invoke-virtual { p1, v0, v1 }, Landroid/graphics/Canvas;->translate(FF)V
  .line 52
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/quicksettings/QsBatt;->level:I
    int-to-float v0, v0
    const/high16 v1, 0x42c80000
    div-float v1, v0, v1
  .line 53
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/quicksettings/QsBatt;->h:I
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/quicksettings/QsBatt;->pad:I
    mul-int/lit8 v3, v3, 2
    sub-int/2addr v0, v3
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/quicksettings/QsBatt;->w:I
    iget v4, p0, Lcom/techno/technoui/themes/keylimepie/quicksettings/QsBatt;->pad:I
    mul-int/lit8 v4, v4, 2
    sub-int/2addr v3, v4
  .line 54
    int-to-float v4, v0
    const v5, 1039516303
    mul-float/2addr v4, v5
    float-to-int v4, v4
  .line 55
    new-instance v5, Landroid/graphics/RectF;
    int-to-float v6, v3
    int-to-float v0, v0
    invoke-direct { v5, v8, v8, v6, v0 }, Landroid/graphics/RectF;-><init>(FFFF)V
  .line 56
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/quicksettings/QsBatt;->pad:I
    int-to-float v0, v0
    iget v6, p0, Lcom/techno/technoui/themes/keylimepie/quicksettings/QsBatt;->pad:I
    int-to-float v6, v6
    invoke-virtual { v5, v0, v6 }, Landroid/graphics/RectF;->offset(FF)V
  .line 57
    new-instance v6, Landroid/graphics/RectF;
    iget v0, v5, Landroid/graphics/RectF;->left:F
    int-to-float v9, v3
    mul-float/2addr v9, v11
    add-float/2addr v0, v9
    iget v9, v5, Landroid/graphics/RectF;->top:F
    iget v10, v5, Landroid/graphics/RectF;->right:F
    int-to-float v3, v3
    mul-float/2addr v3, v11
    sub-float v3, v10, v3
    iget v10, v5, Landroid/graphics/RectF;->top:F
    int-to-float v11, v4
    add-float/2addr v10, v11
    const/high16 v11, 0x40a00000
    add-float/2addr v10, v11
    invoke-direct { v6, v0, v9, v3, v10 }, Landroid/graphics/RectF;-><init>(FFFF)V
  .line 58
    iget v0, v6, Landroid/graphics/RectF;->top:F
    add-float/2addr v0, v12
    iput v0, v6, Landroid/graphics/RectF;->top:F
    iget v0, v6, Landroid/graphics/RectF;->left:F
    add-float/2addr v0, v12
    iput v0, v6, Landroid/graphics/RectF;->left:F
    iget v0, v6, Landroid/graphics/RectF;->right:F
    sub-float/2addr v0, v12
    iput v0, v6, Landroid/graphics/RectF;->right:F
  .line 59
    iget v0, v5, Landroid/graphics/RectF;->top:F
    int-to-float v3, v4
    add-float/2addr v0, v3
    iput v0, v5, Landroid/graphics/RectF;->top:F
    iget v0, v5, Landroid/graphics/RectF;->left:F
    add-float/2addr v0, v12
    iput v0, v5, Landroid/graphics/RectF;->left:F
    iget v0, v5, Landroid/graphics/RectF;->top:F
    add-float/2addr v0, v12
    iput v0, v5, Landroid/graphics/RectF;->top:F
    iget v0, v5, Landroid/graphics/RectF;->right:F
    sub-float/2addr v0, v12
    iput v0, v5, Landroid/graphics/RectF;->right:F
    iget v0, v5, Landroid/graphics/RectF;->bottom:F
    sub-float/2addr v0, v12
    iput v0, v5, Landroid/graphics/RectF;->bottom:F
  .line 60
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/quicksettings/QsBatt;->frame:Landroid/graphics/Paint;
    invoke-virtual { p1, v5, v0 }, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V
  .line 61
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/quicksettings/QsBatt;->plugged:Z
    if-eqz v0, :L5
    const/4 v0, -1
  :L0
  .line 62
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/quicksettings/QsBatt;->fill:Landroid/graphics/Paint;
    invoke-virtual { v3, v0 }, Landroid/graphics/Paint;->setColor(I)V
  .line 63
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/quicksettings/QsBatt;->level:I
    const/16 v3, 96
    if-lt v0, v3, :L7
    move v1, v7
  :L1
  .line 64
    cmpl-float v0, v1, v7
    if-nez v0, :L8
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/quicksettings/QsBatt;->fill:Landroid/graphics/Paint;
  :L2
    invoke-virtual { p1, v6, v0 }, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V
  .line 65
    new-instance v0, Landroid/graphics/RectF;
    invoke-direct { v0, v5 }, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V
  .line 66
    iget v3, v0, Landroid/graphics/RectF;->top:F
    invoke-virtual { v5 }, Landroid/graphics/RectF;->height()F
    move-result v4
    sub-float v1, v7, v1
    mul-float/2addr v1, v4
    add-float/2addr v1, v3
    iput v1, v0, Landroid/graphics/RectF;->top:F
  .line 67
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->save()I
  .line 68
    invoke-virtual { p1, v0 }, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z
  .line 69
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/quicksettings/QsBatt;->fill:Landroid/graphics/Paint;
    invoke-virtual { p1, v5, v0 }, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V
  .line 70
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->restore()V
  .line 71
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/quicksettings/QsBatt;->plugged:Z
    if-eqz v0, :L12
  .line 72
    iget v0, v5, Landroid/graphics/RectF;->left:F
    invoke-virtual { v5 }, Landroid/graphics/RectF;->width()F
    move-result v1
    const/high16 v3, 0x40900000
    div-float/2addr v1, v3
    add-float/2addr v1, v0
    iget v0, v5, Landroid/graphics/RectF;->top:F
    invoke-virtual { v5 }, Landroid/graphics/RectF;->height()F
    move-result v3
    const/high16 v4, 0x40c00000
    div-float/2addr v3, v4
    add-float/2addr v3, v0
  .line 73
    iget v0, v5, Landroid/graphics/RectF;->right:F
    invoke-virtual { v5 }, Landroid/graphics/RectF;->width()F
    move-result v4
    const/high16 v6, 0x40e00000
    div-float/2addr v4, v6
    sub-float v4, v0, v4
    iget v0, v5, Landroid/graphics/RectF;->bottom:F
    invoke-virtual { v5 }, Landroid/graphics/RectF;->height()F
    move-result v5
    const/high16 v6, 0x41200000
    div-float/2addr v5, v6
    sub-float v5, v0, v5
  .line 74
    new-instance v6, Landroid/graphics/Path;
    invoke-direct { v6 }, Landroid/graphics/Path;-><init>()V
  .line 75
    const/high16 v7, 0x43dd0000
    const v8, 1143980032
  .line 76
    const/4 v0, 0
  :L3
    sget-object v9, Lcom/techno/technoui/themes/keylimepie/quicksettings/QsBatt;->BOLT:[F
    array-length v9, v9
    if-ge v0, v9, :L10
  .line 77
    sget-object v9, Lcom/techno/technoui/themes/keylimepie/quicksettings/QsBatt;->BOLT:[F
    aget v9, v9, v0
    div-float/2addr v9, v7
    sub-float v10, v4, v1
    mul-float/2addr v9, v10
    add-float/2addr v9, v1
    sget-object v10, Lcom/techno/technoui/themes/keylimepie/quicksettings/QsBatt;->BOLT:[F
    add-int/lit8 v11, v0, 1
    aget v10, v10, v11
    div-float/2addr v10, v8
    sub-float v11, v5, v3
    mul-float/2addr v10, v11
    add-float/2addr v10, v3
  .line 78
    if-nez v0, :L9
    invoke-virtual { v6, v9, v10 }, Landroid/graphics/Path;->moveTo(FF)V
  :L4
  .line 76
    add-int/lit8 v0, v0, 2
    goto :L3
  :L5
  .line 61
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/quicksettings/QsBatt;->level:I
    const/16 v3, 15
    if-gt v0, v3, :L6
    const v0, -52480
    goto/16 :L0
  :L6
    const/4 v0, -1
    goto/16 :L0
  :L7
  .line 63
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/quicksettings/QsBatt;->level:I
    const/4 v3, 4
    if-gt v0, v3, :L1
    move v1, v8
    goto/16 :L1
  :L8
  .line 64
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/quicksettings/QsBatt;->frame:Landroid/graphics/Paint;
    goto/16 :L2
  :L9
  .line 78
    invoke-virtual { v6, v9, v10 }, Landroid/graphics/Path;->lineTo(FF)V
    goto :L4
  :L10
  .line 80
    invoke-virtual { v6 }, Landroid/graphics/Path;->close()V
  .line 81
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/quicksettings/QsBatt;->bolt:Landroid/graphics/Paint;
    invoke-virtual { p1, v6, v0 }, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V
  :L11
  .line 87
    invoke-virtual { p1, v2 }, Landroid/graphics/Canvas;->restoreToCount(I)V
  .line 88
    return-void
  :L12
  .line 82
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/quicksettings/QsBatt;->level:I
    const/4 v1, 4
    if-gt v0, v1, :L11
  .line 83
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/quicksettings/QsBatt;->warn:Landroid/graphics/Paint;
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/quicksettings/QsBatt;->h:I
    int-to-float v1, v1
    const/high16 v3, 0x3f400000
    mul-float/2addr v1, v3
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setTextSize(F)V
  .line 84
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/quicksettings/QsBatt;->warn:Landroid/graphics/Paint;
    invoke-virtual { v0 }, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;
    move-result-object v0
    iget v0, v0, Landroid/graphics/Paint$FontMetrics;->ascent:F
    neg-float v0, v0
  .line 85
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/quicksettings/QsBatt;->warnStr:Ljava/lang/String;
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/quicksettings/QsBatt;->w:I
    int-to-float v3, v3
    const/high16 v4, 0x3f000000
    mul-float/2addr v3, v4
    iget v4, p0, Lcom/techno/technoui/themes/keylimepie/quicksettings/QsBatt;->h:I
    int-to-float v4, v4
    add-float/2addr v0, v4
    const v4, 1056293519
    mul-float/2addr v0, v4
    iget-object v4, p0, Lcom/techno/technoui/themes/keylimepie/quicksettings/QsBatt;->warn:Landroid/graphics/Paint;
    invoke-virtual { p1, v1, v3, v0, v4 }, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V
    goto :L11
.end method

.method public getIntrinsicHeight()I
  .registers 2
  .prologue
  .line 41
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/quicksettings/QsBatt;->h:I
    return v0
.end method

.method public getIntrinsicWidth()I
  .registers 2
  .prologue
  .line 40
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/quicksettings/QsBatt;->w:I
    return v0
.end method

.method public getOpacity()I
  .registers 2
  .prologue
  .line 42
    const/4 v0, -3
    return v0
.end method

.method public setAlpha(I)V
  .registers 2
  .prologue
  .line 43
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
  .registers 2
  .prologue
  .line 44
    return-void
.end method
