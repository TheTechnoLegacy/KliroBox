.class public Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$5;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "H32Recents.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->hide(Z)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;

.method constructor <init>(Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;)V
  .registers 2
  .prologue
  .line 164
    iput-object p1, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$5;->this$0:Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .prologue
  .line 167
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$5;->this$0:Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->finish()V
  .line 168
    return-void
.end method
