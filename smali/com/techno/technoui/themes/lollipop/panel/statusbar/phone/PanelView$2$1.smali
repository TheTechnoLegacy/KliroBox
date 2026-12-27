.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$2$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "PanelView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$2;->onAnimationEnd(Landroid/animation/Animator;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$2;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$2;)V
  .registers 2
  .prologue
  .line 162
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$2$1;->this$1:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$2;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 165
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$2$1;->this$1:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$2;
    iget-object v0, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->collapse(Z)V
  .line 166
    return-void
.end method
