.class public final Lcom/techno/technoui/themes/honeycomb/H32R;
.super Ljava/lang/Object;
.source "H32R.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/honeycomb/H32R$Clock;
  }
.end annotation

.method private constructor <init>()V
  .registers 1
  .prologue
  .line 13
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 14
    return-void
.end method

.method static barParams(Landroid/content/Context;)Landroid/view/WindowManager$LayoutParams;
  .registers 7
  .prologue
  .line 52
    new-instance v0, Landroid/view/WindowManager$LayoutParams;
    const/4 v1, -1
    const/high16 v2, 0x42400000
    invoke-static { p0, v2 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v2
    const/16 v3, 2032
    const v4, 16778024
    const/4 v5, -3
    invoke-direct/range { v0 .. v5 }, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V
  .line 53
    const/16 v1, 80
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I
  .line 54
    const-string v1, "H32SystemBar"
    invoke-virtual { v0, v1 }, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V
  .line 55
    return-object v0
.end method

.method public static d(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
  .catch Ljava/lang/Throwable; { :L1 .. :L2 } :L3
  .registers 5
  .prologue
    const/4 v0, 0
  .line 21
    invoke-static { p0, p1 }, Lcom/techno/technoui/themes/honeycomb/H32R;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v1
  .line 23
    if-nez v1, :L1
  :L0
  .line 25
    return-object v0
  :L1
  .line 23
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    invoke-virtual { v2, v1 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
  :L2
    move-result-object v0
    goto :L0
  :L3
  .line 24
    move-exception v1
    goto :L0
.end method

.method public static dp(Landroid/content/Context;F)I
  .registers 3
  .prologue
  .line 30
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr v0, p1
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
    return v0
.end method

.method static face(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Typeface;
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 3
  :L0
  .prologue
  .line 45
    invoke-virtual { p0 }, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;
    move-result-object v0
    invoke-static { v0, p1 }, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;
  :L1
    move-result-object v0
  :L2
  .line 47
    return-object v0
  :L3
  .line 46
    move-exception v0
  .line 47
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;
    goto :L2
.end method

.method static id(Landroid/content/Context;Ljava/lang/String;)I
  .registers 6
  .prologue
  .line 17
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "h32_"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const-string v2, "drawable"
    invoke-virtual { p0 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v0, v1, v2, v3 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    return v0
.end method

.method public static k(Landroid/content/Context;)F
  .registers 4
  .prologue
  .line 35
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I
    int-to-float v0, v0
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v1
    iget v1, v1, Landroid/util/DisplayMetrics;->density:F
    div-float/2addr v0, v1
  .line 36
    const/high16 v1, 0x3f800000
    const/high16 v2, 0x44200000
    div-float/2addr v0, v2
    invoke-static { v1, v0 }, Ljava/lang/Math;->min(FF)F
    move-result v0
    return v0
.end method

.method public static kdp(Landroid/content/Context;F)I
  .registers 4
  .prologue
  .line 40
    invoke-static { p0 }, Lcom/techno/technoui/themes/honeycomb/H32R;->k(Landroid/content/Context;)F
    move-result v0
    mul-float/2addr v0, p1
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v1
    iget v1, v1, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr v0, v1
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
    return v0
.end method

.method static spacer(Landroid/content/Context;I)Landroid/view/View;
  .registers 5
  .prologue
  .line 131
    new-instance v0, Landroid/view/View;
    invoke-direct { v0, p0 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
  .line 132
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v2, 1
    invoke-direct { v1, p1, v2 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v1 }, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 133
    return-object v0
.end method
