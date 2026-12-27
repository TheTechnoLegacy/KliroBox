.class public Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$7;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "H32Recents.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->fill(Ljava/util/List;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;

.method constructor <init>(Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;)V
  .registers 2
  .prologue
  .line 267
    iput-object p1, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$7;->this$0:Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 270
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$7;->this$0:Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;
    iget-object v0, v0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->scroller:Landroid/widget/ScrollView;
    const/16 v1, 130
    invoke-virtual { v0, v1 }, Landroid/widget/ScrollView;->fullScroll(I)Z
  .line 271
    return-void
.end method
