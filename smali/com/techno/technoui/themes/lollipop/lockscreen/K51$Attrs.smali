.class public final Lcom/techno/technoui/themes/lollipop/lockscreen/K51$Attrs;
.super Ljava/lang/Object;
.source "K51.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/lockscreen/K51;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = "Attrs"
.end annotation

.field final a:Landroid/content/res/TypedArray;

.field final ix:[I

.method varargs constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;[Ljava/lang/String;)V
  .registers 12
  .prologue
    const/4 v1, 0
  .line 71
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 72
    array-length v0, p3
    new-array v2, v0, [I
  .line 73
    array-length v0, p3
    new-array v3, v0, [I
    move v0, v1
  :L0
  .line 74
    array-length v4, p3
    if-ge v0, v4, :L1
  .line 75
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v4
    aget-object v5, p3, v0
    const-string v6, "attr"
    invoke-virtual { p1 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v7
    invoke-virtual { v4, v5, v6, v7 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v4
    aput v4, v2, v0
  .line 76
    aget v4, v2, v0
    aput v4, v3, v0
  .line 74
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
  .line 78
    invoke-static { v3 }, Ljava/util/Arrays;->sort([I)V
  .line 79
    array-length v0, p3
    new-array v0, v0, [I
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/K51$Attrs;->ix:[I
  :L2
  .line 80
    array-length v0, p3
    if-ge v1, v0, :L3
  .line 81
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/K51$Attrs;->ix:[I
    aget v4, v2, v1
    invoke-static { v3, v4 }, Ljava/util/Arrays;->binarySearch([II)I
    move-result v4
    aput v4, v0, v1
  .line 80
    add-int/lit8 v1, v1, 1
    goto :L2
  :L3
  .line 83
    invoke-virtual { p1, p2, v3 }, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/K51$Attrs;->a:Landroid/content/res/TypedArray;
  .line 84
    return-void
.end method
