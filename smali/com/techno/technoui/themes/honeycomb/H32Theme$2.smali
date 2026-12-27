.class public Lcom/techno/technoui/themes/honeycomb/H32Theme$2;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Host;
.source "H32Theme.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/honeycomb/H32Theme;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/honeycomb/H32Theme;

.method constructor <init>(Lcom/techno/technoui/themes/honeycomb/H32Theme;)V
  .registers 2
  .prologue
  .line 35
    iput-object p1, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme$2;->this$0:Lcom/techno/technoui/themes/honeycomb/H32Theme;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public closePanels()V
  .registers 3
  .prologue
    const/4 v1, 1
  .line 78
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme$2;->this$0:Lcom/techno/technoui/themes/honeycomb/H32Theme;
    iget-object v0, v0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->ppanel:Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme$2;->this$0:Lcom/techno/technoui/themes/honeycomb/H32Theme;
    iget-object v0, v0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->ppanel:Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->isOpen()Z
    move-result v0
    if-eqz v0, :L0
  .line 79
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme$2;->this$0:Lcom/techno/technoui/themes/honeycomb/H32Theme;
    iget-object v0, v0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->ppanel:Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->collapse()V
  :L0
  .line 81
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme$2;->this$0:Lcom/techno/technoui/themes/honeycomb/H32Theme;
    iget-object v0, v0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->panel:Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme$2;->this$0:Lcom/techno/technoui/themes/honeycomb/H32Theme;
    iget-object v0, v0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->panel:Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->isOpen()Z
    move-result v0
    if-eqz v0, :L1
  .line 82
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme$2;->this$0:Lcom/techno/technoui/themes/honeycomb/H32Theme;
    iget-object v0, v0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->panel:Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->collapse(Z)V
  :L1
  .line 84
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme$2;->this$0:Lcom/techno/technoui/themes/honeycomb/H32Theme;
    iget-object v0, v0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->recents:Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;
    if-eqz v0, :L2
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme$2;->this$0:Lcom/techno/technoui/themes/honeycomb/H32Theme;
    iget-object v0, v0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->recents:Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->isShowing()Z
    move-result v0
    if-eqz v0, :L2
  .line 85
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme$2;->this$0:Lcom/techno/technoui/themes/honeycomb/H32Theme;
    iget-object v0, v0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->recents:Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->hide(Z)V
  :L2
  .line 87
    return-void
.end method

.method public onKey(I)Z
  .registers 6
  .prologue
    const/4 v3, 3
    const/4 v1, 0
    const/4 v0, 1
  .line 38
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme$2;->this$0:Lcom/techno/technoui/themes/honeycomb/H32Theme;
    iget-object v2, v2, Lcom/techno/technoui/themes/honeycomb/H32Theme;->recents:Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;
    if-eqz v2, :L1
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme$2;->this$0:Lcom/techno/technoui/themes/honeycomb/H32Theme;
    iget-object v2, v2, Lcom/techno/technoui/themes/honeycomb/H32Theme;->recents:Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->isShowing()Z
    move-result v2
    if-eqz v2, :L1
  .line 39
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme$2;->this$0:Lcom/techno/technoui/themes/honeycomb/H32Theme;
    iget-object v2, v2, Lcom/techno/technoui/themes/honeycomb/H32Theme;->recents:Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;
    invoke-virtual { v2, v0 }, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->hide(Z)V
  .line 40
    if-ne p1, v3, :L1
  :L0
  .line 56
    return v0
  :L1
  .line 44
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme$2;->this$0:Lcom/techno/technoui/themes/honeycomb/H32Theme;
    iget-object v2, v2, Lcom/techno/technoui/themes/honeycomb/H32Theme;->ppanel:Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;
    if-eqz v2, :L2
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme$2;->this$0:Lcom/techno/technoui/themes/honeycomb/H32Theme;
    iget-object v2, v2, Lcom/techno/technoui/themes/honeycomb/H32Theme;->ppanel:Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->isOpen()Z
    move-result v2
    if-eqz v2, :L2
  .line 45
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme$2;->this$0:Lcom/techno/technoui/themes/honeycomb/H32Theme;
    iget-object v2, v2, Lcom/techno/technoui/themes/honeycomb/H32Theme;->ppanel:Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->collapse()V
  .line 46
    if-eq p1, v0, :L0
    move v0, v1
    goto :L0
  :L2
  .line 48
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme$2;->this$0:Lcom/techno/technoui/themes/honeycomb/H32Theme;
    iget-object v2, v2, Lcom/techno/technoui/themes/honeycomb/H32Theme;->panel:Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;
    if-eqz v2, :L3
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme$2;->this$0:Lcom/techno/technoui/themes/honeycomb/H32Theme;
    iget-object v2, v2, Lcom/techno/technoui/themes/honeycomb/H32Theme;->panel:Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->isOpen()Z
    move-result v2
    if-eqz v2, :L3
  .line 49
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme$2;->this$0:Lcom/techno/technoui/themes/honeycomb/H32Theme;
    iget-object v2, v2, Lcom/techno/technoui/themes/honeycomb/H32Theme;->panel:Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;
    invoke-virtual { v2, v0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->collapse(Z)V
  .line 50
    if-eq p1, v0, :L0
    move v0, v1
    goto :L0
  :L3
  .line 52
    if-ne p1, v3, :L4
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme$2;->this$0:Lcom/techno/technoui/themes/honeycomb/H32Theme;
    iget-object v2, v2, Lcom/techno/technoui/themes/honeycomb/H32Theme;->recents:Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;
    if-eqz v2, :L4
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme$2;->this$0:Lcom/techno/technoui/themes/honeycomb/H32Theme;
    iget-object v2, v2, Lcom/techno/technoui/themes/honeycomb/H32Theme;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v2 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v2
    const-string v3, "recents_use"
    invoke-interface { v2, v3, v0 }, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v2
    if-eqz v2, :L4
  .line 53
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme$2;->this$0:Lcom/techno/technoui/themes/honeycomb/H32Theme;
    iget-object v1, v1, Lcom/techno/technoui/themes/honeycomb/H32Theme;->recents:Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->show()V
    goto :L0
  :L4
    move v0, v1
  .line 56
    goto :L0
.end method

.method public openPanel()V
  .registers 3
  .prologue
  .line 61
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme$2;->this$0:Lcom/techno/technoui/themes/honeycomb/H32Theme;
    iget-object v0, v0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->recents:Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;
    if-eqz v0, :L0
  .line 62
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme$2;->this$0:Lcom/techno/technoui/themes/honeycomb/H32Theme;
    iget-object v0, v0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->recents:Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->hide(Z)V
  :L0
  .line 64
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme$2;->this$0:Lcom/techno/technoui/themes/honeycomb/H32Theme;
    iget-object v0, v0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->panel:Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;
    if-eqz v0, :L1
  .line 65
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme$2;->this$0:Lcom/techno/technoui/themes/honeycomb/H32Theme;
    iget-object v0, v0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->panel:Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->expand()V
  :L1
  .line 67
    return-void
.end method

.method public openRecents()V
  .registers 2
  .prologue
  .line 71
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme$2;->this$0:Lcom/techno/technoui/themes/honeycomb/H32Theme;
    iget-object v0, v0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->recents:Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;
    if-eqz v0, :L0
  .line 72
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme$2;->this$0:Lcom/techno/technoui/themes/honeycomb/H32Theme;
    iget-object v0, v0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->recents:Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->show()V
  :L0
  .line 74
    return-void
.end method
