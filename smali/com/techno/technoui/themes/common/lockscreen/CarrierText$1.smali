.class public Lcom/techno/technoui/themes/common/lockscreen/CarrierText$1;
.super Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitorCallback;
.source "CarrierText.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/common/lockscreen/CarrierText;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field private mPlmn:Ljava/lang/CharSequence;

.field private mSimState:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;

.field private mSpn:Ljava/lang/CharSequence;

.field final synthetic this$0:Lcom/techno/technoui/themes/common/lockscreen/CarrierText;

.method constructor <init>(Lcom/techno/technoui/themes/common/lockscreen/CarrierText;)V
  .registers 2
  .prologue
  .line 31
    iput-object p1, p0, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$1;->this$0:Lcom/techno/technoui/themes/common/lockscreen/CarrierText;
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitorCallback;-><init>()V
    return-void
.end method

.method public onRefreshCarrierInfo(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V
  .registers 7
  .prologue
  .line 38
    iput-object p1, p0, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$1;->mPlmn:Ljava/lang/CharSequence;
  .line 39
    iput-object p2, p0, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$1;->mSpn:Ljava/lang/CharSequence;
  .line 40
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$1;->this$0:Lcom/techno/technoui/themes/common/lockscreen/CarrierText;
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$1;->mSimState:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    iget-object v2, p0, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$1;->mPlmn:Ljava/lang/CharSequence;
    iget-object v3, p0, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$1;->mSpn:Ljava/lang/CharSequence;
    invoke-virtual { v0, v1, v2, v3 }, Lcom/techno/technoui/themes/common/lockscreen/CarrierText;->updateCarrierText(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V
  .line 41
    return-void
.end method

.method public onSimStateChanged(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;)V
  .registers 6
  .prologue
  .line 45
    iput-object p1, p0, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$1;->mSimState:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
  .line 46
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$1;->this$0:Lcom/techno/technoui/themes/common/lockscreen/CarrierText;
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$1;->mSimState:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    iget-object v2, p0, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$1;->mPlmn:Ljava/lang/CharSequence;
    iget-object v3, p0, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$1;->mSpn:Ljava/lang/CharSequence;
    invoke-virtual { v0, v1, v2, v3 }, Lcom/techno/technoui/themes/common/lockscreen/CarrierText;->updateCarrierText(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V
  .line 47
    return-void
.end method
