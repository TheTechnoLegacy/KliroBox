.class public Lcom/techno/technoui/themes/common/recents/RcPanel$6;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "RcPanel.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/recents/RcPanel;->build(Ljava/util/List;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$sc:Landroid/widget/ScrollView;

.method constructor <init>(Landroid/widget/ScrollView;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 2
  .prologue
  .line 319
    iput-object p1, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$6;->val$sc:Landroid/widget/ScrollView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 322
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$6;->val$sc:Landroid/widget/ScrollView;
    const/16 v1, 130
    invoke-virtual { v0, v1 }, Landroid/widget/ScrollView;->fullScroll(I)Z
  .line 323
    return-void
.end method
