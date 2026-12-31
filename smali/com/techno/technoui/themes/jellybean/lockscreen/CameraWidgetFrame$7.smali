.class public Lcom/techno/technoui/themes/jellybean/lockscreen/CameraWidgetFrame$7;
.super Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitorCallback;
.source "CameraWidgetFrame.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/jellybean/lockscreen/CameraWidgetFrame;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field private mShowing:Z

.field final synthetic this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/CameraWidgetFrame;

.method constructor <init>(Lcom/techno/technoui/themes/jellybean/lockscreen/CameraWidgetFrame;)V
  .registers 2
  .prologue
  .line 111
    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/CameraWidgetFrame$7;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/CameraWidgetFrame;
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitorCallback;-><init>()V
    return-void
.end method

.method onKeyguardVisibilityChanged(Z)V
  .registers 4
  .prologue
  .line 114
    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/CameraWidgetFrame$7;->mShowing:Z
    if-ne v0, p1, :L1
  :L0
  .line 118
    return-void
  :L1
  .line 116
    iput-boolean p1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/CameraWidgetFrame$7;->mShowing:Z
  .line 117
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/CameraWidgetFrame$7;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/CameraWidgetFrame;
    iget-boolean v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/CameraWidgetFrame$7;->mShowing:Z
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/CameraWidgetFrame;->access$1200(Lcom/techno/technoui/themes/jellybean/lockscreen/CameraWidgetFrame;Z)V
    goto :L0
.end method
