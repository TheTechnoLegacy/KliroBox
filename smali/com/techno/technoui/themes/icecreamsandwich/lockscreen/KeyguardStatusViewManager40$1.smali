.class public Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$1;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$InfoCallback;
.source "KeyguardStatusViewManager40.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;

.method constructor <init>(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;)V
  .registers 2
  .prologue
  .line 620
    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$1;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClockVisibilityChanged()V
  .registers 1
  .prologue
  .line 653
    return-void
.end method

.method public onDeviceProvisioned()V
  .registers 1
  .prologue
  .line 657
    return-void
.end method

.method public onPhoneStateChanged(I)V
  .registers 3
  .prologue
  .line 646
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$1;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;
    iput p1, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mPhoneState:I
  .line 647
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$1;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;
    invoke-static { v0, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->access$1100(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;I)V
  .line 648
    return-void
.end method

.method public onRefreshBatteryInfo(ZZI)V
  .registers 8
  .prologue
  .line 624
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$1;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;
    invoke-static { v0, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->access$402(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;Z)Z
  .line 625
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$1;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;
    invoke-static { v0, p2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->access$502(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;Z)Z
  .line 626
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$1;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;
    invoke-static { v0, p3 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->access$602(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;I)I
  .line 627
    new-instance v0, Lcom/techno/technoui/themes/common/lockscreen/MutableInt;
    const/4 v1, 0
    invoke-direct { v0, v1 }, Lcom/techno/technoui/themes/common/lockscreen/MutableInt;-><init>(I)V
  .line 628
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$1;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;
    const/16 v2, 15
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$1;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;
    invoke-static { v3, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->access$100(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;Lcom/techno/technoui/themes/common/lockscreen/MutableInt;)Ljava/lang/CharSequence;
    move-result-object v0
    invoke-static { v1, v2, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->access$700(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;ILjava/lang/CharSequence;)V
  .line 629
    return-void
.end method

.method public onRefreshCarrierInfo(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V
  .registers 5
  .prologue
  .line 636
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$1;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;
    invoke-static { v0, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->access$802(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
  .line 637
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$1;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;
    invoke-static { v0, p2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->access$902(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
  .line 638
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$1;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$1;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;
    iget-object v1, v1, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mSimState:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->access$1000(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;)V
  .line 639
    return-void
.end method

.method public onRingerModeChanged(I)V
  .registers 2
  .prologue
  .line 643
    return-void
.end method

.method public onTimeChanged()V
  .registers 2
  .prologue
  .line 632
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$1;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->refreshDate()V
  .line 633
    return-void
.end method
