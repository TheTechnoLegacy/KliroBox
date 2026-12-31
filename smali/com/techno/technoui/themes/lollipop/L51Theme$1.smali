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
  .line 35
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$1;->this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onSystemBarsChanged(ZZ)V
  .registers 4
  .prologue
  .line 38
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$1;->this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;
    iput-boolean p1, v0, Lcom/techno/technoui/themes/lollipop/L51Theme;->fsStatus:Z
  .line 39
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$1;->this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;
    iput-boolean p2, v0, Lcom/techno/technoui/themes/lollipop/L51Theme;->fsNav:Z
  .line 40
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$1;->this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/L51Theme;->applyVisibility()V
  .line 41
    return-void
.end method
