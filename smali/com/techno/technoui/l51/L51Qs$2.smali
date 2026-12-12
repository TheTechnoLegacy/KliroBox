.class Lcom/techno/technoui/l51/L51Qs$2;
.super Landroid/database/ContentObserver;
.source "L51Qs.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/l51/L51Qs;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/l51/L51Qs;

.method constructor <init>(Lcom/techno/technoui/l51/L51Qs;Landroid/os/Handler;)V
  .registers 3
  .prologue
  .line 197
    iput-object p1, p0, Lcom/techno/technoui/l51/L51Qs$2;->this$0:Lcom/techno/technoui/l51/L51Qs;
    invoke-direct { p0, p2 }, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V
    return-void
.end method

.method public onChange(Z)V
  .registers 3
  .prologue
  .line 200
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Qs$2;->this$0:Lcom/techno/technoui/l51/L51Qs;
    invoke-virtual { v0 }, Lcom/techno/technoui/l51/L51Qs;->refresh()V
  .line 201
    return-void
.end method
