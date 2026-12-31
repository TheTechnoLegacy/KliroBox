.class public final Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;
.super Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;
.source "QSTile.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "SignalState"
.end annotation

.field public activityIn:Z

.field public activityOut:Z

.field public connected:Z

.field public enabled:Z

.field public filter:Z

.field public isOverlayIconWide:Z

.field public overlayIconId:I

.method public constructor <init>()V
  .registers 1
  .prologue
  .line 442
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;-><init>()V
    return-void
.end method

.method public copyTo(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;)Z
  .registers 7
  .prologue
    const/4 v3, 1
    const/4 v2, 0
  .line 453
    move-object v0, p1
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;
  .line 454
    iget-boolean v1, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;->enabled:Z
    iget-boolean v4, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;->enabled:Z
    if-ne v1, v4, :L0
    iget-boolean v1, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;->connected:Z
    iget-boolean v4, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;->connected:Z
    if-ne v1, v4, :L0
    iget-boolean v1, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;->activityIn:Z
    iget-boolean v4, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;->activityIn:Z
    if-ne v1, v4, :L0
    iget-boolean v1, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;->activityOut:Z
    iget-boolean v4, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;->activityOut:Z
    if-ne v1, v4, :L0
    iget v1, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;->overlayIconId:I
    iget v4, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;->overlayIconId:I
    if-ne v1, v4, :L0
    iget-boolean v1, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;->isOverlayIconWide:Z
    iget-boolean v4, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;->isOverlayIconWide:Z
    if-eq v1, v4, :L4
  :L0
    move v1, v3
  :L1
  .line 459
    iget-boolean v4, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;->enabled:Z
    iput-boolean v4, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;->enabled:Z
  .line 460
    iget-boolean v4, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;->connected:Z
    iput-boolean v4, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;->connected:Z
  .line 461
    iget-boolean v4, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;->activityIn:Z
    iput-boolean v4, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;->activityIn:Z
  .line 462
    iget-boolean v4, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;->activityOut:Z
    iput-boolean v4, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;->activityOut:Z
  .line 463
    iget v4, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;->overlayIconId:I
    iput v4, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;->overlayIconId:I
  .line 464
    iget-boolean v4, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;->filter:Z
    iput-boolean v4, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;->filter:Z
  .line 465
    iget-boolean v4, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;->isOverlayIconWide:Z
    iput-boolean v4, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;->isOverlayIconWide:Z
  .line 466
    invoke-super { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;->copyTo(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;)Z
    move-result v0
    if-nez v0, :L2
    if-eqz v1, :L3
  :L2
    move v2, v3
  :L3
    return v2
  :L4
    move v1, v2
  .line 454
    goto :L1
.end method

.method protected toStringBuilder()Ljava/lang/StringBuilder;
  .registers 5
  .prologue
  .line 471
    invoke-super { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;->toStringBuilder()Ljava/lang/StringBuilder;
    move-result-object v0
  .line 472
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->length()I
    move-result v1
    add-int/lit8 v1, v1, -1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, ",enabled="
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;->enabled:Z
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;
  .line 473
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->length()I
    move-result v1
    add-int/lit8 v1, v1, -1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, ",connected="
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;->connected:Z
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;
  .line 474
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->length()I
    move-result v1
    add-int/lit8 v1, v1, -1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, ",activityIn="
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;->activityIn:Z
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;
  .line 475
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->length()I
    move-result v1
    add-int/lit8 v1, v1, -1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, ",activityOut="
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;->activityOut:Z
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;
  .line 476
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->length()I
    move-result v1
    add-int/lit8 v1, v1, -1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, ",overlayIconId="
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;->overlayIconId:I
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;
  .line 477
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->length()I
    move-result v1
    add-int/lit8 v1, v1, -1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, ",filter="
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;->filter:Z
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;
  .line 478
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->length()I
    move-result v1
    add-int/lit8 v1, v1, -1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, ",wideOverlayIcon="
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;->isOverlayIconWide:Z
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;
  .line 479
    return-object v0
.end method
