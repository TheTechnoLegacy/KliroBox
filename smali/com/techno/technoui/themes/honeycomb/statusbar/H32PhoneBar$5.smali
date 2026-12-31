.class public Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar$5;
.super Landroid/telephony/PhoneStateListener;
.source "H32PhoneBar.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;

.method constructor <init>(Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;)V
  .registers 2
  .prologue
  .line 996
    iput-object p1, p0, Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar$5;->this$0:Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;
    invoke-direct { p0 }, Landroid/telephony/PhoneStateListener;-><init>()V
    return-void
.end method

.method public onDataActivity(I)V
  .registers 3
  .prologue
  .line 1019
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar$5;->this$0:Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;
    iput p1, v0, Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;->dataActivity:I
  .line 1020
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar$5;->this$0:Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;->updateDataIcon()V
  .line 1021
    return-void
.end method

.method public onDataConnectionStateChanged(II)V
  .registers 4
  .prologue
  .line 1012
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar$5;->this$0:Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;
    iput p1, v0, Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;->dataState:I
  .line 1013
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar$5;->this$0:Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;
    iput p2, v0, Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;->netType:I
  .line 1014
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar$5;->this$0:Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;->updateDataIcon()V
  .line 1015
    return-void
.end method

.method public onServiceStateChanged(Landroid/telephony/ServiceState;)V
  .registers 3
  .prologue
  .line 1005
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar$5;->this$0:Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;
    iput-object p1, v0, Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;->serviceState:Landroid/telephony/ServiceState;
  .line 1006
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar$5;->this$0:Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;->updateSignalStrength()V
  .line 1007
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar$5;->this$0:Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;->updateDataIcon()V
  .line 1008
    return-void
.end method

.method public onSignalStrengthsChanged(Landroid/telephony/SignalStrength;)V
  .registers 3
  .prologue
  .line 999
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar$5;->this$0:Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;
    iput-object p1, v0, Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;->signalStrength:Landroid/telephony/SignalStrength;
  .line 1000
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar$5;->this$0:Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;->updateSignalStrength()V
  .line 1001
    return-void
.end method
