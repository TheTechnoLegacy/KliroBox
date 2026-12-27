.class public Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal$2;
.super Landroid/telephony/PhoneStateListener;
.source "L51Signal.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;)V
  .registers 2
  .prologue
  .line 70
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal$2;->this$0:Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;
    invoke-direct { p0 }, Landroid/telephony/PhoneStateListener;-><init>()V
    return-void
.end method

.method public onDataConnectionStateChanged(II)V
  .registers 5
  .prologue
  .line 92
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal$2;->this$0:Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;
    const/4 v0, 2
    if-ne p1, v0, :L1
    const/4 v0, 1
  :L0
    iput-boolean v0, v1, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->dataConnected:Z
  .line 93
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal$2;->this$0:Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;
    iput p2, v0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->netType:I
  .line 94
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal$2;->this$0:Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->refresh()V
  .line 95
    return-void
  :L1
  .line 92
    const/4 v0, 0
    goto :L0
.end method

.method public onServiceStateChanged(Landroid/telephony/ServiceState;)V
  .registers 4
  .prologue
  .line 86
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal$2;->this$0:Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;
    invoke-virtual { p1 }, Landroid/telephony/ServiceState;->getState()I
    move-result v0
    if-nez v0, :L1
    const/4 v0, 1
  :L0
    iput-boolean v0, v1, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->inService:Z
  .line 87
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal$2;->this$0:Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->refresh()V
  .line 88
    return-void
  :L1
  .line 86
    const/4 v0, 0
    goto :L0
.end method

.method public onSignalStrengthsChanged(Landroid/telephony/SignalStrength;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 7
  .prologue
    const/4 v1, 4
    const/4 v2, 0
  :L0
  .line 73
  .line 75
    const-class v0, Landroid/telephony/SignalStrength;
    const-string v3, "getLevel"
    const/4 v4, 0
    new-array v4, v4, [Ljava/lang/Class;
    invoke-virtual { v0, v3, v4 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v0
    const/4 v3, 0
    new-array v3, v3, [Ljava/lang/Object;
    invoke-virtual { v0, p1, v3 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Integer;
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
  :L1
    move-result v0
  :L2
  .line 80
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal$2;->this$0:Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;
    invoke-static { v1, v0 }, Ljava/lang/Math;->min(II)I
    move-result v0
    invoke-static { v2, v0 }, Ljava/lang/Math;->max(II)I
    move-result v0
    iput v0, v3, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->mobileLevel:I
  .line 81
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal$2;->this$0:Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->refresh()V
  .line 82
    return-void
  :L3
  .line 76
    move-exception v0
  .line 77
    invoke-virtual { p1 }, Landroid/telephony/SignalStrength;->getGsmSignalStrength()I
    move-result v0
  .line 78
    if-lez v0, :L4
    const/16 v3, 99
    if-ne v0, v3, :L5
  :L4
    move v0, v2
    goto :L2
  :L5
    const/16 v3, 12
    if-lt v0, v3, :L6
    move v0, v1
    goto :L2
  :L6
    const/16 v3, 8
    if-lt v0, v3, :L7
    const/4 v0, 3
    goto :L2
  :L7
    const/4 v3, 5
    if-lt v0, v3, :L8
    const/4 v0, 2
    goto :L2
  :L8
    const/4 v0, 1
    goto :L2
.end method
