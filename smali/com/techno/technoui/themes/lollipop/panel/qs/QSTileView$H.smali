.class public Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView$H;
.super Landroid/os/Handler;
.source "QSTileView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 2
  name = "H"
.end annotation

.field private final static STATE_CHANGED:I = 1

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;

.method public constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;)V
  .registers 3
  .prologue
  .line 331
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView$H;->this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;
  .line 332
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v0
    invoke-direct { p0, v0 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
  .line 333
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
  .registers 4
  .prologue
  .line 336
    iget v0, p1, Landroid/os/Message;->what:I
    const/4 v1, 1
    if-ne v0, v1, :L0
  .line 337
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView$H;->this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->handleStateChanged(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;)V
  :L0
  .line 339
    return-void
.end method
