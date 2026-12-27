.class public Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$BooleanState;
.super Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;
.source "QSTile.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "BooleanState"
.end annotation

.field public value:Z

.method public constructor <init>()V
  .registers 1
  .prologue
  .line 423
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;-><init>()V
    return-void
.end method

.method public copyTo(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;)Z
  .registers 5
  .prologue
  .line 428
    move-object v0, p1
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$BooleanState;
  .line 429
    invoke-super { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;->copyTo(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;)Z
    move-result v1
    if-nez v1, :L0
    iget-boolean v1, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$BooleanState;->value:Z
    iget-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$BooleanState;->value:Z
    if-eq v1, v2, :L2
  :L0
    const/4 v1, 1
  :L1
  .line 430
    iget-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$BooleanState;->value:Z
    iput-boolean v2, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$BooleanState;->value:Z
  .line 431
    return v1
  :L2
  .line 429
    const/4 v1, 0
    goto :L1
.end method

.method protected toStringBuilder()Ljava/lang/StringBuilder;
  .registers 5
  .prologue
  .line 436
    invoke-super { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;->toStringBuilder()Ljava/lang/StringBuilder;
    move-result-object v0
  .line 437
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->length()I
    move-result v1
    add-int/lit8 v1, v1, -1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, ",value="
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$BooleanState;->value:Z
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;
  .line 438
    return-object v0
.end method
