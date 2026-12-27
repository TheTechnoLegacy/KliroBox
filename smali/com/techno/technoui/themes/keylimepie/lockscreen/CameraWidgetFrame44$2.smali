.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$2;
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
  .line 75
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 7
  .prologue
  .line 78
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->access$100(Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;)Z
    move-result v0
    if-nez v0, :L1
  :L0
  .line 84
    return-void
  :L1
  .line 80
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->getWorkerHandler()Landroid/os/Handler;
    move-result-object v0
    if-eqz v0, :L4
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->getWorkerHandler()Landroid/os/Handler;
    move-result-object v0
  :L2
  .line 81
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;
    invoke-static { }, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v2
    invoke-static { v1, v2, v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->access$302(Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;J)J
  .line 82
    invoke-static { }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->access$400()Z
    move-result v1
    if-eqz v1, :L3
    invoke-static { }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->access$500()Ljava/lang/String;
    move-result-object v1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "Launching camera at "
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;
    invoke-static { v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->access$300(Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;)J
    move-result-wide v4
    invoke-virtual { v2, v4, v5 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-static { v1, v2 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L3
  .line 83
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;
    invoke-static { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->access$700(Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;
    move-result-object v1
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;
    invoke-static { v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->access$600(Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;)Ljava/lang/Runnable;
    move-result-object v2
    invoke-virtual { v1, v0, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;->launchCamera(Landroid/os/Handler;Ljava/lang/Runnable;)V
    goto :L0
  :L4
  .line 80
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->access$200(Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;)Landroid/os/Handler;
    move-result-object v0
    goto :L2
.end method
