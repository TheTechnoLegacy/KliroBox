.class public Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$TileAdapter;
.super Landroid/widget/ArrayAdapter;
.source "QsSettingsActivity.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "TileAdapter"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Landroid/widget/ArrayAdapter",
    "<",
    "Ljava/lang/String;",
    ">;"
  }
.end annotation

.field private final ids:[I

.field private final titles:[Ljava/lang/String;

.method public constructor <init>(Landroid/content/Context;)V
  .registers 7
  .prologue
    const/16 v2, 26
    const/4 v1, 0
  .line 285
    const v0, 17367043
    invoke-direct { p0, p1, v0 }, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I)V
  .line 281
    new-array v0, v2, [I
    iput-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$TileAdapter;->ids:[I
  .line 282
    new-array v0, v2, [Ljava/lang/String;
    iput-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$TileAdapter;->titles:[Ljava/lang/String;
  .line 286
    new-array v2, v2, [Ljava/lang/Integer;
    move v0, v1
  :L0
  .line 287
    array-length v3, v2
    if-ge v0, v3, :L1
  .line 288
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    aput-object v3, v2, v0
  .line 287
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
  .line 290
    invoke-static { }, Ljava/text/Collator;->getInstance()Ljava/text/Collator;
    move-result-object v0
  .line 291
    const/4 v3, 1
    invoke-virtual { v0, v3 }, Ljava/text/Collator;->setDecomposition(I)V
  .line 292
    invoke-virtual { v0, v1 }, Ljava/text/Collator;->setStrength(I)V
  .line 293
    new-instance v3, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$TileAdapter$1;
    invoke-direct { v3, p0, v0 }, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$TileAdapter$1;-><init>(Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$TileAdapter;Ljava/text/Collator;)V
    invoke-static { v2, v3 }, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V
  :L2
  .line 298
    array-length v0, v2
    if-ge v1, v0, :L3
  .line 299
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$TileAdapter;->ids:[I
    aget-object v3, v2, v1
    invoke-virtual { v3 }, Ljava/lang/Integer;->intValue()I
    move-result v3
    aput v3, v0, v1
  .line 300
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$TileAdapter;->titles:[Ljava/lang/String;
    sget-object v3, Lcom/techno/technoui/themes/common/quicksettings/QsCfg;->NAMES:[Ljava/lang/String;
    aget-object v4, v2, v1
    invoke-virtual { v4 }, Ljava/lang/Integer;->intValue()I
    move-result v4
    aget-object v3, v3, v4
    aput-object v3, v0, v1
  .line 298
    add-int/lit8 v1, v1, 1
    goto :L2
  :L3
  .line 302
    return-void
.end method

.method public getCount()I
  .registers 2
  .prologue
  .line 313
    const/16 v0, 26
    return v0
.end method

.method public bridge synthetic getItem(I)Ljava/lang/Object;
  .registers 3
  .prologue
  .line 280
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$TileAdapter;->getItem(I)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public getItem(I)Ljava/lang/String;
  .registers 3
  .prologue
  .line 318
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$TileAdapter;->titles:[Ljava/lang/String;
    aget-object v0, v0, p1
    return-object v0
.end method

.method public getTileId(I)I
  .registers 3
  .prologue
  .line 322
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$TileAdapter;->ids:[I
    aget v0, v0, p1
    return v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
  .registers 6
  .prologue
  .line 306
    invoke-super { p0, p1, p2, p3 }, Landroid/widget/ArrayAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    move-result-object v0
  .line 307
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$TileAdapter;->isEnabled(I)Z
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/view/View;->setEnabled(Z)V
  .line 308
    return-object v0
.end method

.method public isEnabled(I)Z
  .registers 8
  .prologue
    const/4 v0, 0
  .line 327
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$TileAdapter;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-static { v1 }, Lcom/techno/technoui/themes/common/quicksettings/QsCfg;->ids(Landroid/content/Context;)[I
    move-result-object v2
    array-length v3, v2
    move v1, v0
  :L0
    if-ge v1, v3, :L3
    aget v4, v2, v1
  .line 328
    iget-object v5, p0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$TileAdapter;->ids:[I
    aget v5, v5, p1
    if-ne v4, v5, :L2
  :L1
  .line 332
    return v0
  :L2
  .line 327
    add-int/lit8 v1, v1, 1
    goto :L0
  :L3
  .line 332
    const/4 v0, 1
    goto :L1
.end method
