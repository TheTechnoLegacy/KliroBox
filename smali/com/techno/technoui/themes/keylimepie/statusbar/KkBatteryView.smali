.class public Lcom/techno/technoui/themes/keylimepie/statusbar/KkBatteryView;
.super Landroid/widget/ImageView;
.source "KkBatteryView.java"


# static fields
.field private static final P:[I


# instance fields
.field private mBat:Landroid/graphics/Paint;

.field private mBolt:Landroid/graphics/Paint;

.field private mBtn:Landroid/graphics/RectF;

.field private mClip:Landroid/graphics/RectF;

.field private mFrame:Landroid/graphics/RectF;

.field private mFramePaint:Landroid/graphics/Paint;

.field private mMode:Z

.field private mPath:Landroid/graphics/Path;

.field private mText:Landroid/graphics/Paint;

.field private mWarn:Landroid/graphics/Paint;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/16 v0, 0xe

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/techno/technoui/themes/keylimepie/statusbar/KkBatteryView;->P:[I

    return-void

    :array_0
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

.method public constructor <init>(Landroid/content/Context;)V
    .locals 6

    invoke-direct {p0, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/statusbar/KkBatteryView;->mFrame:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/statusbar/KkBatteryView;->mBtn:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/statusbar/KkBatteryView;->mClip:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/statusbar/KkBatteryView;->mPath:Landroid/graphics/Path;

    const/4 v1, 0x1

    const/4 v2, 0x0

    sget-object v3, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    const v4, 0x99ffffff

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setDither(Z)V

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    new-instance v4, Landroid/graphics/PorterDuffXfermode;

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->DST_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v4, v5}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/statusbar/KkBatteryView;->mFramePaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setDither(Z)V

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/statusbar/KkBatteryView;->mBat:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    const/4 v4, -0x1

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setColor(I)V

    const-string v4, "sans-serif-condensed"

    invoke-static {v4, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    sget-object v5, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/statusbar/KkBatteryView;->mText:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    const v4, -0xcd00

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setColor(I)V

    const-string v4, "sans-serif"

    invoke-static {v4, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/statusbar/KkBatteryView;->mWarn:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    const v4, -0x4e000000

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setColor(I)V

    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/statusbar/KkBatteryView;->mBolt:Landroid/graphics/Paint;

    const/4 v0, 0x0

    invoke-virtual {p0, v1, v0}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

    return-void
.end method

.method private bolt(Landroid/graphics/Canvas;Landroid/graphics/RectF;)V
    .locals 13

    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v0

    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result v1

    iget v2, p2, Landroid/graphics/RectF;->left:F

    const/high16 v3, 0x40900000    # 4.5f

    div-float v3, v0, v3

    add-float/2addr v3, v2

    float-to-int v3, v3

    iget v2, p2, Landroid/graphics/RectF;->top:F

    const/high16 v4, 0x40c00000    # 6.0f

    div-float v4, v1, v4

    add-float/2addr v4, v2

    float-to-int v4, v4

    iget v2, p2, Landroid/graphics/RectF;->right:F

    const/high16 v5, 0x40e00000    # 7.0f

    div-float v5, v0, v5

    sub-float v5, v2, v5

    float-to-int v5, v5

    iget v2, p2, Landroid/graphics/RectF;->bottom:F

    const/high16 v6, 0x41200000    # 10.0f

    div-float v6, v1, v6

    sub-float v6, v2, v6

    float-to-int v6, v6

    sub-int/2addr v5, v3

    int-to-float v5, v5

    sub-int/2addr v6, v4

    int-to-float v6, v6

    int-to-float v3, v3

    int-to-float v4, v4

    sget-object v0, Lcom/techno/technoui/themes/keylimepie/statusbar/KkBatteryView;->P:[I

    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/statusbar/KkBatteryView;->mPath:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    const/4 v2, 0x0

    :goto_0
    const/16 v7, 0xe

    if-ge v2, v7, :cond_1

    aget v7, v0, v2

    add-int/lit8 v8, v2, 0x1

    aget v8, v0, v8

    int-to-float v7, v7

    int-to-float v8, v8

    const/high16 v9, 0x43dd0000    # 442.0f

    div-float/2addr v7, v9

    mul-float/2addr v7, v5

    add-float/2addr v7, v3

    const v9, 0x442fc000    # 703.0f

    div-float/2addr v8, v9

    mul-float/2addr v8, v6

    add-float/2addr v8, v4

    if-nez v2, :cond_0

    invoke-virtual {v1, v7, v8}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_1

    :cond_0
    invoke-virtual {v1, v7, v8}, Landroid/graphics/Path;->lineTo(FF)V

    :goto_1
    add-int/lit8 v2, v2, 0x2

    goto :goto_0

    :cond_1
    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/statusbar/KkBatteryView;->mBolt:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void
.end method

.method private on()Z
    .locals 3

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "battery_text"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 14

    invoke-direct {p0}, Lcom/techno/technoui/themes/keylimepie/statusbar/KkBatteryView;->on()Z

    move-result v1

    iget-boolean v2, p0, Lcom/techno/technoui/themes/keylimepie/statusbar/KkBatteryView;->mMode:Z

    if-eq v1, v2, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    return-void

    :cond_0
    if-nez v1, :cond_1

    invoke-super {p0, p1}, Landroid/widget/ImageView;->onDraw(Landroid/graphics/Canvas;)V

    return-void

    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object v0

    if-nez v0, :cond_2

    return-void

    :cond_2
    const-string v1, "level"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    const-string v2, "scale"

    const/16 v3, 0x64

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    int-to-float v1, v1

    int-to-float v2, v2

    const/high16 v3, 0x42c80000    # 100.0f

    mul-float/2addr v1, v3

    div-float/2addr v1, v2

    float-to-int v1, v1

    const-string v2, "plugged"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v3

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v4

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v5

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v6

    sub-int/2addr v3, v5

    sub-int/2addr v3, v6

    add-int/lit8 v4, v4, -0x2

    int-to-float v3, v3

    int-to-float v4, v4

    int-to-float v5, v5

    iget-object v6, p0, Lcom/techno/technoui/themes/keylimepie/statusbar/KkBatteryView;->mFrame:Landroid/graphics/RectF;

    const/4 v7, 0x0

    invoke-virtual {v6, v7, v7, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    invoke-virtual {v6, v5, v7}, Landroid/graphics/RectF;->offset(FF)V

    const v8, 0x3df5c28f    # 0.12f

    mul-float/2addr v8, v4

    float-to-int v8, v8

    int-to-float v8, v8

    iget-object v9, p0, Lcom/techno/technoui/themes/keylimepie/statusbar/KkBatteryView;->mBtn:Landroid/graphics/RectF;

    iget v10, v6, Landroid/graphics/RectF;->left:F

    const/high16 v11, 0x3e800000    # 0.25f

    mul-float/2addr v11, v3

    add-float/2addr v10, v11

    iget v12, v6, Landroid/graphics/RectF;->top:F

    iget v13, v6, Landroid/graphics/RectF;->right:F

    sub-float/2addr v13, v11

    add-float v11, v12, v8

    const/high16 v0, 0x40a00000    # 5.0f

    add-float/2addr v11, v0

    const v0, 0x3ecccccd    # 0.4f

    add-float/2addr v12, v0

    add-float/2addr v10, v0

    sub-float/2addr v13, v0

    invoke-virtual {v9, v10, v12, v13, v11}, Landroid/graphics/RectF;->set(FFFF)V

    iget v10, v6, Landroid/graphics/RectF;->left:F

    add-float/2addr v10, v0

    iput v10, v6, Landroid/graphics/RectF;->left:F

    iget v10, v6, Landroid/graphics/RectF;->top:F

    add-float/2addr v10, v8

    add-float/2addr v10, v0

    iput v10, v6, Landroid/graphics/RectF;->top:F

    iget v10, v6, Landroid/graphics/RectF;->right:F

    sub-float/2addr v10, v0

    iput v10, v6, Landroid/graphics/RectF;->right:F

    iget v10, v6, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v10, v0

    iput v10, v6, Landroid/graphics/RectF;->bottom:F

    iget-object v10, p0, Lcom/techno/technoui/themes/keylimepie/statusbar/KkBatteryView;->mFramePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v6, v10}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    if-eqz v2, :cond_3

    const/4 v11, -0x1

    goto :goto_0

    :cond_3
    const/16 v10, 0xf

    if-gt v1, v10, :cond_4

    const v11, -0xcd00

    goto :goto_0

    :cond_4
    const/4 v11, -0x1

    :goto_0
    iget-object v10, p0, Lcom/techno/technoui/themes/keylimepie/statusbar/KkBatteryView;->mBat:Landroid/graphics/Paint;

    invoke-virtual {v10, v11}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float v12, v1

    const/high16 v13, 0x42c80000    # 100.0f

    div-float/2addr v12, v13

    const/16 v11, 0x60

    if-lt v1, v11, :cond_5

    const/high16 v12, 0x3f800000    # 1.0f

    goto :goto_1

    :cond_5
    const/4 v11, 0x4

    if-gt v1, v11, :cond_6

    const/4 v12, 0x0

    :cond_6
    :goto_1
    const/high16 v13, 0x3f800000    # 1.0f

    cmpl-float v11, v12, v13

    if-nez v11, :cond_7

    iget-object v10, p0, Lcom/techno/technoui/themes/keylimepie/statusbar/KkBatteryView;->mBat:Landroid/graphics/Paint;

    goto :goto_2

    :cond_7
    iget-object v10, p0, Lcom/techno/technoui/themes/keylimepie/statusbar/KkBatteryView;->mFramePaint:Landroid/graphics/Paint;

    :goto_2
    invoke-virtual {p1, v9, v10}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    iget-object v9, p0, Lcom/techno/technoui/themes/keylimepie/statusbar/KkBatteryView;->mClip:Landroid/graphics/RectF;

    invoke-virtual {v9, v6}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    invoke-virtual {v6}, Landroid/graphics/RectF;->height()F

    move-result v10

    sub-float v11, v13, v12

    mul-float/2addr v10, v11

    iget v11, v9, Landroid/graphics/RectF;->top:F

    add-float/2addr v11, v10

    iput v11, v9, Landroid/graphics/RectF;->top:F

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {p1, v9}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    iget-object v10, p0, Lcom/techno/technoui/themes/keylimepie/statusbar/KkBatteryView;->mBat:Landroid/graphics/Paint;

    invoke-virtual {p1, v6, v10}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    if-eqz v2, :cond_8

    invoke-direct {p0, p1, v6}, Lcom/techno/technoui/themes/keylimepie/statusbar/KkBatteryView;->bolt(Landroid/graphics/Canvas;Landroid/graphics/RectF;)V

    return-void

    :cond_8
    const/4 v0, 0x4

    if-gt v1, v0, :cond_9

    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/statusbar/KkBatteryView;->mWarn:Landroid/graphics/Paint;

    const/high16 v2, 0x3f400000    # 0.75f

    mul-float/2addr v2, v4

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    invoke-virtual {v0}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Paint$FontMetrics;->ascent:F

    neg-float v2, v2

    add-float/2addr v2, v4

    const v7, 0x3ef5c28f    # 0.48f

    mul-float/2addr v2, v7

    const/high16 v7, 0x3f000000    # 0.5f

    mul-float v8, v3, v7

    add-float/2addr v8, v5

    const-string v9, "!"

    invoke-virtual {p1, v9, v8, v2, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void

    :cond_9
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/statusbar/KkBatteryView;->mText:Landroid/graphics/Paint;

    const/high16 v2, 0x3f000000    # 0.5f

    const/16 v7, 0x64

    if-ne v1, v7, :cond_a

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-static {v7}, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v7

    const-string v9, "battery_text_100"

    const/4 v10, 0x0

    invoke-interface {v7, v9, v10}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v7

    if-eqz v7, :cond_b

    const v2, 0x3ec28f5c    # 0.38f

    :cond_a
    mul-float/2addr v2, v4

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    invoke-virtual {v0}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Paint$FontMetrics;->ascent:F

    neg-float v2, v2

    add-float/2addr v2, v4

    const v7, 0x3ef0a3d7    # 0.47f

    mul-float/2addr v2, v7

    const/high16 v7, 0x3f000000    # 0.5f

    mul-float v8, v3, v7

    add-float/2addr v8, v5

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {p1, v9, v8, v2, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const/high16 v10, -0x1000000

    invoke-virtual {v0, v10}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    iget-object v10, p0, Lcom/techno/technoui/themes/keylimepie/statusbar/KkBatteryView;->mClip:Landroid/graphics/RectF;

    invoke-virtual {p1, v10}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    invoke-virtual {p1, v9, v8, v2, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    const/4 v10, -0x1

    invoke-virtual {v0, v10}, Landroid/graphics/Paint;->setColor(I)V

    :cond_b
    return-void
.end method

.method protected onMeasure(II)V
    .locals 5

    invoke-direct {p0}, Lcom/techno/technoui/themes/keylimepie/statusbar/KkBatteryView;->on()Z

    move-result v0

    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/statusbar/KkBatteryView;->mMode:Z

    if-nez v0, :cond_0

    invoke-super {p0, p1, p2}, Landroid/widget/ImageView;->onMeasure(II)V

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x41280000    # 10.5f

    mul-float/2addr v1, v0

    float-to-int v1, v1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v2

    add-int/2addr v1, v2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v2

    add-int/2addr v1, v2

    const/high16 v3, 0x41800000    # 16.0f

    mul-float/2addr v3, v0

    float-to-int v3, v3

    add-int/lit8 v3, v3, 0x2

    invoke-virtual {p0, v1, v3}, Landroid/view/View;->setMeasuredDimension(II)V

    return-void
.end method
