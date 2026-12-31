.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$3;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "CameraWidgetFrame44.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;)V
  .registers 2
  .prologue
  .line 86
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$3;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 89
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$3;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->access$200(Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;)Landroid/os/Handler;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$3;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;
    invoke-static { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->access$800(Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;)Ljava/lang/Runnable;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
  .line 90
    return-void
.end method
