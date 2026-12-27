.class public Lcom/techno/technoui/themes/lollipop/L51Theme$1;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector$Listener;
.source "L51Theme.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/L51Theme;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/L51Theme;)V
  .registers 2
  .prologue
  .line 29
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$1;->this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onSystemBarsChanged(ZZ)V
  .registers 5
  .prologue
  .line 32
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$1;->this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;
    if-nez p2, :L0
    if-eqz p1, :L2
  :L0
    const/4 v0, 1
  :L1
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/lollipop/L51Theme;->setHidden(Z)V
  .line 33
    return-void
  :L2
  .line 32
    const/4 v0, 0
    goto :L1
.end method
