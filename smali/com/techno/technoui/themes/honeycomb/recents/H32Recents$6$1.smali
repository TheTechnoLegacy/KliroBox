.class public Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$6$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "H32Recents.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$6;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$6;

.field final synthetic val$out:Ljava/util/List;

.method constructor <init>(Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$6;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 251
    iput-object p1, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$6$1;->this$1:Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$6;
    iput-object p2, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$6$1;->val$out:Ljava/util/List;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 253
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$6$1;->this$1:Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$6;
    iget v0, v0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$6;->val$my:I
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$6$1;->this$1:Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$6;
    iget-object v1, v1, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$6;->this$0:Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;
    iget v1, v1, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->token:I
    if-ne v0, v1, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$6$1;->this$1:Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$6;
    iget-object v0, v0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$6;->this$0:Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;
    iget-boolean v0, v0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->added:Z
    if-eqz v0, :L0
  .line 254
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$6$1;->this$1:Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$6;
    iget-object v0, v0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$6;->this$0:Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$6$1;->val$out:Ljava/util/List;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->fill(Ljava/util/List;)V
  :L0
  .line 256
    return-void
.end method
