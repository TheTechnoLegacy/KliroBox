.class public Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$8;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "H32Panel.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->swapPanels()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;

.field final synthetic val$out:Landroid/view/View;

.method constructor <init>(Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;Landroid/view/View;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 346
    iput-object p1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$8;->this$0:Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;
    iput-object p2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$8;->val$out:Landroid/view/View;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 349
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$8;->val$out:Landroid/view/View;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  .line 350
    return-void
.end method
