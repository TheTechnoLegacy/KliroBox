.class public Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$1;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "QSDetailItems.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->bind(Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$Item;Landroid/view/View;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;

.field final synthetic val$item:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$Item;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$Item;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 198
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$1;->val$item:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$Item;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 4
  .prologue
  .line 201
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->access$000(Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;)Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$Callback;
    move-result-object v0
    if-eqz v0, :L0
  .line 202
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->access$000(Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;)Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$Callback;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$1;->val$item:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$Item;
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$Callback;->onDetailItemClick(Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$Item;)V
  :L0
  .line 204
    return-void
.end method
