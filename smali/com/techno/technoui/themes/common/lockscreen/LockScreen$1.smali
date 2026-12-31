.class Lcom/techno/technoui/themes/common/lockscreen/LockScreen$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "LockScreen.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->comeBack()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;

.method constructor <init>(Lcom/techno/technoui/themes/common/lockscreen/LockScreen;)V
  .registers 2
  .prologue
  .line 133
    iput-object p1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$1;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L5
  .registers 8
  .prologue
    const/4 v0, 1
    const/4 v1, 0
  :L0
  .line 136
  .line 139
    invoke-static { }, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;
    move-result-object v2
    const/4 v3, 3
    new-array v3, v3, [Ljava/lang/String;
    const/4 v4, 0
    const-string v5, "su"
    aput-object v5, v3, v4
    const/4 v4, 1
    const-string v5, "-c"
    aput-object v5, v3, v4
    const/4 v4, 2
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v6, "am start -n "
    invoke-virtual { v5, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    iget-object v6, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$1;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iget-object v6, v6, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v6 }, Landroid/accessibilityservice/AccessibilityService;->getPackageName()Ljava/lang/String;
    move-result-object v6
    invoke-virtual { v5, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    const-string v6, "/"
    invoke-virtual { v5, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    const-class v6, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;
  .line 140
    invoke-virtual { v6 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v6
    invoke-virtual { v5, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    const-string v6, " -f 0x54810000"
    invoke-virtual { v5, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    aput-object v5, v3, v4
  .line 139
    invoke-virtual { v2, v3 }, Ljava/lang/Runtime;->exec([Ljava/lang/String;)Ljava/lang/Process;
    move-result-object v2
  .line 140
    invoke-virtual { v2 }, Ljava/lang/Process;->waitFor()I
  :L1
    move-result v2
    if-nez v2, :L4
  :L2
  .line 144
    if-nez v0, :L3
  .line 145
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$1;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->h:Landroid/os/Handler;
    new-instance v1, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$1$1;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$1$1;-><init>(Lcom/techno/technoui/themes/common/lockscreen/LockScreen$1;)V
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
  :L3
  .line 155
    return-void
  :L4
    move v0, v1
  .line 140
    goto :L2
  :L5
  .line 141
    move-exception v0
    move v0, v1
    goto :L2
.end method
