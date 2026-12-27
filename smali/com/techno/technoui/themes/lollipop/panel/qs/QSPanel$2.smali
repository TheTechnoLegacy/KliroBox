.class public Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$2;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Callback;
.source "QSPanel.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->addTile(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;

.field final synthetic val$r:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 252
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$2;->val$r:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onAnnouncementRequested(Ljava/lang/CharSequence;)V
  .registers 3
  .prologue
  .line 285
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->announceForAccessibility(Ljava/lang/CharSequence;)V
  .line 286
    return-void
.end method

.method public onScanStateChanged(Z)V
  .registers 4
  .prologue
  .line 277
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$2;->val$r:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;
    iput-boolean p1, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;->scanState:Z
  .line 278
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->access$600(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;)Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Record;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$2;->val$r:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;
    if-ne v0, v1, :L0
  .line 279
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$2;->val$r:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;
    iget-boolean v1, v1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;->scanState:Z
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->access$800(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;Z)V
  :L0
  .line 281
    return-void
.end method

.method public onShowDetail(Z)V
  .registers 4
  .prologue
  .line 267
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$2;->val$r:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;
    invoke-static { v0, p1, v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->access$500(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;ZLcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Record;)V
  .line 268
    return-void
.end method

.method public onStateChanged(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;)V
  .registers 5
  .prologue
  .line 255
    iget-boolean v0, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;->visible:Z
    if-eqz v0, :L2
    const/4 v0, 0
  :L0
  .line 256
    iget-boolean v1, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;->visible:Z
    if-eqz v1, :L1
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;
    invoke-static { v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->access$300(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;)Z
    move-result v1
    if-nez v1, :L1
  .line 260
    const/4 v0, 4
  :L1
  .line 262
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$2;->val$r:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;
    iget-object v2, v2, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;->tileView:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;
    invoke-static { v1, v2, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->access$400(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;Landroid/view/View;I)V
  .line 263
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$2;->val$r:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;
    iget-object v0, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;->tileView:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->onStateChanged(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;)V
  .line 264
    return-void
  :L2
  .line 255
    const/16 v0, 8
    goto :L0
.end method

.method public onToggleStateChanged(Z)V
  .registers 4
  .prologue
  .line 271
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->access$600(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;)Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Record;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$2;->val$r:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;
    if-ne v0, v1, :L0
  .line 272
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;
    invoke-static { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->access$700(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;Z)V
  :L0
  .line 274
    return-void
.end method
