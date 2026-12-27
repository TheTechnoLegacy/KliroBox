.class public Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$H;
.super Landroid/os/Handler;
.source "QSPanel.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 2
  name = "H"
.end annotation

.field private final static SET_TILE_VISIBILITY:I = 2

.field private final static SHOW_DETAIL:I = 1

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;

.method private constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;)V
  .registers 2
  .prologue
  .line 524
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$H;->this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;
    invoke-direct { p0 }, Landroid/os/Handler;-><init>()V
    return-void
.end method

.method synthetic constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$1;)V
  .registers 3
  .prologue
  .line 524
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$H;-><init>(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;)V
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
  .registers 6
  .prologue
    const/4 v1, 1
  .line 529
    iget v0, p1, Landroid/os/Message;->what:I
    if-ne v0, v1, :L3
  .line 530
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$H;->this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Record;
    iget v3, p1, Landroid/os/Message;->arg1:I
    if-eqz v3, :L2
  :L0
    invoke-static { v2, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->access$1000(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Record;Z)V
  :L1
  .line 534
    return-void
  :L2
  .line 530
    const/4 v1, 0
    goto :L0
  :L3
  .line 531
    iget v0, p1, Landroid/os/Message;->what:I
    const/4 v1, 2
    if-ne v0, v1, :L1
  .line 532
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$H;->this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
    check-cast v0, Landroid/view/View;
    iget v2, p1, Landroid/os/Message;->arg1:I
    invoke-static { v1, v0, v2 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->access$1100(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;Landroid/view/View;I)V
    goto :L1
.end method
