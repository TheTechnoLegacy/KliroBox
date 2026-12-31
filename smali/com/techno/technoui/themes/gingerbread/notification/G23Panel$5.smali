.class public Lcom/techno/technoui/themes/gingerbread/notification/G23Panel$5;
.super Landroid/content/BroadcastReceiver;
.source "G23Panel.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;

.method constructor <init>(Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;)V
  .registers 2
  .prologue
  .line 277
    iput-object p1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel$5;->this$0:Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;
    invoke-direct { p0 }, Landroid/content/BroadcastReceiver;-><init>()V
    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
  .registers 8
  .prologue
    const/4 v4, 0
  .line 280
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel$5;->this$0:Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;
    const-string v1, "showSpn"
    invoke-virtual { p2, v1, v4 }, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z
    move-result v1
    const-string v2, "spn"
    invoke-virtual { p2, v2 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    const-string v3, "showPlmn"
  .line 281
    invoke-virtual { p2, v3, v4 }, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z
    move-result v3
    const-string v4, "plmn"
    invoke-virtual { p2, v4 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
  .line 280
    invoke-virtual { v0, v1, v2, v3, v4 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->updateNetworkName(ZLjava/lang/String;ZLjava/lang/String;)V
  .line 282
    return-void
.end method
