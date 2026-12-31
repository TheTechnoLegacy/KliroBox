.class public Lcom/techno/technoui/themes/lollipop/L51Heads$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "L51Heads.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/L51Heads;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/L51Heads;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/L51Heads;)V
  .registers 2
  .prologue
  .line 72
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/L51Heads$1;->this$0:Lcom/techno/technoui/themes/lollipop/L51Heads;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .prologue
  .line 75
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads$1;->this$0:Lcom/techno/technoui/themes/lollipop/L51Heads;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/L51Heads;->close()V
  .line 76
    return-void
.end method
