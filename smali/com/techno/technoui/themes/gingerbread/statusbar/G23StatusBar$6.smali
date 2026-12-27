.class public Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$6;
.super Landroid/location/GnssStatus$Callback;
.source "G23StatusBar.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->startGps()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;

.method constructor <init>(Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;)V
  .registers 2
  .prologue
  .line 1304
    iput-object p1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$6;->this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;
    invoke-direct { p0 }, Landroid/location/GnssStatus$Callback;-><init>()V
    return-void
.end method

.method public onFirstFix(I)V
  .registers 5
  .prologue
  .line 1313
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$6;->this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;
    iget-object v0, v0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->gps:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;
    const-string v1, "stat_sys_gps_on"
    const/4 v2, 0
    invoke-virtual { v0, v1, v2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;->set(Ljava/lang/String;I)V
  .line 1314
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$6;->this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;
    iget-object v0, v0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->gps:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;->visible(Z)V
  .line 1315
    return-void
.end method

.method public onStarted()V
  .registers 4
  .prologue
  .line 1307
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$6;->this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;
    iget-object v0, v0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->gps:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;
    const-string v1, "stat_sys_gps_acquiring_anim"
    const/4 v2, 0
    invoke-virtual { v0, v1, v2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;->set(Ljava/lang/String;I)V
  .line 1308
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$6;->this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;
    iget-object v0, v0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->gps:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;->visible(Z)V
  .line 1309
    return-void
.end method

.method public onStopped()V
  .registers 3
  .prologue
  .line 1319
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$6;->this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;
    iget-object v0, v0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->gps:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;->visible(Z)V
  .line 1320
    return-void
.end method
