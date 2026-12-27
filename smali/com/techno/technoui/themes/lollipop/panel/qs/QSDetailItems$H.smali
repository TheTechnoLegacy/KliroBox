.class public Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$H;
.super Landroid/os/Handler;
.source "QSDetailItems.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 2
  name = "H"
.end annotation

.field private final static SET_CALLBACK:I = 2

.field private final static SET_ITEMS:I = 1

.field private final static SET_ITEMS_VISIBLE:I = 3

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;

.method public constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;)V
  .registers 3
  .prologue
  .line 223
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$H;->this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;
  .line 224
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v0
    invoke-direct { p0, v0 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
  .line 225
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
  .registers 5
  .prologue
    const/4 v0, 1
  .line 229
    iget v1, p1, Landroid/os/Message;->what:I
    if-ne v1, v0, :L1
  .line 230
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$H;->this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
    check-cast v0, [Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$Item;
    invoke-static { v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->access$100(Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;[Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$Item;)V
  :L0
  .line 236
    return-void
  :L1
  .line 231
    iget v1, p1, Landroid/os/Message;->what:I
    const/4 v2, 2
    if-ne v1, v2, :L2
  .line 232
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$H;->this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$Callback;
    invoke-static { v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->access$200(Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$Callback;)V
    goto :L0
  :L2
  .line 233
    iget v1, p1, Landroid/os/Message;->what:I
    const/4 v2, 3
    if-ne v1, v2, :L0
  .line 234
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$H;->this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;
    iget v2, p1, Landroid/os/Message;->arg1:I
    if-eqz v2, :L4
  :L3
    invoke-static { v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->access$300(Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;Z)V
    goto :L0
  :L4
    const/4 v0, 0
    goto :L3
.end method
