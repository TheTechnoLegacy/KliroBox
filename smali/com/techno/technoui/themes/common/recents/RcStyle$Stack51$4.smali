.class public Lcom/techno/technoui/themes/common/recents/RcStyle$Stack51$4;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "RcStyle.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/recents/RcStyle$Stack51;->removeCardSwiped(Lcom/techno/technoui/themes/common/recents/RcStyle$Card;I)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/common/recents/RcStyle$Stack51;

.field final synthetic val$cd:Lcom/techno/technoui/themes/common/recents/RcStyle$Card;

.method constructor <init>(Lcom/techno/technoui/themes/common/recents/RcStyle$Stack51;Lcom/techno/technoui/themes/common/recents/RcStyle$Card;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 1261
    iput-object p1, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$Stack51$4;->this$0:Lcom/techno/technoui/themes/common/recents/RcStyle$Stack51;
    iput-object p2, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$Stack51$4;->val$cd:Lcom/techno/technoui/themes/common/recents/RcStyle$Card;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 1264
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$Stack51$4;->this$0:Lcom/techno/technoui/themes/common/recents/RcStyle$Stack51;
    iget-object v1, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$Stack51$4;->val$cd:Lcom/techno/technoui/themes/common/recents/RcStyle$Card;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/common/recents/RcStyle$Stack51;->removeView(Landroid/view/View;)V
  .line 1265
    return-void
.end method
