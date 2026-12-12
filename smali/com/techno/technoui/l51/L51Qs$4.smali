.class Lcom/techno/technoui/l51/L51Qs$4;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "L51Qs.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/l51/L51Qs;->click(Ljava/lang/String;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/l51/L51Qs;

.method constructor <init>(Lcom/techno/technoui/l51/L51Qs;)V
  .registers 2
  .prologue
  .line 487
    iput-object p1, p0, Lcom/techno/technoui/l51/L51Qs$4;->this$0:Lcom/techno/technoui/l51/L51Qs;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .prologue
  .line 490
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Qs$4;->this$0:Lcom/techno/technoui/l51/L51Qs;
    invoke-virtual { v0 }, Lcom/techno/technoui/l51/L51Qs;->refresh()V
  .line 491
    return-void
.end method
