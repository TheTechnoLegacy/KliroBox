.class public Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$1;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$InfoCallback;
.source "KeyguardStatusViewManager41.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;

.method constructor <init>(Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;)V
  .registers 2
  .prologue
  .line 627
    iput-object p1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$1;->this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClockVisibilityChanged()V
  .registers 1
  .prologue
  .line 660
    return-void
.end method

.method public onDeviceProvisioned()V
  .registers 1
  .prologue
  .line 664
    return-void
.end method

.method public onPhoneStateChanged(I)V
  .registers 3
  .prologue
  .line 653
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$1;->this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;
    iput p1, v0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mPhoneState:I
  .line 654
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$1;->this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;
    invoke-static { v0, p1 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->access$1100(Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;I)V
  .line 655
    return-void
.end method

.method public onRefreshBatteryInfo(ZZI)V
  .registers 8
  .prologue
  .line 631
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$1;->this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;
    invoke-static { v0, p1 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->access$402(Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;Z)Z
  .line 632
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$1;->this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;
    invoke-static { v0, p2 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->access$502(Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;Z)Z
  .line 633
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$1;->this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;
    invoke-static { v0, p3 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->access$602(Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;I)I
  .line 634
    new-instance v0, Lcom/techno/technoui/themes/common/lockscreen/MutableInt;
    const/4 v1, 0
    invoke-direct { v0, v1 }, Lcom/techno/technoui/themes/common/lockscreen/MutableInt;-><init>(I)V
  .line 635
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$1;->this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;
    const/16 v2, 15
    iget-object v3, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$1;->this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;
    invoke-static { v3, v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->access$100(Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;Lcom/techno/technoui/themes/common/lockscreen/MutableInt;)Ljava/lang/CharSequence;
    move-result-object v0
    invoke-static { v1, v2, v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->access$700(Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;ILjava/lang/CharSequence;)V
  .line 636
    return-void
.end method

.method public onRefreshCarrierInfo(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V
  .registers 5
  .prologue
  .line 643
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$1;->this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;
    invoke-static { v0, p1 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->access$802(Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
  .line 644
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$1;->this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;
    invoke-static { v0, p2 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->access$902(Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
  .line 645
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$1;->this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$1;->this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;
    iget-object v1, v1, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mSimState:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->access$1000(Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;)V
  .line 646
    return-void
.end method

.method public onRingerModeChanged(I)V
  .registers 2
  .prologue
  .line 650
    return-void
.end method

.method public onTimeChanged()V
  .registers 2
  .prologue
  .line 639
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$1;->this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->refreshDate()V
  .line 640
    return-void
.end method
