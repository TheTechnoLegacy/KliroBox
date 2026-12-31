.class public Lcom/techno/technoui/themes/honeycomb/H32Theme$3;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector$Listener;
.source "H32Theme.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/honeycomb/H32Theme;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/honeycomb/H32Theme;

.method constructor <init>(Lcom/techno/technoui/themes/honeycomb/H32Theme;)V
  .registers 2
  .prologue
  .line 90
    iput-object p1, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme$3;->this$0:Lcom/techno/technoui/themes/honeycomb/H32Theme;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onSystemBarsChanged(ZZ)V
  .registers 5
  .prologue
  .line 93
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme$3;->this$0:Lcom/techno/technoui/themes/honeycomb/H32Theme;
    if-nez p1, :L0
    if-eqz p2, :L2
  :L0
    const/4 v0, 1
  :L1
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/honeycomb/H32Theme;->setHidden(Z)V
  .line 94
    return-void
  :L2
  .line 93
    const/4 v0, 0
    goto :L1
.end method
