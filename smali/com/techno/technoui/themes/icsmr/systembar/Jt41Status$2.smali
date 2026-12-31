.class Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$2;
.super Landroid/telephony/PhoneStateListener;
.source "Jt41Status.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status;

.method constructor <init>(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status;)V
  .registers 2
  .prologue
  .line 123
    iput-object p1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$2;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status;
    invoke-direct { p0 }, Landroid/telephony/PhoneStateListener;-><init>()V
    return-void
.end method

.method public onDataActivity(I)V
  .registers 6
  .prologue
    const/4 v2, 3
    const/4 v1, 2
    const/4 v0, 1
  .line 133
    iget-object v3, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$2;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status;
    if-ne p1, v0, :L1
  :L0
  .line 134
    iput v0, v3, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status;->dir:I
  .line 135
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$2;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status;->refresh()V
  .line 136
    return-void
  :L1
  .line 133
    if-ne p1, v1, :L2
    move v0, v1
    goto :L0
  :L2
  .line 134
    if-ne p1, v2, :L3
    move v0, v2
    goto :L0
  :L3
    const/4 v0, 0
    goto :L0
.end method

.method public onDataConnectionStateChanged(II)V
  .registers 4
  .prologue
  .line 140
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$2;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status;->pollNetwork()V
  .line 141
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$2;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status;->refresh()V
  .line 142
    return-void
.end method

.method public onServiceStateChanged(Landroid/telephony/ServiceState;)V
  .registers 4
  .prologue
  .line 146
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$2;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status;
    invoke-virtual { p1 }, Landroid/telephony/ServiceState;->getState()I
    move-result v0
    if-eqz v0, :L1
    const/4 v0, 1
  :L0
    iput-boolean v0, v1, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status;->noService:Z
  .line 147
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$2;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status;
    invoke-virtual { p1 }, Landroid/telephony/ServiceState;->getRoaming()Z
    move-result v1
    iput-boolean v1, v0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status;->roaming:Z
  .line 148
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$2;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status;->pollNetwork()V
  .line 149
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$2;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status;->refresh()V
  .line 150
    return-void
  :L1
  .line 146
    const/4 v0, 0
    goto :L0
.end method

.method public onSignalStrengthsChanged(Landroid/telephony/SignalStrength;)V
  .registers 4
  .prologue
  .line 126
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$2;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status;
    invoke-virtual { p1 }, Landroid/telephony/SignalStrength;->getLevel()I
    move-result v1
    iput v1, v0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status;->sigLevel:I
  .line 127
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$2;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status;->pollNetwork()V
  .line 128
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$2;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status;->refresh()V
  .line 129
    return-void
.end method
