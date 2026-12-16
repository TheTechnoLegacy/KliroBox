.class Lcom/techno/technoui/l51/L51Heads$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "L51Heads.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/l51/L51Heads;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/l51/L51Heads;

.method constructor <init>(Lcom/techno/technoui/l51/L51Heads;)V
  .registers 2
  .prologue
  .line 62
    iput-object p1, p0, Lcom/techno/technoui/l51/L51Heads$1;->this$0:Lcom/techno/technoui/l51/L51Heads;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 65
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Heads$1;->this$0:Lcom/techno/technoui/l51/L51Heads;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/l51/L51Heads;->hide(Z)V
  .line 66
    return-void
.end method
