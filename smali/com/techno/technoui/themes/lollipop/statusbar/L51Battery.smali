.class public Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;
.super Landroid/view/View;
.source "L51Battery.java"

.field private final static BOLT_LEVEL_THRESHOLD:F = 0.3F

.field private final static ENABLE_PERCENT:Z = true

.field private final static FULL:I = 96

.field private final static SHOW_100_PERCENT:Z

.field private final static SINGLE_DIGIT_PERCENT:Z

.field level:I

.field private final mBatteryPaint:Landroid/graphics/Paint;

.field private final mBoltFrame:Landroid/graphics/RectF;

.field private final mBoltPaint:Landroid/graphics/Paint;

.field private final mBoltPath:Landroid/graphics/Path;

.field private final mBoltPoints:[F

.field private final mButtonFrame:Landroid/graphics/RectF;

.field private final mButtonHeightFraction:F

.field private final mChargeColor:I

.field private final mClipPath:Landroid/graphics/Path;

.field private final mColors:[I

.field private final mCriticalLevel:I

.field private final mFrame:Landroid/graphics/RectF;

.field private final mFramePaint:Landroid/graphics/Paint;

.field private mHeight:I

.field private final mShapePath:Landroid/graphics/Path;

.field mShowPercent:Z

.field private mTextHeight:F

.field private final mTextPaint:Landroid/graphics/Paint;

.field private final mTextPath:Landroid/graphics/Path;

.field private final mTracker:Landroid/content/BroadcastReceiver;

.field private final mWarningString:Ljava/lang/String;

.field private mWarningTextHeight:F

.field private final mWarningTextPaint:Landroid/graphics/Paint;

.field private mWidth:I

.field plugged:Z

.method public constructor <init>(Landroid/content/Context;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L2 } :L5
  .registers 10
  .prologue
    const/4 v6, 0
    const/4 v5, -1
    const/4 v1, 0
    const/4 v2, 1
  .line 81
    invoke-direct { p0, p1 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
  .line 26
    const/4 v0, 4
    new-array v0, v0, [I
    fill-array-data v0, :L9
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mColors:[I
  .line 28
    const v0, 1037503037
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mButtonHeightFraction:F
  .line 32
    const-string v0, "!"
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mWarningString:Ljava/lang/String;
  .line 33
    const/4 v0, 5
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mCriticalLevel:I
  .line 34
    iput v5, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mChargeColor:I
  .line 36
    new-instance v0, Landroid/graphics/Path;
    invoke-direct { v0 }, Landroid/graphics/Path;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mBoltPath:Landroid/graphics/Path;
  .line 37
    new-instance v0, Landroid/graphics/RectF;
    invoke-direct { v0 }, Landroid/graphics/RectF;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mFrame:Landroid/graphics/RectF;
  .line 38
    new-instance v0, Landroid/graphics/RectF;
    invoke-direct { v0 }, Landroid/graphics/RectF;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mButtonFrame:Landroid/graphics/RectF;
  .line 39
    new-instance v0, Landroid/graphics/RectF;
    invoke-direct { v0 }, Landroid/graphics/RectF;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mBoltFrame:Landroid/graphics/RectF;
  .line 40
    new-instance v0, Landroid/graphics/Path;
    invoke-direct { v0 }, Landroid/graphics/Path;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mShapePath:Landroid/graphics/Path;
  .line 41
    new-instance v0, Landroid/graphics/Path;
    invoke-direct { v0 }, Landroid/graphics/Path;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mClipPath:Landroid/graphics/Path;
  .line 42
    new-instance v0, Landroid/graphics/Path;
    invoke-direct { v0 }, Landroid/graphics/Path;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mTextPath:Landroid/graphics/Path;
  .line 44
    iput v5, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->level:I
  .line 47
    new-instance v0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery$1;-><init>(Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mTracker:Landroid/content/BroadcastReceiver;
  :L0
  .line 83
    invoke-virtual { p1 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    const-string v3, "status_bar_show_battery_percent"
    const/4 v4, 0
    invoke-static { v0, v3, v4 }, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
    move-result v0
    if-eqz v0, :L4
    move v0, v2
  :L1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mShowPercent:Z
  :L2
  .line 88
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0, v2 }, Landroid/graphics/Paint;-><init>(I)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mFramePaint:Landroid/graphics/Paint;
  .line 89
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mFramePaint:Landroid/graphics/Paint;
    const v3, 1728053247
    invoke-virtual { v0, v3 }, Landroid/graphics/Paint;->setColor(I)V
  .line 90
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mFramePaint:Landroid/graphics/Paint;
    invoke-virtual { v0, v2 }, Landroid/graphics/Paint;->setDither(Z)V
  .line 91
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mFramePaint:Landroid/graphics/Paint;
    invoke-virtual { v0, v6 }, Landroid/graphics/Paint;->setStrokeWidth(F)V
  .line 92
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mFramePaint:Landroid/graphics/Paint;
    sget-object v3, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;
    invoke-virtual { v0, v3 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
  .line 94
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0, v2 }, Landroid/graphics/Paint;-><init>(I)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mBatteryPaint:Landroid/graphics/Paint;
  .line 95
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mBatteryPaint:Landroid/graphics/Paint;
    invoke-virtual { v0, v2 }, Landroid/graphics/Paint;->setDither(Z)V
  .line 96
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mBatteryPaint:Landroid/graphics/Paint;
    invoke-virtual { v0, v6 }, Landroid/graphics/Paint;->setStrokeWidth(F)V
  .line 97
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mBatteryPaint:Landroid/graphics/Paint;
    sget-object v3, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;
    invoke-virtual { v0, v3 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
  .line 99
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0, v2 }, Landroid/graphics/Paint;-><init>(I)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mTextPaint:Landroid/graphics/Paint;
  .line 100
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mTextPaint:Landroid/graphics/Paint;
    const-string v3, "sans-serif-condensed"
    invoke-static { v3, v2 }, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;
    move-result-object v3
    invoke-virtual { v0, v3 }, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;
  .line 101
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mTextPaint:Landroid/graphics/Paint;
    sget-object v3, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;
    invoke-virtual { v0, v3 }, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V
  .line 103
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0, v2 }, Landroid/graphics/Paint;-><init>(I)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mWarningTextPaint:Landroid/graphics/Paint;
  .line 104
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mWarningTextPaint:Landroid/graphics/Paint;
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mColors:[I
    aget v3, v3, v2
    invoke-virtual { v0, v3 }, Landroid/graphics/Paint;->setColor(I)V
  .line 105
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mWarningTextPaint:Landroid/graphics/Paint;
    const-string v3, "sans-serif"
    invoke-static { v3, v2 }, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;
    move-result-object v3
    invoke-virtual { v0, v3 }, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;
  .line 106
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mWarningTextPaint:Landroid/graphics/Paint;
    sget-object v3, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;
    invoke-virtual { v0, v3 }, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V
  .line 108
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0, v2 }, Landroid/graphics/Paint;-><init>(I)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mBoltPaint:Landroid/graphics/Paint;
  .line 109
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mBoltPaint:Landroid/graphics/Paint;
    invoke-virtual { v0, v5 }, Landroid/graphics/Paint;->setColor(I)V
  .line 110
    const/16 v0, 14
    new-array v4, v0, [I
    fill-array-data v4, :L10
    move v0, v1
    move v2, v1
    move v3, v1
  :L3
  .line 112
    array-length v5, v4
    if-ge v0, v5, :L6
  .line 113
    aget v5, v4, v0
    invoke-static { v3, v5 }, Ljava/lang/Math;->max(II)I
    move-result v3
  .line 114
    add-int/lit8 v5, v0, 1
    aget v5, v4, v5
    invoke-static { v2, v5 }, Ljava/lang/Math;->max(II)I
    move-result v2
  .line 112
    add-int/lit8 v0, v0, 2
    goto :L3
  :L4
    move v0, v1
  .line 83
    goto/16 :L1
  :L5
  .line 85
    move-exception v0
  .line 86
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mShowPercent:Z
    goto/16 :L2
  :L6
  .line 116
    array-length v0, v4
    new-array v0, v0, [F
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mBoltPoints:[F
  :L7
  .line 117
    array-length v0, v4
    if-ge v1, v0, :L8
  .line 118
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mBoltPoints:[F
    aget v5, v4, v1
    int-to-float v5, v5
    int-to-float v6, v3
    div-float/2addr v5, v6
    aput v5, v0, v1
  .line 119
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mBoltPoints:[F
    add-int/lit8 v5, v1, 1
    add-int/lit8 v6, v1, 1
    aget v6, v4, v6
    int-to-float v6, v6
    int-to-float v7, v2
    div-float/2addr v6, v7
    aput v6, v0, v5
  .line 117
    add-int/lit8 v1, v1, 2
    goto :L7
  :L8
  .line 121
    return-void
  .line 26
  .line 110
  :L9
  .array-data 4
    0xf
    0xfff4511e
    0x64
    0xffffffff
  .end array-data
  :L10
  .array-data 4
    0x49
    0x0
    0x188
    0x0
    0xc9
    0x103
    0x1ba
    0x103
    0x4
    0x2bf
    0x9d
    0x14e
    0x0
    0x14e
  .end array-data
.end method

.method private getColorForLevel(I)I
  .registers 6
  .prologue
    const/4 v1, 0
  .line 132
    move v0, v1
    move v2, v1
  :L0
  .line 133
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mColors:[I
    array-length v1, v1
    if-ge v0, v1, :L3
  .line 134
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mColors:[I
    aget v2, v1, v0
  .line 135
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mColors:[I
    add-int/lit8 v3, v0, 1
    aget v1, v1, v3
  .line 136
    if-gt p1, v2, :L2
  :L1
  .line 140
    return v1
  :L2
  .line 133
    add-int/lit8 v0, v0, 2
    move v2, v1
    goto :L0
  :L3
    move v1, v2
  .line 140
    goto :L1
.end method

.method public draw(Landroid/graphics/Canvas;)V
  .registers 16
  .prologue
    const/high16 v9, 0x3f000000
    const/4 v3, 1
    const/high16 v1, 0x3f800000
    const/4 v2, 0
    const/4 v4, 0
  .line 145
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->level:I
    if-gez v0, :L1
  :L0
  .line 241
    return-void
  :L1
  .line 148
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->level:I
    int-to-float v0, v0
    const/high16 v5, 0x42c80000
    div-float v5, v0, v5
  .line 149
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->getPaddingTop()I
    move-result v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->getPaddingLeft()I
    move-result v6
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->getPaddingRight()I
    move-result v7
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->getPaddingBottom()I
    move-result v8
  .line 150
    iget v10, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mHeight:I
    sub-int/2addr v10, v0
    sub-int/2addr v10, v8
  .line 151
    iget v8, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mWidth:I
    sub-int/2addr v8, v6
    sub-int v7, v8, v7
  .line 152
    int-to-float v8, v10
    const v11, 1037503037
    mul-float/2addr v8, v11
    float-to-int v8, v8
  .line 154
    iget-object v11, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mFrame:Landroid/graphics/RectF;
    int-to-float v12, v7
    int-to-float v13, v10
    invoke-virtual { v11, v4, v4, v12, v13 }, Landroid/graphics/RectF;->set(FFFF)V
  .line 155
    iget-object v11, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mFrame:Landroid/graphics/RectF;
    int-to-float v6, v6
    int-to-float v0, v0
    invoke-virtual { v11, v6, v0 }, Landroid/graphics/RectF;->offset(FF)V
  .line 156
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mButtonFrame:Landroid/graphics/RectF;
    iget-object v6, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mFrame:Landroid/graphics/RectF;
    iget v6, v6, Landroid/graphics/RectF;->left:F
    int-to-float v11, v7
    const/high16 v12, 0x3e800000
    mul-float/2addr v11, v12
    invoke-static { v11 }, Ljava/lang/Math;->round(F)I
    move-result v11
    int-to-float v11, v11
    add-float/2addr v6, v11
    iget-object v11, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mFrame:Landroid/graphics/RectF;
    iget v11, v11, Landroid/graphics/RectF;->top:F
    iget-object v12, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mFrame:Landroid/graphics/RectF;
    iget v12, v12, Landroid/graphics/RectF;->right:F
    int-to-float v7, v7
    const/high16 v13, 0x3e800000
    mul-float/2addr v7, v13
  .line 157
    invoke-static { v7 }, Ljava/lang/Math;->round(F)I
    move-result v7
    int-to-float v7, v7
    sub-float v7, v12, v7
    iget-object v12, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mFrame:Landroid/graphics/RectF;
    iget v12, v12, Landroid/graphics/RectF;->top:F
    int-to-float v13, v8
    add-float/2addr v12, v13
  .line 156
    invoke-virtual { v0, v6, v11, v7, v12 }, Landroid/graphics/RectF;->set(FFFF)V
  .line 158
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mFrame:Landroid/graphics/RectF;
    iget v6, v0, Landroid/graphics/RectF;->top:F
    int-to-float v7, v8
    add-float/2addr v6, v7
    iput v6, v0, Landroid/graphics/RectF;->top:F
  .line 160
    iget-object v6, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mBatteryPaint:Landroid/graphics/Paint;
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->plugged:Z
    if-eqz v0, :L8
    const/4 v0, -1
  :L2
    invoke-virtual { v6, v0 }, Landroid/graphics/Paint;->setColor(I)V
  .line 161
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->level:I
    const/16 v6, 96
    if-lt v0, v6, :L9
    move v0, v1
  :L3
  .line 166
    cmpl-float v5, v0, v1
    if-nez v5, :L10
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mButtonFrame:Landroid/graphics/RectF;
    iget v0, v0, Landroid/graphics/RectF;->top:F
    move v7, v0
  :L4
  .line 169
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mShapePath:Landroid/graphics/Path;
    invoke-virtual { v0 }, Landroid/graphics/Path;->reset()V
  .line 170
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mShapePath:Landroid/graphics/Path;
    iget-object v5, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mButtonFrame:Landroid/graphics/RectF;
    iget v5, v5, Landroid/graphics/RectF;->left:F
    iget-object v6, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mButtonFrame:Landroid/graphics/RectF;
    iget v6, v6, Landroid/graphics/RectF;->top:F
    invoke-virtual { v0, v5, v6 }, Landroid/graphics/Path;->moveTo(FF)V
  .line 171
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mShapePath:Landroid/graphics/Path;
    iget-object v5, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mButtonFrame:Landroid/graphics/RectF;
    iget v5, v5, Landroid/graphics/RectF;->right:F
    iget-object v6, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mButtonFrame:Landroid/graphics/RectF;
    iget v6, v6, Landroid/graphics/RectF;->top:F
    invoke-virtual { v0, v5, v6 }, Landroid/graphics/Path;->lineTo(FF)V
  .line 172
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mShapePath:Landroid/graphics/Path;
    iget-object v5, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mButtonFrame:Landroid/graphics/RectF;
    iget v5, v5, Landroid/graphics/RectF;->right:F
    iget-object v6, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mFrame:Landroid/graphics/RectF;
    iget v6, v6, Landroid/graphics/RectF;->top:F
    invoke-virtual { v0, v5, v6 }, Landroid/graphics/Path;->lineTo(FF)V
  .line 173
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mShapePath:Landroid/graphics/Path;
    iget-object v5, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mFrame:Landroid/graphics/RectF;
    iget v5, v5, Landroid/graphics/RectF;->right:F
    iget-object v6, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mFrame:Landroid/graphics/RectF;
    iget v6, v6, Landroid/graphics/RectF;->top:F
    invoke-virtual { v0, v5, v6 }, Landroid/graphics/Path;->lineTo(FF)V
  .line 174
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mShapePath:Landroid/graphics/Path;
    iget-object v5, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mFrame:Landroid/graphics/RectF;
    iget v5, v5, Landroid/graphics/RectF;->right:F
    iget-object v6, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mFrame:Landroid/graphics/RectF;
    iget v6, v6, Landroid/graphics/RectF;->bottom:F
    invoke-virtual { v0, v5, v6 }, Landroid/graphics/Path;->lineTo(FF)V
  .line 175
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mShapePath:Landroid/graphics/Path;
    iget-object v5, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mFrame:Landroid/graphics/RectF;
    iget v5, v5, Landroid/graphics/RectF;->left:F
    iget-object v6, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mFrame:Landroid/graphics/RectF;
    iget v6, v6, Landroid/graphics/RectF;->bottom:F
    invoke-virtual { v0, v5, v6 }, Landroid/graphics/Path;->lineTo(FF)V
  .line 176
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mShapePath:Landroid/graphics/Path;
    iget-object v5, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mFrame:Landroid/graphics/RectF;
    iget v5, v5, Landroid/graphics/RectF;->left:F
    iget-object v6, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mFrame:Landroid/graphics/RectF;
    iget v6, v6, Landroid/graphics/RectF;->top:F
    invoke-virtual { v0, v5, v6 }, Landroid/graphics/Path;->lineTo(FF)V
  .line 177
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mShapePath:Landroid/graphics/Path;
    iget-object v5, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mButtonFrame:Landroid/graphics/RectF;
    iget v5, v5, Landroid/graphics/RectF;->left:F
    iget-object v6, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mFrame:Landroid/graphics/RectF;
    iget v6, v6, Landroid/graphics/RectF;->top:F
    invoke-virtual { v0, v5, v6 }, Landroid/graphics/Path;->lineTo(FF)V
  .line 178
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mShapePath:Landroid/graphics/Path;
    iget-object v5, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mButtonFrame:Landroid/graphics/RectF;
    iget v5, v5, Landroid/graphics/RectF;->left:F
    iget-object v6, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mButtonFrame:Landroid/graphics/RectF;
    iget v6, v6, Landroid/graphics/RectF;->top:F
    invoke-virtual { v0, v5, v6 }, Landroid/graphics/Path;->lineTo(FF)V
  .line 180
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v5, 19
    if-lt v0, v5, :L11
    move v8, v3
  :L5
  .line 181
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->plugged:Z
    if-eqz v0, :L14
  .line 182
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mFrame:Landroid/graphics/RectF;
    iget v0, v0, Landroid/graphics/RectF;->left:F
    iget-object v5, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mFrame:Landroid/graphics/RectF;
    invoke-virtual { v5 }, Landroid/graphics/RectF;->width()F
    move-result v5
    const/high16 v6, 0x40900000
    div-float/2addr v5, v6
    add-float/2addr v0, v5
  .line 183
    iget-object v5, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mFrame:Landroid/graphics/RectF;
    iget v5, v5, Landroid/graphics/RectF;->top:F
    iget-object v6, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mFrame:Landroid/graphics/RectF;
    invoke-virtual { v6 }, Landroid/graphics/RectF;->height()F
    move-result v6
    const/high16 v11, 0x40c00000
    div-float/2addr v6, v11
    add-float/2addr v5, v6
  .line 184
    iget-object v6, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mFrame:Landroid/graphics/RectF;
    iget v6, v6, Landroid/graphics/RectF;->right:F
    iget-object v11, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mFrame:Landroid/graphics/RectF;
    invoke-virtual { v11 }, Landroid/graphics/RectF;->width()F
    move-result v11
    const/high16 v12, 0x40e00000
    div-float/2addr v11, v12
    sub-float/2addr v6, v11
  .line 185
    iget-object v11, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mFrame:Landroid/graphics/RectF;
    iget v11, v11, Landroid/graphics/RectF;->bottom:F
    iget-object v12, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mFrame:Landroid/graphics/RectF;
    invoke-virtual { v12 }, Landroid/graphics/RectF;->height()F
    move-result v12
    const/high16 v13, 0x41200000
    div-float/2addr v12, v13
    sub-float/2addr v11, v12
  .line 186
    iget-object v12, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mBoltFrame:Landroid/graphics/RectF;
    iget v12, v12, Landroid/graphics/RectF;->left:F
    cmpl-float v12, v12, v0
    if-nez v12, :L6
    iget-object v12, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mBoltFrame:Landroid/graphics/RectF;
    iget v12, v12, Landroid/graphics/RectF;->top:F
    cmpl-float v12, v12, v5
    if-nez v12, :L6
    iget-object v12, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mBoltFrame:Landroid/graphics/RectF;
    iget v12, v12, Landroid/graphics/RectF;->right:F
    cmpl-float v12, v12, v6
    if-nez v12, :L6
    iget-object v12, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mBoltFrame:Landroid/graphics/RectF;
    iget v12, v12, Landroid/graphics/RectF;->bottom:F
    cmpl-float v12, v12, v11
    if-eqz v12, :L13
  :L6
  .line 187
    iget-object v12, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mBoltFrame:Landroid/graphics/RectF;
    invoke-virtual { v12, v0, v5, v6, v11 }, Landroid/graphics/RectF;->set(FFFF)V
  .line 188
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mBoltPath:Landroid/graphics/Path;
    invoke-virtual { v0 }, Landroid/graphics/Path;->reset()V
  .line 189
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mBoltPath:Landroid/graphics/Path;
    iget-object v5, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mBoltFrame:Landroid/graphics/RectF;
    iget v5, v5, Landroid/graphics/RectF;->left:F
    iget-object v6, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mBoltPoints:[F
    aget v6, v6, v2
    iget-object v11, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mBoltFrame:Landroid/graphics/RectF;
    invoke-virtual { v11 }, Landroid/graphics/RectF;->width()F
    move-result v11
    mul-float/2addr v6, v11
    add-float/2addr v5, v6
    iget-object v6, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mBoltFrame:Landroid/graphics/RectF;
    iget v6, v6, Landroid/graphics/RectF;->top:F
    iget-object v11, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mBoltPoints:[F
    aget v11, v11, v3
    iget-object v12, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mBoltFrame:Landroid/graphics/RectF;
  .line 190
    invoke-virtual { v12 }, Landroid/graphics/RectF;->height()F
    move-result v12
    mul-float/2addr v11, v12
    add-float/2addr v6, v11
  .line 189
    invoke-virtual { v0, v5, v6 }, Landroid/graphics/Path;->moveTo(FF)V
  .line 191
    const/4 v0, 2
  :L7
    iget-object v5, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mBoltPoints:[F
    array-length v5, v5
    if-ge v0, v5, :L12
  .line 192
    iget-object v5, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mBoltPath:Landroid/graphics/Path;
    iget-object v6, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mBoltFrame:Landroid/graphics/RectF;
    iget v6, v6, Landroid/graphics/RectF;->left:F
    iget-object v11, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mBoltPoints:[F
    aget v11, v11, v0
    iget-object v12, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mBoltFrame:Landroid/graphics/RectF;
    invoke-virtual { v12 }, Landroid/graphics/RectF;->width()F
    move-result v12
    mul-float/2addr v11, v12
    add-float/2addr v6, v11
    iget-object v11, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mBoltFrame:Landroid/graphics/RectF;
    iget v11, v11, Landroid/graphics/RectF;->top:F
    iget-object v12, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mBoltPoints:[F
    add-int/lit8 v13, v0, 1
    aget v12, v12, v13
    iget-object v13, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mBoltFrame:Landroid/graphics/RectF;
  .line 193
    invoke-virtual { v13 }, Landroid/graphics/RectF;->height()F
    move-result v13
    mul-float/2addr v12, v13
    add-float/2addr v11, v12
  .line 192
    invoke-virtual { v5, v6, v11 }, Landroid/graphics/Path;->lineTo(FF)V
  .line 191
    add-int/lit8 v0, v0, 2
    goto :L7
  :L8
  .line 160
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->level:I
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->getColorForLevel(I)I
    move-result v0
    goto/16 :L2
  :L9
  .line 163
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->level:I
    const/4 v6, 5
    if-gt v0, v6, :L26
    move v0, v4
  .line 164
    goto/16 :L3
  :L10
  .line 167
    iget-object v5, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mFrame:Landroid/graphics/RectF;
    iget v5, v5, Landroid/graphics/RectF;->top:F
    iget-object v6, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mFrame:Landroid/graphics/RectF;
    invoke-virtual { v6 }, Landroid/graphics/RectF;->height()F
    move-result v6
    sub-float v0, v1, v0
    mul-float/2addr v0, v6
    add-float/2addr v0, v5
    move v7, v0
    goto/16 :L4
  :L11
    move v8, v2
  .line 180
    goto/16 :L5
  :L12
  .line 195
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mBoltPath:Landroid/graphics/Path;
    iget-object v5, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mBoltFrame:Landroid/graphics/RectF;
    iget v5, v5, Landroid/graphics/RectF;->left:F
    iget-object v6, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mBoltPoints:[F
    aget v6, v6, v2
    iget-object v11, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mBoltFrame:Landroid/graphics/RectF;
    invoke-virtual { v11 }, Landroid/graphics/RectF;->width()F
    move-result v11
    mul-float/2addr v6, v11
    add-float/2addr v5, v6
    iget-object v6, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mBoltFrame:Landroid/graphics/RectF;
    iget v6, v6, Landroid/graphics/RectF;->top:F
    iget-object v11, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mBoltPoints:[F
    aget v11, v11, v3
    iget-object v12, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mBoltFrame:Landroid/graphics/RectF;
  .line 196
    invoke-virtual { v12 }, Landroid/graphics/RectF;->height()F
    move-result v12
    mul-float/2addr v11, v12
    add-float/2addr v6, v11
  .line 195
    invoke-virtual { v0, v5, v6 }, Landroid/graphics/Path;->lineTo(FF)V
  :L13
  .line 198
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mBoltFrame:Landroid/graphics/RectF;
    iget v0, v0, Landroid/graphics/RectF;->bottom:F
    sub-float/2addr v0, v7
    iget-object v5, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mBoltFrame:Landroid/graphics/RectF;
    iget v5, v5, Landroid/graphics/RectF;->bottom:F
    iget-object v6, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mBoltFrame:Landroid/graphics/RectF;
    iget v6, v6, Landroid/graphics/RectF;->top:F
    sub-float/2addr v5, v6
    div-float/2addr v0, v5
  .line 199
    invoke-static { v0, v4 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(FF)F
    move-result v0
  .line 200
    const v1, 1050253722
    cmpg-float v0, v0, v1
    if-gtz v0, :L17
  .line 201
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mBoltPath:Landroid/graphics/Path;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mBoltPaint:Landroid/graphics/Paint;
    invoke-virtual { p1, v0, v1 }, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V
  :L14
  .line 209
    const/4 v1, 0
  .line 210
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->plugged:Z
    if-nez v0, :L25
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->level:I
    const/4 v5, 5
    if-le v0, v5, :L25
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mShowPercent:Z
    if-eqz v0, :L25
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->level:I
    const/16 v5, 100
    if-ne v0, v5, :L18
    move v5, v4
    move v0, v4
  :L15
  .line 225
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mShapePath:Landroid/graphics/Path;
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mFramePaint:Landroid/graphics/Paint;
    invoke-virtual { p1, v3, v4 }, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V
  .line 226
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mFrame:Landroid/graphics/RectF;
    iput v7, v3, Landroid/graphics/RectF;->top:F
  .line 227
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mClipPath:Landroid/graphics/Path;
    invoke-virtual { v3 }, Landroid/graphics/Path;->reset()V
  .line 228
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mClipPath:Landroid/graphics/Path;
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mFrame:Landroid/graphics/RectF;
    sget-object v6, Landroid/graphics/Path$Direction;->CCW:Landroid/graphics/Path$Direction;
    invoke-virtual { v3, v4, v6 }, Landroid/graphics/Path;->addRect(Landroid/graphics/RectF;Landroid/graphics/Path$Direction;)V
  .line 229
    if-eqz v8, :L16
  .line 230
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mShapePath:Landroid/graphics/Path;
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mClipPath:Landroid/graphics/Path;
    sget-object v6, Landroid/graphics/Path$Op;->INTERSECT:Landroid/graphics/Path$Op;
    invoke-virtual { v3, v4, v6 }, Landroid/graphics/Path;->op(Landroid/graphics/Path;Landroid/graphics/Path$Op;)Z
  :L16
  .line 232
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mShapePath:Landroid/graphics/Path;
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mBatteryPaint:Landroid/graphics/Paint;
    invoke-virtual { p1, v3, v4 }, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V
  .line 234
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->plugged:Z
    if-nez v3, :L0
  .line 235
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->level:I
    const/4 v4, 5
    if-gt v3, v4, :L24
  .line 236
    const-string v0, "!"
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mWidth:I
    int-to-float v1, v1
    mul-float/2addr v1, v9
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mHeight:I
    int-to-float v2, v2
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mWarningTextHeight:F
    add-float/2addr v2, v3
    const v3, 1056293519
    mul-float/2addr v2, v3
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mWarningTextPaint:Landroid/graphics/Paint;
    invoke-virtual { p1, v0, v1, v2, v3 }, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V
    goto/16 :L0
  :L17
  .line 202
    if-eqz v8, :L14
  .line 203
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mShapePath:Landroid/graphics/Path;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mBoltPath:Landroid/graphics/Path;
    sget-object v5, Landroid/graphics/Path$Op;->DIFFERENCE:Landroid/graphics/Path$Op;
    invoke-virtual { v0, v1, v5 }, Landroid/graphics/Path;->op(Landroid/graphics/Path;Landroid/graphics/Path$Op;)Z
    goto :L14
  :L18
  .line 211
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mTextPaint:Landroid/graphics/Paint;
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->level:I
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->getColorForLevel(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 212
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mTextPaint:Landroid/graphics/Paint;
    int-to-float v4, v10
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->level:I
    const/16 v5, 100
    if-ne v0, v5, :L22
    const v0, 1052938076
  :L19
    mul-float/2addr v0, v4
    invoke-virtual { v1, v0 }, Landroid/graphics/Paint;->setTextSize(F)V
  .line 213
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mTextPaint:Landroid/graphics/Paint;
    invoke-virtual { v0 }, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;
    move-result-object v0
    iget v0, v0, Landroid/graphics/Paint$FontMetrics;->ascent:F
    neg-float v0, v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mTextHeight:F
  .line 214
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->level:I
    invoke-static { v0 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v1
  .line 215
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mWidth:I
    int-to-float v0, v0
    mul-float v4, v0, v9
  .line 216
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mHeight:I
    int-to-float v0, v0
    iget v5, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mTextHeight:F
    add-float/2addr v0, v5
    const v5, 1055957975
    mul-float/2addr v5, v0
  .line 217
    cmpl-float v0, v7, v5
    if-lez v0, :L23
    move v10, v3
  :L20
  .line 218
    if-nez v10, :L21
    if-eqz v8, :L21
  .line 219
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mTextPath:Landroid/graphics/Path;
    invoke-virtual { v0 }, Landroid/graphics/Path;->reset()V
  .line 220
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mTextPaint:Landroid/graphics/Paint;
    invoke-virtual { v1 }, Ljava/lang/String;->length()I
    move-result v3
    iget-object v6, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mTextPath:Landroid/graphics/Path;
    invoke-virtual/range { v0 .. v6 }, Landroid/graphics/Paint;->getTextPath(Ljava/lang/String;IIFFLandroid/graphics/Path;)V
  .line 221
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mShapePath:Landroid/graphics/Path;
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mTextPath:Landroid/graphics/Path;
    sget-object v3, Landroid/graphics/Path$Op;->DIFFERENCE:Landroid/graphics/Path$Op;
    invoke-virtual { v0, v2, v3 }, Landroid/graphics/Path;->op(Landroid/graphics/Path;Landroid/graphics/Path$Op;)Z
  :L21
    move v0, v4
    move v2, v10
    goto/16 :L15
  :L22
    move v0, v9
  .line 212
    goto :L19
  :L23
    move v10, v2
  .line 217
    goto :L20
  :L24
  .line 237
    if-eqz v2, :L0
  .line 238
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mTextPaint:Landroid/graphics/Paint;
    invoke-virtual { p1, v1, v0, v5, v2 }, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V
    goto/16 :L0
  :L25
    move v5, v4
    move v0, v4
    goto/16 :L15
  :L26
    move v0, v5
    goto/16 :L3
.end method

.method public hasOverlappingRendering()Z
  .registers 2
  .prologue
  .line 245
    const/4 v0, 0
    return v0
.end method

.method public onAttachedToWindow()V
  .registers 5
  .prologue
  .line 63
    invoke-super { p0 }, Landroid/view/View;->onAttachedToWindow()V
  .line 64
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->getContext()Landroid/content/Context;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mTracker:Landroid/content/BroadcastReceiver;
    new-instance v2, Landroid/content/IntentFilter;
    const-string v3, "android.intent.action.BATTERY_CHANGED"
    invoke-direct { v2, v3 }, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, v1, v2 }, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    move-result-object v0
  .line 65
    if-eqz v0, :L0
  .line 66
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mTracker:Landroid/content/BroadcastReceiver;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-virtual { v1, v2, v0 }, Landroid/content/BroadcastReceiver;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
  :L0
  .line 68
    return-void
.end method

.method public onDetachedFromWindow()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 3
  .prologue
  .line 72
    invoke-super { p0 }, Landroid/view/View;->onDetachedFromWindow()V
  :L0
  .line 74
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->getContext()Landroid/content/Context;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mTracker:Landroid/content/BroadcastReceiver;
    invoke-virtual { v0, v1 }, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
  :L1
  .line 78
    return-void
  :L2
  .line 75
    move-exception v0
    goto :L1
.end method

.method protected onSizeChanged(IIII)V
  .registers 8
  .prologue
  .line 125
    iput p2, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mHeight:I
  .line 126
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mWidth:I
  .line 127
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mWarningTextPaint:Landroid/graphics/Paint;
    int-to-float v1, p2
    const/high16 v2, 0x3f400000
    mul-float/2addr v1, v2
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setTextSize(F)V
  .line 128
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mWarningTextPaint:Landroid/graphics/Paint;
    invoke-virtual { v0 }, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;
    move-result-object v0
    iget v0, v0, Landroid/graphics/Paint$FontMetrics;->ascent:F
    neg-float v0, v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->mWarningTextHeight:F
  .line 129
    return-void
.end method
