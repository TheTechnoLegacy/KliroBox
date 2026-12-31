.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "KeyguardMessageArea44.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;)V
  .registers 2
  .prologue
  .line 90
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
  .line 93
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;
    const/4 v1, 0
    iput-object v1, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->mMessage:Ljava/lang/CharSequence;
  .line 94
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;
    const/4 v1, 0
    iput-boolean v1, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->mShowingMessage:Z
  .line 95
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;
    iget-boolean v0, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->mShowingBouncer:Z
    if-eqz v0, :L1
  .line 96
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;
    const/16 v1, 750
    const/4 v2, 1
    invoke-static { v0, v1, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->access$000(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;IZ)V
  :L0
  .line 100
    return-void
  :L1
  .line 98
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->update()V
    goto :L0
.end method
