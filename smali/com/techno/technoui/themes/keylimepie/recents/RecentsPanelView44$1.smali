.class public Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "RecentsPanelView44.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->onFinishInflate()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;)V
  .registers 2
  .prologue
  .line 418
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .prologue
  .line 421
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->invalidate()V
  .line 422
    return-void
.end method
