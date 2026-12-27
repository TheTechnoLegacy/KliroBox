.class public Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$2;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "RcStyle.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;->build()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;

.method constructor <init>(Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;)V
  .registers 2
  .prologue
  .line 457
    iput-object p1, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$2;->this$0:Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 460
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$2;->this$0:Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;->scroller:Landroid/widget/ScrollView;
    const/16 v1, 130
    invoke-virtual { v0, v1 }, Landroid/widget/ScrollView;->fullScroll(I)Z
  .line 461
    return-void
.end method
