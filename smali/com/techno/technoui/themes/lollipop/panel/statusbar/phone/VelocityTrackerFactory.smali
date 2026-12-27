.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/VelocityTrackerFactory;
.super Ljava/lang/Object;
.source "VelocityTrackerFactory.java"

.field public final static NOISY_IMPL:Ljava/lang/String; = "noisy"

.field public final static PLATFORM_IMPL:Ljava/lang/String; = "platform"

.method public constructor <init>()V
  .registers 1
  .prologue
  .line 28
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static obtain(Landroid/content/Context;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/VelocityTrackerInterface;
  .registers 5
  .prologue
  .line 34
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$string;->velocity_tracker_impl:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;
    move-result-object v1
  .line 35
    const/4 v0, -1
    invoke-virtual { v1 }, Ljava/lang/String;->hashCode()I
    move-result v2
    sparse-switch v2, :L6
  :L0
    packed-switch v0, :L7
  .line 41
    new-instance v0, Ljava/lang/IllegalStateException;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "Invalid tracker: "
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
  :L1
  .line 35
    const-string v2, "noisy"
    invoke-virtual { v1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L0
    const/4 v0, 0
    goto :L0
  :L2
    const-string v2, "platform"
    invoke-virtual { v1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L0
    const/4 v0, 1
    goto :L0
  :L3
  .line 37
    invoke-static { }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NoisyVelocityTracker;->obtain()Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NoisyVelocityTracker;
    move-result-object v0
  :L4
  .line 39
    return-object v0
  :L5
    invoke-static { }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PlatformVelocityTracker;->obtain()Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PlatformVelocityTracker;
    move-result-object v0
    goto :L4
  .line 35
  :L6
  .sparse-switch
    104998702 -> :L1
    1874684019 -> :L2
  .end sparse-switch
  :L7
  .packed-switch 0
    :L3
    :L5
  .end packed-switch
.end method
