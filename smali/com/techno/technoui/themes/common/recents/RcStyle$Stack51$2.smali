.class public Lcom/techno/technoui/themes/common/recents/RcStyle$Stack51$2;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "RcStyle.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/recents/RcStyle$Stack51;->makeCard(Landroid/content/Context;Lcom/techno/technoui/themes/common/recents/RcItem;)Lcom/techno/technoui/themes/common/recents/RcStyle$Card;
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
  .line 1062
    iput-object p1, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$Stack51$2;->this$0:Lcom/techno/technoui/themes/common/recents/RcStyle$Stack51;
    iput-object p2, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$Stack51$2;->val$cd:Lcom/techno/technoui/themes/common/recents/RcStyle$Card;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 5
  .prologue
  .line 1065
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$Stack51$2;->this$0:Lcom/techno/technoui/themes/common/recents/RcStyle$Stack51;
    iget-object v1, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$Stack51$2;->val$cd:Lcom/techno/technoui/themes/common/recents/RcStyle$Card;
    const/4 v2, 1
    invoke-virtual { v0, v1, v2 }, Lcom/techno/technoui/themes/common/recents/RcStyle$Stack51;->removeCard(Lcom/techno/technoui/themes/common/recents/RcStyle$Card;I)V
  .line 1066
    return-void
.end method
