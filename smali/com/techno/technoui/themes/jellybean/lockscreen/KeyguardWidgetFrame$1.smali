.class public Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetFrame$1;
.super Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitorCallback;
.source "KeyguardWidgetFrame.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetFrame;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetFrame;

.method constructor <init>(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetFrame;)V
  .registers 2
  .prologue
  .line 137
    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetFrame$1;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetFrame;
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitorCallback;-><init>()V
    return-void
.end method

.method public onBootCompleted()V
  .registers 3
  .prologue
  .line 140
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetFrame$1;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetFrame;
    invoke-static { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetFrame;->access$000(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetFrame;)Z
    move-result v0
    if-eqz v0, :L0
  .line 141
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetFrame$1;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetFrame;
    invoke-static { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetFrame;->access$100(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetFrame;)V
  .line 142
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetFrame$1;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetFrame;
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetFrame;->access$002(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetFrame;Z)Z
  :L0
  .line 144
    return-void
.end method
