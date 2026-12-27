.class public Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$2;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "H32Recents.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->show()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;

.method constructor <init>(Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;)V
  .registers 2
  .prologue
  .line 119
    iput-object p1, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$2;->this$0:Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 122
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$2;->this$0:Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;
    iget-object v0, v0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->container:Landroid/widget/FrameLayout;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$2;->this$0:Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;
    iget-object v1, v1, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->container:Landroid/widget/FrameLayout;
    invoke-virtual { v1 }, Landroid/widget/FrameLayout;->getHeight()I
    move-result v1
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Landroid/widget/FrameLayout;->setPivotY(F)V
  .line 123
    return-void
.end method
