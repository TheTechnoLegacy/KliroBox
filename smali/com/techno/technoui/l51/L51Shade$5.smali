.class Lcom/techno/technoui/l51/L51Shade$5;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "L51Shade.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/l51/L51Shade;->clearAll()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/l51/L51Shade;

.method constructor <init>(Lcom/techno/technoui/l51/L51Shade;)V
  .registers 2
  .prologue
  .line 367
    iput-object p1, p0, Lcom/techno/technoui/l51/L51Shade$5;->this$0:Lcom/techno/technoui/l51/L51Shade;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .prologue
  .line 370
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade$5;->this$0:Lcom/techno/technoui/l51/L51Shade;
    invoke-virtual { v0 }, Lcom/techno/technoui/l51/L51Shade;->collapse()V
  .line 371
    return-void
.end method
