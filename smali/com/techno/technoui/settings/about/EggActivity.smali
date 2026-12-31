.class public Lcom/techno/technoui/settings/about/EggActivity;
.super Landroid/app/Activity;
.source "EggActivity.java"

.field hue:F

.field mContent:Landroid/widget/ImageView;

.field mToast:Landroid/widget/Toast;

.field final rnd:Ljava/util/Random;

.method public constructor <init>()V
  .registers 2
  .prologue
  .line 19
    invoke-direct { p0 }, Landroid/app/Activity;-><init>()V
  .line 22
    new-instance v0, Ljava/util/Random;
    invoke-direct { v0 }, Ljava/util/Random;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/settings/about/EggActivity;->rnd:Ljava/util/Random;
    return-void
.end method

.method static hueFilter(F)Landroid/graphics/ColorMatrixColorFilter;
  .registers 12
  .prologue
    const/high16 v10, 0x3f800000
    const/4 v9, 0
  .line 64
    float-to-double v0, p0
    invoke-static { v0, v1 }, Ljava/lang/Math;->toRadians(D)D
    move-result-wide v0
  .line 65
    invoke-static { v0, v1 }, Ljava/lang/Math;->cos(D)D
    move-result-wide v2
    double-to-float v2, v2
    invoke-static { v0, v1 }, Ljava/lang/Math;->sin(D)D
    move-result-wide v0
    double-to-float v0, v0
  .line 66
    const v1, 1046092972
    const v3, 1060571709
    const v4, 1033073852
  .line 67
    const/16 v5, 20
    new-array v5, v5, [F
    const/4 v6, 0
    sub-float v7, v10, v1
    mul-float/2addr v7, v2
    add-float/2addr v7, v1
    neg-float v8, v1
    mul-float/2addr v8, v0
    add-float/2addr v7, v8
    aput v7, v5, v6
    const/4 v6, 1
    neg-float v7, v3
    mul-float/2addr v7, v2
    add-float/2addr v7, v3
    neg-float v8, v3
    mul-float/2addr v8, v0
    add-float/2addr v7, v8
    aput v7, v5, v6
    const/4 v6, 2
    neg-float v7, v4
    mul-float/2addr v7, v2
    add-float/2addr v7, v4
    sub-float v8, v10, v4
    mul-float/2addr v8, v0
    add-float/2addr v7, v8
    aput v7, v5, v6
    const/4 v6, 3
    aput v9, v5, v6
    const/4 v6, 4
    aput v9, v5, v6
    const/4 v6, 5
    neg-float v7, v1
    mul-float/2addr v7, v2
    add-float/2addr v7, v1
    const v8, 1041395352
    mul-float/2addr v8, v0
    add-float/2addr v7, v8
    aput v7, v5, v6
    const/4 v6, 6
    sub-float v7, v10, v3
    mul-float/2addr v7, v2
    add-float/2addr v7, v3
    const v8, 1041194025
    mul-float/2addr v8, v0
    add-float/2addr v7, v8
    aput v7, v5, v6
    const/4 v6, 7
    neg-float v7, v4
    mul-float/2addr v7, v2
    add-float/2addr v7, v4
    const v8, -1097800352
    mul-float/2addr v8, v0
    add-float/2addr v7, v8
    aput v7, v5, v6
    const/16 v6, 8
    aput v9, v5, v6
    const/16 v6, 9
    aput v9, v5, v6
    const/16 v6, 10
    neg-float v7, v1
    mul-float/2addr v7, v2
    add-float/2addr v7, v1
    sub-float v1, v10, v1
    neg-float v1, v1
    mul-float/2addr v1, v0
    add-float/2addr v1, v7
    aput v1, v5, v6
    const/16 v1, 11
    neg-float v6, v3
    mul-float/2addr v6, v2
    add-float/2addr v6, v3
    mul-float/2addr v3, v0
    add-float/2addr v3, v6
    aput v3, v5, v1
    const/16 v1, 12
    sub-float v3, v10, v4
    mul-float/2addr v2, v3
    add-float/2addr v2, v4
    mul-float/2addr v0, v4
    add-float/2addr v0, v2
    aput v0, v5, v1
    const/16 v0, 13
    aput v9, v5, v0
    const/16 v0, 14
    aput v9, v5, v0
    const/16 v0, 15
    aput v9, v5, v0
    const/16 v0, 16
    aput v9, v5, v0
    const/16 v0, 17
    aput v9, v5, v0
    const/16 v0, 18
    aput v10, v5, v0
    const/16 v0, 19
    aput v9, v5, v0
  .line 72
    new-instance v0, Landroid/graphics/ColorMatrixColorFilter;
    new-instance v1, Landroid/graphics/ColorMatrix;
    invoke-direct { v1, v5 }, Landroid/graphics/ColorMatrix;-><init>([F)V
    invoke-direct { v0, v1 }, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V
    return-object v0
.end method

.method private makeView()Landroid/view/View;
  .registers 13
  .prologue
    const/high16 v11, 0x40800000
    const/high16 v10, 0x40000000
    const/4 v9, 0
    const/4 v7, 1
    const/4 v6, -2
  .line 26
    new-instance v0, Landroid/util/DisplayMetrics;
    invoke-direct { v0 }, Landroid/util/DisplayMetrics;-><init>()V
  .line 27
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/about/EggActivity;->getWindowManager()Landroid/view/WindowManager;
    move-result-object v1
    invoke-interface { v1 }, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;
    move-result-object v1
    invoke-virtual { v1, v0 }, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V
  .line 29
    new-instance v1, Landroid/widget/LinearLayout;
    invoke-direct { v1, p0 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 30
    invoke-virtual { v1, v7 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 31
    new-instance v2, Landroid/view/ViewGroup$LayoutParams;
    invoke-direct { v2, v6, v6 }, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v2 }, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 32
    const/high16 v2, 0x41000000
    iget v3, v0, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr v2, v3
    float-to-int v2, v2
  .line 33
    invoke-virtual { v1, v2, v2, v2, v2 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 35
    const-string v2, "sans-serif-light"
    const/4 v3, 0
    invoke-static { v2, v3 }, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;
    move-result-object v2
  .line 36
    const-string v3, "sans-serif"
    invoke-static { v3, v7 }, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;
    move-result-object v3
  .line 38
    const/high16 v4, 0x41600000
    iget v5, v0, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr v4, v5
  .line 39
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v5, v6, v6 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 41
    iput v7, v5, Landroid/widget/LinearLayout$LayoutParams;->gravity:I
  .line 42
    const/high16 v6, 0xc0800000
    iget v7, v0, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr v6, v7
    float-to-int v6, v6
    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I
  .line 44
    new-instance v6, Landroid/widget/TextView;
    invoke-direct { v6, p0 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 45
    if-eqz v2, :L0
    invoke-virtual { v6, v2 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
  :L0
  .line 46
    const/high16 v2, 0x3fa00000
    mul-float/2addr v2, v4
    invoke-virtual { v6, v2 }, Landroid/widget/TextView;->setTextSize(F)V
  .line 47
    const/4 v2, -1
    invoke-virtual { v6, v2 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 48
    iget v2, v0, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr v2, v11
    iget v7, v0, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr v7, v10
    const/high16 v8, 0x66000000
    invoke-virtual { v6, v2, v9, v7, v8 }, Landroid/widget/TextView;->setShadowLayer(FFFI)V
  .line 49
    const-string v2, "KliroBox 2.0"
    invoke-virtual { v6, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 50
    invoke-virtual { v1, v6, v5 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 52
    new-instance v2, Landroid/widget/TextView;
    invoke-direct { v2, p0 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 53
    if-eqz v3, :L1
    invoke-virtual { v2, v3 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
  :L1
  .line 54
    invoke-virtual { v2, v4 }, Landroid/widget/TextView;->setTextSize(F)V
  .line 55
    const/4 v3, -1
    invoke-virtual { v2, v3 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 56
    iget v3, v0, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr v3, v11
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr v0, v10
    const/high16 v4, 0x66000000
    invoke-virtual { v2, v3, v9, v0, v4 }, Landroid/widget/TextView;->setShadowLayer(FFFI)V
  .line 57
    const-string v0, "Banana Bread"
    invoke-virtual { v2, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 58
    invoke-virtual { v1, v2, v5 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 60
    return-object v1
.end method

.method protected onCreate(Landroid/os/Bundle;)V
  .registers 8
  .prologue
  .line 77
    invoke-super { p0, p1 }, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V
  .line 79
    const-string v0, ""
    const/4 v1, 1
    invoke-static { p0, v0, v1 }, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/settings/about/EggActivity;->mToast:Landroid/widget/Toast;
  .line 80
    iget-object v0, p0, Lcom/techno/technoui/settings/about/EggActivity;->mToast:Landroid/widget/Toast;
    invoke-direct { p0 }, Lcom/techno/technoui/settings/about/EggActivity;->makeView()Landroid/view/View;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/Toast;->setView(Landroid/view/View;)V
  .line 82
    new-instance v0, Landroid/util/DisplayMetrics;
    invoke-direct { v0 }, Landroid/util/DisplayMetrics;-><init>()V
  .line 83
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/about/EggActivity;->getWindowManager()Landroid/view/WindowManager;
    move-result-object v1
    invoke-interface { v1 }, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;
    move-result-object v1
    invoke-virtual { v1, v0 }, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V
  .line 85
    new-instance v1, Landroid/widget/ImageView;
    invoke-direct { v1, p0 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/settings/about/EggActivity;->mContent:Landroid/widget/ImageView;
  .line 86
    iget-object v1, p0, Lcom/techno/technoui/settings/about/EggActivity;->mContent:Landroid/widget/ImageView;
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/about/EggActivity;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    const-string v3, "ic_launcher"
    const-string v4, "drawable"
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/about/EggActivity;->getPackageName()Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v2, v3, v4, v5 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
    invoke-virtual { v1, v2 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 87
    iget-object v1, p0, Lcom/techno/technoui/settings/about/EggActivity;->mContent:Landroid/widget/ImageView;
    sget-object v2, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v1, v2 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 88
    const/high16 v1, 0x42000000
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr v0, v1
    float-to-int v0, v0
  .line 89
    iget-object v1, p0, Lcom/techno/technoui/settings/about/EggActivity;->mContent:Landroid/widget/ImageView;
    invoke-virtual { v1, v0, v0, v0, v0 }, Landroid/widget/ImageView;->setPadding(IIII)V
  .line 90
    iget-object v0, p0, Lcom/techno/technoui/settings/about/EggActivity;->rnd:Ljava/util/Random;
    invoke-virtual { v0 }, Ljava/util/Random;->nextFloat()F
    move-result v0
    const/high16 v1, 0x43b40000
    mul-float/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/settings/about/EggActivity;->hue:F
  .line 91
    iget-object v0, p0, Lcom/techno/technoui/settings/about/EggActivity;->mContent:Landroid/widget/ImageView;
    iget v1, p0, Lcom/techno/technoui/settings/about/EggActivity;->hue:F
    invoke-static { v1 }, Lcom/techno/technoui/settings/about/EggActivity;->hueFilter(F)Landroid/graphics/ColorMatrixColorFilter;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setColorFilter(Landroid/graphics/ColorFilter;)V
  .line 93
    iget-object v0, p0, Lcom/techno/technoui/settings/about/EggActivity;->mContent:Landroid/widget/ImageView;
    new-instance v1, Lcom/techno/technoui/settings/about/EggActivity$1;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/settings/about/EggActivity$1;-><init>(Lcom/techno/technoui/settings/about/EggActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 105
    iget-object v0, p0, Lcom/techno/technoui/settings/about/EggActivity;->mContent:Landroid/widget/ImageView;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/settings/about/EggActivity;->setContentView(Landroid/view/View;)V
  .line 106
    return-void
.end method
