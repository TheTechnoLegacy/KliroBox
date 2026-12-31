.class public final Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;
.super Landroid/view/View;
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;
.source "BatStyle.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/common/statusbar/BatStyle;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = "StyleView"
.end annotation

.field private final static BOLT:[F

.field private final bolt:Landroid/graphics/Path;

.field private final box:Landroid/graphics/RectF;

.field private charging:Z

.field private circle:I

.field private final cm11:Z

.field private final d:F

.field private level:I

.field private final nat:Landroid/view/View;

.field private offset:I

.field private plugged:Z

.field private prefs:Landroid/content/SharedPreferences;

.field private final ring:Landroid/graphics/Paint;

.field private final rx:Landroid/content/BroadcastReceiver;

.field private status:I

.field private style:Ljava/lang/String;

.field private final text:Landroid/graphics/Paint;

.field private final themeText:Z

.field private final tick:Ljava/lang/Runnable;

.method static constructor <clinit>()V
  .registers 1
  .prologue
  .line 239
    const/16 v0, 14
    new-array v0, v0, [F
    fill-array-data v0, :L0
    sput-object v0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->BOLT:[F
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

.method constructor <init>(Landroid/content/Context;Landroid/view/View;ZZ)V
  .registers 8
  .prologue
    const/4 v1, 1
  .line 154
    invoke-direct { p0, p1 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
  .line 104
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0, v1 }, Landroid/graphics/Paint;-><init>(I)V
    iput-object v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->ring:Landroid/graphics/Paint;
  .line 105
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0, v1 }, Landroid/graphics/Paint;-><init>(I)V
    iput-object v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->text:Landroid/graphics/Paint;
  .line 106
    new-instance v0, Landroid/graphics/RectF;
    invoke-direct { v0 }, Landroid/graphics/RectF;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->box:Landroid/graphics/RectF;
  .line 108
    const-string v0, "classic"
    iput-object v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->style:Ljava/lang/String;
  .line 109
    const/16 v0, 50
    iput v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->level:I
  .line 115
    new-instance v0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView$1;-><init>(Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->rx:Landroid/content/BroadcastReceiver;
  .line 134
    new-instance v0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView$2;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView$2;-><init>(Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->tick:Ljava/lang/Runnable;
  .line 151
    new-instance v0, Landroid/graphics/Path;
    invoke-direct { v0 }, Landroid/graphics/Path;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->bolt:Landroid/graphics/Path;
  .line 155
    iput-boolean p4, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->cm11:Z
  .line 156
    iput-object p2, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->nat:Landroid/view/View;
  .line 157
    iput-boolean p3, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->themeText:Z
  .line 158
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    iput v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->d:F
  .line 159
    iget-object v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->ring:Landroid/graphics/Paint;
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
  .line 160
    iget-object v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->ring:Landroid/graphics/Paint;
    sget-object v1, Landroid/graphics/Paint$Cap;->BUTT:Landroid/graphics/Paint$Cap;
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V
  .line 161
    iget-object v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->text:Landroid/graphics/Paint;
    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V
  .line 162
    iget-object v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->text:Landroid/graphics/Paint;
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;
  .line 163
    iget-object v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->text:Landroid/graphics/Paint;
    const/high16 v1, 0x41400000
    iget v2, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->d:F
    mul-float/2addr v1, v2
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setTextSize(F)V
  .line 164
    const/16 v0, 8
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->setVisibility(I)V
  .line 165
    return-void
.end method

.method static synthetic access$002(Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;I)I
  .registers 2
  .prologue
  .line 102
    iput p1, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->level:I
    return p1
.end method

.method static synthetic access$102(Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;Z)Z
  .registers 2
  .prologue
  .line 102
    iput-boolean p1, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->charging:Z
    return p1
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;)I
  .registers 2
  .prologue
  .line 102
    iget v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->status:I
    return v0
.end method

.method static synthetic access$202(Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;I)I
  .registers 2
  .prologue
  .line 102
    iput p1, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->status:I
    return p1
.end method

.method static synthetic access$302(Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;Z)Z
  .registers 2
  .prologue
  .line 102
    iput-boolean p1, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->plugged:Z
    return p1
.end method

.method static synthetic access$400(Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;)Ljava/lang/Runnable;
  .registers 2
  .prologue
  .line 102
    iget-object v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->tick:Ljava/lang/Runnable;
    return-object v0
.end method

.method static synthetic access$500(Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;)I
  .registers 2
  .prologue
  .line 102
    iget v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->offset:I
    return v0
.end method

.method static synthetic access$502(Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;I)I
  .registers 2
  .prologue
  .line 102
    iput p1, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->offset:I
    return p1
.end method

.method static synthetic access$600(Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;)Z
  .registers 2
  .prologue
  .line 102
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->cm11:Z
    return v0
.end method

.method private circleSize()I
  .catch Ljava/lang/Throwable; { :L2 .. :L4 } :L6
  .registers 8
  .prologue
    const/4 v1, 0
  .line 278
    iget v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->circle:I
    if-lez v0, :L1
  .line 279
    iget v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->circle:I
  :L0
  .line 301
    return v0
  :L1
  .line 281
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->cm11:Z
    if-eqz v0, :L2
  .line 283
    const/high16 v0, 0x41800000
    iget v1, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->d:F
    mul-float/2addr v0, v1
    const v1, 1074440875
    add-float/2addr v0, v1
    float-to-int v0, v0
    iput v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->circle:I
  .line 284
    iget v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->circle:I
    goto :L0
  :L2
  .line 288
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->getContext()Landroid/content/Context;
    move-result-object v0
  .line 289
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    const-string v3, "jb_stat_sys_wifi_signal_4_fully"
    const-string v4, "drawable"
    invoke-virtual { v0 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v2, v3, v4, v5 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
  .line 290
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-static { v0, v2 }, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;
    move-result-object v3
  .line 291
    invoke-virtual { v3 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v0
    div-int/lit8 v4, v0, 2
    move v2, v1
    move v0, v1
  :L3
  .line 292
    invoke-virtual { v3 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v5
    if-ge v2, v5, :L7
  .line 293
    invoke-virtual { v3, v4, v2 }, Landroid/graphics/Bitmap;->getPixel(II)I
    move-result v5
    invoke-static { v5 }, Landroid/graphics/Color;->alpha(I)I
  :L4
    move-result v5
    const/4 v6, 5
    if-le v5, v6, :L5
  .line 294
    add-int/lit8 v0, v0, 1
  :L5
  .line 292
    add-int/lit8 v2, v2, 1
    goto :L3
  :L6
  .line 297
    move-exception v0
    move v0, v1
  :L7
  .line 300
    if-lez v0, :L9
  :L8
    iput v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->circle:I
  .line 301
    iget v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->circle:I
    goto :L0
  :L9
  .line 300
    const/high16 v0, 0x41880000
    iget v1, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->d:F
    mul-float/2addr v0, v1
    float-to-int v0, v0
    goto :L8
.end method

.method private drawCm11(Landroid/graphics/Canvas;)V
  .registers 15
  .prologue
    const/high16 v12, 0x43dd0000
    const/high16 v11, 0x40800000
    const/high16 v10, 0x40000000
    const/4 v7, 1
    const/4 v4, 0
  .line 243
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->circleSize()I
    move-result v0
  .line 244
    int-to-float v1, v0
    const/high16 v2, 0x40d00000
    div-float/2addr v1, v2
  .line 245
    iget v2, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->d:F
    mul-float/2addr v2, v11
  .line 246
    iget-object v3, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->box:Landroid/graphics/RectF;
    div-float v5, v1, v10
    add-float/2addr v5, v2
    div-float v6, v1, v10
    int-to-float v8, v0
    div-float v9, v1, v10
    sub-float/2addr v8, v9
    add-float/2addr v2, v8
    int-to-float v0, v0
    div-float v8, v1, v10
    sub-float/2addr v0, v8
    invoke-virtual { v3, v5, v6, v2, v0 }, Landroid/graphics/RectF;->set(FFFF)V
  .line 247
    iget v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->status:I
    if-ne v0, v7, :L7
    move v8, v7
  :L0
  .line 248
    if-nez v8, :L1
    iget v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->status:I
    const/4 v2, 5
    if-ne v0, v2, :L8
  :L1
    const/16 v0, 100
    move v6, v0
  :L2
  .line 249
    iget-object v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->ring:Landroid/graphics/Paint;
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setStrokeWidth(F)V
  .line 250
    iget-object v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->ring:Landroid/graphics/Paint;
    const v1, 1728053247
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 251
    iget-object v1, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->box:Landroid/graphics/RectF;
    const/high16 v2, 0x43870000
    const/high16 v3, 0x43b40000
    iget-object v5, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->ring:Landroid/graphics/Paint;
    move-object v0, p1
    invoke-virtual/range { v0 .. v5 }, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V
  .line 252
    iget-object v1, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->ring:Landroid/graphics/Paint;
    if-eqz v8, :L9
    const v0, 1728053247
  :L3
    invoke-virtual { v1, v0 }, Landroid/graphics/Paint;->setColor(I)V
  .line 253
    iget-object v1, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->box:Landroid/graphics/RectF;
    iget v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->offset:I
    add-int/lit16 v0, v0, 270
    int-to-float v2, v0
    const v0, 1080452710
    int-to-float v3, v6
    mul-float/2addr v3, v0
    iget-object v5, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->ring:Landroid/graphics/Paint;
    move-object v0, p1
    invoke-virtual/range { v0 .. v5 }, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V
  .line 254
    iget v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->status:I
    const/4 v1, 2
    if-eq v0, v1, :L4
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->plugged:Z
    if-eqz v0, :L11
    iget v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->status:I
    const/4 v1, 5
    if-ne v0, v1, :L11
  :L4
    move v0, v7
  :L5
  .line 255
    if-eqz v0, :L13
    if-nez v8, :L13
  .line 256
    iget-object v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->box:Landroid/graphics/RectF;
    iget v0, v0, Landroid/graphics/RectF;->left:F
    iget-object v1, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->box:Landroid/graphics/RectF;
    invoke-virtual { v1 }, Landroid/graphics/RectF;->width()F
    move-result v1
    const v2, 1078774989
    div-float/2addr v1, v2
    add-float/2addr v0, v1
    float-to-int v0, v0
    int-to-float v1, v0
  .line 257
    iget-object v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->box:Landroid/graphics/RectF;
    iget v0, v0, Landroid/graphics/RectF;->top:F
    iget-object v2, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->box:Landroid/graphics/RectF;
    invoke-virtual { v2 }, Landroid/graphics/RectF;->height()F
    move-result v2
    div-float/2addr v2, v11
    add-float/2addr v0, v2
    float-to-int v0, v0
    int-to-float v2, v0
  .line 258
    iget-object v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->box:Landroid/graphics/RectF;
    iget v0, v0, Landroid/graphics/RectF;->right:F
    iget-object v3, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->box:Landroid/graphics/RectF;
    invoke-virtual { v3 }, Landroid/graphics/RectF;->width()F
    move-result v3
    const v5, 1084647014
    div-float/2addr v3, v5
    sub-float/2addr v0, v3
    float-to-int v0, v0
    int-to-float v3, v0
  .line 259
    iget-object v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->box:Landroid/graphics/RectF;
    iget v0, v0, Landroid/graphics/RectF;->bottom:F
    iget-object v5, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->box:Landroid/graphics/RectF;
    invoke-virtual { v5 }, Landroid/graphics/RectF;->height()F
    move-result v5
    const/high16 v6, 0x41000000
    div-float/2addr v5, v6
    sub-float/2addr v0, v5
    float-to-int v0, v0
    int-to-float v5, v0
  .line 260
    iget-object v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->bolt:Landroid/graphics/Path;
    invoke-virtual { v0 }, Landroid/graphics/Path;->reset()V
  .line 261
    iget-object v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->bolt:Landroid/graphics/Path;
    sget-object v6, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->BOLT:[F
    aget v4, v6, v4
    div-float/2addr v4, v12
    sub-float v6, v3, v1
    mul-float/2addr v4, v6
    add-float/2addr v4, v1
    sget-object v6, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->BOLT:[F
    aget v6, v6, v7
    const v8, 1143980032
    div-float/2addr v6, v8
    sub-float v8, v5, v2
    mul-float/2addr v6, v8
    add-float/2addr v6, v2
    invoke-virtual { v0, v4, v6 }, Landroid/graphics/Path;->moveTo(FF)V
  .line 262
    const/4 v0, 2
  :L6
    sget-object v4, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->BOLT:[F
    array-length v4, v4
    if-ge v0, v4, :L12
  .line 263
    iget-object v4, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->bolt:Landroid/graphics/Path;
    sget-object v6, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->BOLT:[F
    aget v6, v6, v0
    div-float/2addr v6, v12
    sub-float v8, v3, v1
    mul-float/2addr v6, v8
    add-float/2addr v6, v1
    sget-object v8, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->BOLT:[F
    add-int/lit8 v9, v0, 1
    aget v8, v8, v9
    const v9, 1143980032
    div-float/2addr v8, v9
    sub-float v9, v5, v2
    mul-float/2addr v8, v9
    add-float/2addr v8, v2
    invoke-virtual { v4, v6, v8 }, Landroid/graphics/Path;->lineTo(FF)V
  .line 262
    add-int/lit8 v0, v0, 2
    goto :L6
  :L7
    move v8, v4
  .line 247
    goto/16 :L0
  :L8
  .line 248
    iget v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->level:I
    move v6, v0
    goto/16 :L2
  :L9
  .line 252
    iget v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->level:I
    const/16 v2, 15
    if-gt v0, v2, :L10
    const v0, -52480
    goto/16 :L3
  :L10
    const/4 v0, -1
    goto/16 :L3
  :L11
    move v0, v4
  .line 254
    goto/16 :L5
  :L12
  .line 265
    iget-object v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->bolt:Landroid/graphics/Path;
    invoke-virtual { v0 }, Landroid/graphics/Path;->close()V
  .line 266
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0, v7 }, Landroid/graphics/Paint;-><init>(I)V
  .line 267
    const/high16 v1, 0xb2000000
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 268
    iget-object v1, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->bolt:Landroid/graphics/Path;
    invoke-virtual { p1, v1, v0 }, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V
  :L13
  .line 270
    return-void
.end method

.method private label()Ljava/lang/String;
  .registers 3
  .prologue
  .line 273
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    iget v1, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->level:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "%"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method apply()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L14
  .registers 11
  .prologue
    const/16 v5, 8
    const/4 v4, 1
    const/4 v3, 0
  .line 210
    const-string v1, "classic"
  .line 211
    const/4 v0, 0
  :L0
  .line 213
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-static { v2 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
  .line 214
    const-string v2, "battery_style"
    const-string v6, "classic"
    invoke-interface { v0, v2, v6 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
  :L1
    move-result-object v1
  :L2
  .line 218
    iput-object v1, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->style:Ljava/lang/String;
  .line 219
    const-string v2, "circular"
    invoke-virtual { v2, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v6
  .line 220
    const-string v2, "percent"
    invoke-virtual { v2, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v7
  .line 223
    if-eqz v0, :L5
  .line 224
    const-string v2, "classic_percent"
    invoke-virtual { v2, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :L3
    if-eqz v7, :L10
  :L3
    move v2, v4
  :L4
  .line 225
    invoke-interface { v0 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
  .line 226
    const-string v8, "battery_text"
    const-string v9, "classic_percent"
    invoke-virtual { v9, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    invoke-interface { v0, v8, v1 }, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
  .line 227
    const-string v1, "battery_text_side"
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
  .line 228
    const-string v1, "battery_text_100"
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
  .line 229
    invoke-interface { v0 }, Landroid/content/SharedPreferences$Editor;->apply()V
  :L5
  .line 232
    if-nez v6, :L6
    if-eqz v7, :L11
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->themeText:Z
    if-nez v0, :L11
  :L6
  .line 233
    iget-object v1, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->nat:Landroid/view/View;
    if-nez v6, :L7
    if-eqz v7, :L12
  :L7
    move v0, v5
  :L8
    invoke-virtual { v1, v0 }, Landroid/view/View;->setVisibility(I)V
  .line 234
    if-eqz v4, :L13
  :L9
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->setVisibility(I)V
  .line 235
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->requestLayout()V
  .line 236
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->invalidate()V
  .line 237
    return-void
  :L10
    move v2, v3
  .line 224
    goto :L4
  :L11
    move v4, v3
  .line 232
    goto :L6
  :L12
    move v0, v3
  .line 233
    goto :L8
  :L13
    move v3, v5
  .line 234
    goto :L9
  :L14
  .line 215
    move-exception v2
    goto :L2
.end method

.method protected onAttachedToWindow()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 5
  .prologue
  .line 169
    invoke-super { p0 }, Landroid/view/View;->onAttachedToWindow()V
  :L0
  .line 171
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->prefs:Landroid/content/SharedPreferences;
  .line 172
    iget-object v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->prefs:Landroid/content/SharedPreferences;
    invoke-interface { v0, p0 }, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V
  :L1
  .line 176
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->getContext()Landroid/content/Context;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->rx:Landroid/content/BroadcastReceiver;
    new-instance v2, Landroid/content/IntentFilter;
    const-string v3, "android.intent.action.BATTERY_CHANGED"
    invoke-direct { v2, v3 }, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, v1, v2 }, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    move-result-object v0
  .line 177
    if-eqz v0, :L2
  .line 178
    iget-object v1, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->rx:Landroid/content/BroadcastReceiver;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-virtual { v1, v2, v0 }, Landroid/content/BroadcastReceiver;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
  :L2
  .line 180
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->apply()V
  .line 181
    return-void
  :L3
  .line 173
    move-exception v0
  .line 174
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->prefs:Landroid/content/SharedPreferences;
    goto :L1
.end method

.method protected onDetachedFromWindow()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 3
  .prologue
  .line 185
    invoke-super { p0 }, Landroid/view/View;->onDetachedFromWindow()V
  .line 186
    iget-object v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->tick:Ljava/lang/Runnable;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->removeCallbacks(Ljava/lang/Runnable;)Z
  :L0
  .line 188
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->getContext()Landroid/content/Context;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->rx:Landroid/content/BroadcastReceiver;
    invoke-virtual { v0, v1 }, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
  :L1
  .line 192
    iget-object v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->prefs:Landroid/content/SharedPreferences;
    if-eqz v0, :L2
  .line 193
    iget-object v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->prefs:Landroid/content/SharedPreferences;
    invoke-interface { v0, p0 }, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V
  :L2
  .line 195
    return-void
  :L3
  .line 189
    move-exception v0
    goto :L1
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
  .registers 15
  .prologue
    const/4 v2, 1
    const v0, -48060
    const v1, -5592406
    const/4 v4, 0
    const/high16 v12, 0x40000000
  .line 315
    const-string v3, "percent"
    iget-object v5, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->style:Ljava/lang/String;
    invoke-virtual { v3, v5 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L3
  .line 316
    iget-object v1, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->text:Landroid/graphics/Paint;
    iget v2, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->level:I
    const/16 v3, 15
    if-ge v2, v3, :L2
    iget v2, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->status:I
    const/4 v3, 2
    if-eq v2, v3, :L2
  :L0
    invoke-virtual { v1, v0 }, Landroid/graphics/Paint;->setColor(I)V
  .line 317
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->label()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->getWidth()I
    move-result v1
    int-to-float v1, v1
    div-float/2addr v1, v12
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->getHeight()I
    move-result v2
    int-to-float v2, v2
    div-float/2addr v2, v12
    iget-object v3, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->text:Landroid/graphics/Paint;
    invoke-virtual { v3 }, Landroid/graphics/Paint;->descent()F
    move-result v3
    iget-object v4, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->text:Landroid/graphics/Paint;
    invoke-virtual { v4 }, Landroid/graphics/Paint;->ascent()F
    move-result v4
    add-float/2addr v3, v4
    div-float/2addr v3, v12
    sub-float/2addr v2, v3
    iget-object v3, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->text:Landroid/graphics/Paint;
    invoke-virtual { p1, v0, v1, v2, v3 }, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V
  :L1
  .line 337
    return-void
  :L2
  .line 316
    const/4 v0, -1
    goto :L0
  :L3
  .line 320
    iget-boolean v3, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->cm11:Z
    if-eqz v3, :L4
  .line 321
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->drawCm11(Landroid/graphics/Canvas;)V
    goto :L1
  :L4
  .line 324
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->circleSize()I
    move-result v3
  .line 325
    int-to-float v5, v3
    const/high16 v6, 0x40d00000
    div-float v8, v5, v6
  .line 326
    const/high16 v5, 0x40800000
    iget v6, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->d:F
    mul-float/2addr v5, v6
  .line 327
    iget-object v6, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->box:Landroid/graphics/RectF;
    div-float v7, v8, v12
    add-float/2addr v7, v5
    div-float v9, v8, v12
    int-to-float v10, v3
    div-float v11, v8, v12
    sub-float/2addr v10, v11
    add-float/2addr v5, v10
    int-to-float v3, v3
    div-float v10, v8, v12
    sub-float/2addr v3, v10
    invoke-virtual { v6, v7, v9, v5, v3 }, Landroid/graphics/RectF;->set(FFFF)V
  .line 328
    iget v3, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->status:I
    if-ne v3, v2, :L10
    move v3, v2
  :L5
  .line 329
    if-nez v3, :L6
    iget v2, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->status:I
    const/4 v5, 5
    if-ne v2, v5, :L11
  :L6
    const/16 v2, 100
    move v7, v2
  :L7
  .line 330
    if-eqz v3, :L12
    move v6, v1
  :L8
  .line 331
    iget-object v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->ring:Landroid/graphics/Paint;
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 332
    iget-object v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->ring:Landroid/graphics/Paint;
    const/high16 v1, 0x40600000
    div-float v1, v8, v1
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setStrokeWidth(F)V
  .line 333
    iget-object v1, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->box:Landroid/graphics/RectF;
    const/high16 v2, 0x43870000
    const/high16 v3, 0x43b40000
    iget-object v5, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->ring:Landroid/graphics/Paint;
    move-object v0, p1
    invoke-virtual/range { v0 .. v5 }, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V
  .line 334
    iget-object v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->ring:Landroid/graphics/Paint;
    invoke-virtual { v0, v6 }, Landroid/graphics/Paint;->setColor(I)V
  .line 335
    iget-object v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->ring:Landroid/graphics/Paint;
    invoke-virtual { v0, v8 }, Landroid/graphics/Paint;->setStrokeWidth(F)V
  .line 336
    iget-object v1, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->box:Landroid/graphics/RectF;
    iget v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->status:I
    const/4 v2, 2
    if-ne v0, v2, :L14
    iget v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->offset:I
  :L9
    add-int/lit16 v0, v0, 270
    int-to-float v2, v0
    const v0, 1080452710
    int-to-float v3, v7
    mul-float/2addr v3, v0
    iget-object v5, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->ring:Landroid/graphics/Paint;
    move-object v0, p1
    invoke-virtual/range { v0 .. v5 }, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V
    goto :L1
  :L10
    move v3, v4
  .line 328
    goto :L5
  :L11
  .line 329
    iget v2, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->level:I
    move v7, v2
    goto :L7
  :L12
  .line 330
    const/16 v2, 15
    if-ge v7, v2, :L13
    move v6, v0
    goto :L8
  :L13
    const v0, -16737844
    move v6, v0
    goto :L8
  :L14
    move v0, v4
  .line 336
    goto :L9
.end method

.method protected onMeasure(II)V
  .registers 6
  .prologue
    const/high16 v2, 0x40800000
  .line 306
    const-string v0, "percent"
    iget-object v1, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->style:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L1
  .line 307
    iget-object v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->text:Landroid/graphics/Paint;
    const-string v1, "100%"
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F
    move-result v0
    iget v1, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->d:F
    mul-float/2addr v1, v2
    add-float/2addr v0, v1
    float-to-int v0, v0
    const/high16 v1, 0x41800000
    iget v2, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->d:F
    mul-float/2addr v1, v2
    float-to-int v1, v1
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->setMeasuredDimension(II)V
  :L0
  .line 311
    return-void
  :L1
  .line 309
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->circleSize()I
    move-result v0
    iget v1, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->d:F
    mul-float/2addr v1, v2
    float-to-int v1, v1
    add-int/2addr v0, v1
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->circleSize()I
    move-result v1
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->setMeasuredDimension(II)V
    goto :L0
.end method

.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
  .registers 4
  .prologue
  .line 199
    const-string v0, "battery_style"
    invoke-virtual { v0, p2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
  .line 200
    new-instance v0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView$3;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView$3;-><init>(Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;)V
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->post(Ljava/lang/Runnable;)Z
  :L0
  .line 207
    return-void
.end method
