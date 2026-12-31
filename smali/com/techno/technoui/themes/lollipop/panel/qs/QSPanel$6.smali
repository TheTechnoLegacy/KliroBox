.class public Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$6;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "QSPanel.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->handleShowDetailImpl(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Record;ZII)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;

.field final synthetic val$settingsIntent:Landroid/content/Intent;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;Landroid/content/Intent;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 364
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$6;->this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$6;->val$settingsIntent:Landroid/content/Intent;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 4
  .prologue
  .line 367
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$6;->this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->access$900(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/QSTileHost;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$6;->val$settingsIntent:Landroid/content/Intent;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/QSTileHost;->startSettingsActivity(Landroid/content/Intent;)V
  .line 368
    return-void
.end method
