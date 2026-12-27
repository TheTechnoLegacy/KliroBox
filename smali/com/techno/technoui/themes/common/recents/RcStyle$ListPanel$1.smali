.class public Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$1;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "RcStyle.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;-><init>(Landroid/content/Context;Ljava/util/List;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;

.method constructor <init>(Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;)V
  .registers 2
  .prologue
  .line 437
    iput-object p1, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$1;->this$0:Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 3
  .prologue
  .line 440
    const/4 v0, 0
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/recents/RcStyle;->hide(Z)V
  .line 441
    return-void
.end method
