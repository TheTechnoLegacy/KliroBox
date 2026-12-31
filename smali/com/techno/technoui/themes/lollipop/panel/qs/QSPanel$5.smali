.class public Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$5;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnLongClickListener;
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
  .line 301
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$5;->this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$5;->val$r:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onLongClick(Landroid/view/View;)Z
  .registers 3
  .prologue
  .line 304
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$5;->val$r:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;
    iget-object v0, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;->tile:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->longClick()V
  .line 305
    const/4 v0, 1
    return v0
.end method
