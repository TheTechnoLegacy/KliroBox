.class public Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$13;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "H32Panel.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->collapse(Z)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;

.method constructor <init>(Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;)V
  .registers 2
  .prologue
  .line 542
    iput-object p1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$13;->this$0:Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .prologue
  .line 545
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$13;->this$0:Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->finish()V
  .line 546
    return-void
.end method
