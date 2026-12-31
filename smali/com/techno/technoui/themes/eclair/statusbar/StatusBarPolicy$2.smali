.class Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy$2;
.super Landroid/telephony/PhoneStateListener;
.source "StatusBarPolicy.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;

.method constructor <init>(Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;)V
  .registers 2
  .prologue
  .line 201
    iput-object p1, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy$2;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;
    invoke-direct { p0 }, Landroid/telephony/PhoneStateListener;-><init>()V
    return-void
.end method

.method public onDataActivity(I)V
  .registers 3
  .prologue
  .line 223
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy$2;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;
    invoke-static { v0, p1 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->access$1302(Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;I)I
  .line 224
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy$2;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;
    invoke-static { v0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->access$900(Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;)V
  .line 225
    return-void
.end method

.method public onDataConnectionStateChanged(II)V
  .registers 4
  .prologue
  .line 217
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy$2;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;
    invoke-static { v0, p1 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->access$1202(Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;I)I
  .line 218
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy$2;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;
    invoke-static { v0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->access$900(Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;)V
  .line 219
    return-void
.end method

.method public onServiceStateChanged(Landroid/telephony/ServiceState;)V
  .registers 3
  .prologue
  .line 210
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy$2;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;
    invoke-static { v0, p1 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->access$1102(Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;Landroid/telephony/ServiceState;)Landroid/telephony/ServiceState;
  .line 211
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy$2;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;
    invoke-static { v0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->access$800(Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;)V
  .line 212
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy$2;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;
    invoke-static { v0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->access$900(Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;)V
  .line 213
    return-void
.end method

.method public onSignalStrengthsChanged(Landroid/telephony/SignalStrength;)V
  .registers 3
  .prologue
  .line 204
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy$2;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;
    invoke-static { v0, p1 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->access$1002(Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;Landroid/telephony/SignalStrength;)Landroid/telephony/SignalStrength;
  .line 205
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy$2;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;
    invoke-static { v0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->access$800(Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;)V
  .line 206
    return-void
.end method
