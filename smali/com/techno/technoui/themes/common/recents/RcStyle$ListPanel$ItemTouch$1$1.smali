.class public Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch$1$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "RcStyle.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch$1;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$2:Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch$1;

.method constructor <init>(Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch$1;)V
  .registers 2
  .prologue
  .line 601
    iput-object p1, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch$1$1;->this$2:Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch$1;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 603
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch$1$1;->this$2:Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch$1;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch$1;->this$1:Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;->dismissItem(I)V
  .line 604
    return-void
.end method
