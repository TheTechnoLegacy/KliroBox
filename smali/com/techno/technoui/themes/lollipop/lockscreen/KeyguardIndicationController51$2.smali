.class public Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51$2;
.super Landroid/os/Handler;
.source "KeyguardIndicationController51.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;)V
  .registers 2
  .prologue
  .line 104
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51$2;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;
    invoke-direct { p0 }, Landroid/os/Handler;-><init>()V
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
  .registers 4
  .prologue
  .line 106
    iget v0, p1, Landroid/os/Message;->what:I
    const/4 v1, 1
    if-ne v0, v1, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51$2;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;->access$100(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;)Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :L0
  .line 107
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51$2;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;->access$102(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;Ljava/lang/String;)Ljava/lang/String;
  .line 108
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51$2;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;->access$200(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;)V
  :L0
  .line 110
    return-void
.end method
