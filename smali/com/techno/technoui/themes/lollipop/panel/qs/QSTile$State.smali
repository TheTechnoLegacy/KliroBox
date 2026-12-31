.class public Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;
.super Ljava/lang/Object;
.source "QSTile.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "State"
.end annotation

.field public autoMirrorDrawable:Z

.field public contentDescription:Ljava/lang/String;

.field public dualLabelContentDescription:Ljava/lang/String;

.field public icon:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Icon;

.field public label:Ljava/lang/String;

.field public visible:Z

.method public constructor <init>()V
  .registers 2
  .prologue
  .line 379
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 385
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;->autoMirrorDrawable:Z
    return-void
.end method

.method public copyTo(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;)Z
  .registers 4
  .prologue
  .line 388
    if-nez p1, :L0
    new-instance v0, Ljava/lang/IllegalArgumentException;
    invoke-direct { v0 }, Ljava/lang/IllegalArgumentException;-><init>()V
    throw v0
  :L0
  .line 389
    invoke-virtual { p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v0
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L1
    new-instance v0, Ljava/lang/IllegalArgumentException;
    invoke-direct { v0 }, Ljava/lang/IllegalArgumentException;-><init>()V
    throw v0
  :L1
  .line 390
    iget-boolean v0, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;->visible:Z
    iget-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;->visible:Z
    if-ne v0, v1, :L2
    iget-object v0, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;->icon:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Icon;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;->icon:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Icon;
  .line 391
    invoke-static { v0, v1 }, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L2
    iget-object v0, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;->label:Ljava/lang/String;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;->label:Ljava/lang/String;
  .line 392
    invoke-static { v0, v1 }, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L2
    iget-object v0, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;->contentDescription:Ljava/lang/String;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;->contentDescription:Ljava/lang/String;
  .line 393
    invoke-static { v0, v1 }, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L2
    iget-boolean v0, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;->autoMirrorDrawable:Z
  .line 394
    invoke-static { v0 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v0
    iget-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;->autoMirrorDrawable:Z
    invoke-static { v1 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v1
    invoke-static { v0, v1 }, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L2
    iget-object v0, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;->dualLabelContentDescription:Ljava/lang/String;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;->dualLabelContentDescription:Ljava/lang/String;
  .line 395
    invoke-static { v0, v1 }, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L4
  :L2
    const/4 v0, 1
  :L3
  .line 397
    iget-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;->visible:Z
    iput-boolean v1, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;->visible:Z
  .line 398
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;->icon:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Icon;
    iput-object v1, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;->icon:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Icon;
  .line 399
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;->label:Ljava/lang/String;
    iput-object v1, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;->label:Ljava/lang/String;
  .line 400
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;->contentDescription:Ljava/lang/String;
    iput-object v1, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;->contentDescription:Ljava/lang/String;
  .line 401
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;->dualLabelContentDescription:Ljava/lang/String;
    iput-object v1, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;->dualLabelContentDescription:Ljava/lang/String;
  .line 402
    iget-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;->autoMirrorDrawable:Z
    iput-boolean v1, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;->autoMirrorDrawable:Z
  .line 403
    return v0
  :L4
  .line 395
    const/4 v0, 0
    goto :L3
.end method

.method public toString()Ljava/lang/String;
  .registers 2
  .prologue
  .line 408
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;->toStringBuilder()Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method protected toStringBuilder()Ljava/lang/StringBuilder;
  .registers 4
  .prologue
  .line 412
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    const/16 v1, 91
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v0
  .line 413
    const-string v1, "visible="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;->visible:Z
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
  .line 414
    const-string v1, ",icon="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;->icon:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Icon;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
  .line 415
    const-string v1, ",label="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;->label:Ljava/lang/String;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 416
    const-string v1, ",contentDescription="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;->contentDescription:Ljava/lang/String;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 417
    const-string v1, ",dualLabelContentDescription="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;->dualLabelContentDescription:Ljava/lang/String;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 418
    const-string v1, ",autoMirrorDrawable="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;->autoMirrorDrawable:Z
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
  .line 419
    const/16 v1, 93
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v0
    return-object v0
.end method
