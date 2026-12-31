.class public Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel$1;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnLayoutChangeListener;
.source "QSDualTileLabel.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;-><init>(Landroid/content/Context;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;)V
  .registers 2
  .prologue
  .line 81
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
  .registers 12
  .prologue
  .line 85
    sub-int v0, p8, p6
    sub-int v1, p4, p2
    if-eq v0, v1, :L0
  .line 86
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->access$000(Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;)V
  :L0
  .line 88
    return-void
.end method
