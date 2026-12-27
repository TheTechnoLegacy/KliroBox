.class public final Lcom/techno/technoui/themes/lollipop/L51Res;
.super Ljava/lang/Object;
.source "L51Res.java"

.method private constructor <init>()V
  .registers 1
  .prologue
  .line 8
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 9
    return-void
.end method

.method public static dp(Landroid/content/Context;F)I
  .registers 3
  .prologue
  .line 25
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

.method public static drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
  .catch Ljava/lang/Throwable; { :L1 .. :L2 } :L3
  .registers 5
  .prologue
    const/4 v0, 0
  .line 16
    invoke-static { p0, p1 }, Lcom/techno/technoui/themes/lollipop/L51Res;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v1
  .line 18
    if-nez v1, :L1
  :L0
  .line 20
    return-object v0
  :L1
  .line 18
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    invoke-virtual { v2, v1 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
  :L2
    move-result-object v0
    goto :L0
  :L3
  .line 19
    move-exception v1
    goto :L0
.end method

.method public static id(Landroid/content/Context;Ljava/lang/String;)I
  .registers 6
  .prologue
  .line 12
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "l51_"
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
