.class public Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView$1;
.super Landroid/content/BroadcastReceiver;
.source "G23StatusBar.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;

.method constructor <init>(Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;)V
  .registers 2
  .prologue
  .line 426
    iput-object p1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView$1;->this$1:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;
    invoke-direct { p0 }, Landroid/content/BroadcastReceiver;-><init>()V
    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
  .registers 4
  .prologue
  .line 429
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView$1;->this$1:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;->updateDate()V
  .line 430
    return-void
.end method
