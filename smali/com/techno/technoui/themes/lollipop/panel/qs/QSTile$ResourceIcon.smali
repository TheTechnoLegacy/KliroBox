.class public Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$ResourceIcon;
.super Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Icon;
.source "QSTile.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "ResourceIcon"
.end annotation

.field private final static ICONS:Landroid/util/SparseArray;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroid/util/SparseArray",
      "<",
      "Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Icon;",
      ">;"
    }
  .end annotation
.end field

.field private final mResId:I

.method static constructor <clinit>()V
  .registers 1
  .prologue
  .line 307
    new-instance v0, Landroid/util/SparseArray;
    invoke-direct { v0 }, Landroid/util/SparseArray;-><init>()V
    sput-object v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$ResourceIcon;->ICONS:Landroid/util/SparseArray;
    return-void
.end method

.method private constructor <init>(I)V
  .registers 2
  .prologue
  .line 311
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Icon;-><init>()V
  .line 312
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$ResourceIcon;->mResId:I
  .line 313
    return-void
.end method

.method synthetic constructor <init>(ILcom/techno/technoui/themes/lollipop/panel/qs/QSTile$1;)V
  .registers 3
  .prologue
  .line 306
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$ResourceIcon;-><init>(I)V
    return-void
.end method

.method public static get(I)Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Icon;
  .registers 3
  .prologue
  .line 316
    sget-object v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$ResourceIcon;->ICONS:Landroid/util/SparseArray;
    invoke-virtual { v0, p0 }, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Icon;
  .line 317
    if-nez v0, :L0
  .line 318
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$ResourceIcon;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$ResourceIcon;-><init>(I)V
  .line 319
    sget-object v1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$ResourceIcon;->ICONS:Landroid/util/SparseArray;
    invoke-virtual { v1, p0, v0 }, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V
  :L0
  .line 321
    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
  .registers 4
  .prologue
  .line 331
    instance-of v0, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$ResourceIcon;
    if-eqz v0, :L1
    check-cast p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$ResourceIcon;
    iget v0, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$ResourceIcon;->mResId:I
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$ResourceIcon;->mResId:I
    if-ne v0, v1, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method public getDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
  .registers 3
  .prologue
  .line 326
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$ResourceIcon;->mResId:I
    invoke-virtual { p1, v0 }, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    return-object v0
.end method

.method public toString()Ljava/lang/String;
  .registers 5
  .prologue
  .line 336
    const-string v0, "ResourceIcon[resId=0x%08x]"
    const/4 v1, 1
    new-array v1, v1, [Ljava/lang/Object;
    const/4 v2, 0
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$ResourceIcon;->mResId:I
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    aput-object v3, v1, v2
    invoke-static { v0, v1 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
