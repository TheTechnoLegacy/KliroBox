.class public Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "KeyguardMessageArea.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;

.method constructor <init>(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;)V
  .registers 2
  .prologue
  .line 71
    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea$1;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
  .line 74
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea$1;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;
    const/4 v1, 0
    iput-object v1, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->mMessage:Ljava/lang/CharSequence;
  .line 75
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea$1;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;
    const/4 v1, 0
    iput-boolean v1, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->mShowingMessage:Z
  .line 76
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea$1;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;
    iget-boolean v0, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->mShowingBouncer:Z
    if-eqz v0, :L1
  .line 77
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea$1;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;
    const/16 v1, 750
    const/4 v2, 1
    invoke-static { v0, v1, v2 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->access$000(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;IZ)V
  :L0
  .line 81
    return-void
  :L1
  .line 79
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea$1;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->update()V
    goto :L0
.end method
