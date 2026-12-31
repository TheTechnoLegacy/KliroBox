.class public Lcom/techno/technoui/themes/jellybean/lockscreen/CameraWidgetFrame$3;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "CameraWidgetFrame.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/jellybean/lockscreen/CameraWidgetFrame;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/CameraWidgetFrame;

.method constructor <init>(Lcom/techno/technoui/themes/jellybean/lockscreen/CameraWidgetFrame;)V
  .registers 2
  .prologue
  .line 86
    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/CameraWidgetFrame$3;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/CameraWidgetFrame;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 89
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/CameraWidgetFrame$3;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/CameraWidgetFrame;
    invoke-static { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/CameraWidgetFrame;->access$200(Lcom/techno/technoui/themes/jellybean/lockscreen/CameraWidgetFrame;)Landroid/os/Handler;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/CameraWidgetFrame$3;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/CameraWidgetFrame;
    invoke-static { v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/CameraWidgetFrame;->access$800(Lcom/techno/technoui/themes/jellybean/lockscreen/CameraWidgetFrame;)Ljava/lang/Runnable;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
  .line 90
    return-void
.end method
