.class public Lcom/techno/technoui/settings/interfaces/SoundsActivity$1;
.super Ljava/lang/Object;
.implements Landroid/preference/Preference$OnPreferenceChangeListener;
.source "SoundsActivity.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/settings/interfaces/SoundsActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/settings/interfaces/SoundsActivity;

.field final synthetic val$ev:Ljava/lang/String;

.method constructor <init>(Lcom/techno/technoui/settings/interfaces/SoundsActivity;Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 31
    iput-object p1, p0, Lcom/techno/technoui/settings/interfaces/SoundsActivity$1;->this$0:Lcom/techno/technoui/settings/interfaces/SoundsActivity;
    iput-object p2, p0, Lcom/techno/technoui/settings/interfaces/SoundsActivity$1;->val$ev:Ljava/lang/String;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onPreferenceChange(Landroid/preference/Preference;Ljava/lang/Object;)Z
  .registers 7
  .prologue
    const/4 v0, 1
  .line 34
    invoke-static { p2 }, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v1
  .line 35
    const-string v2, "custom"
    invoke-virtual { v2, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L1
  .line 36
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/SoundsActivity$1;->this$0:Lcom/techno/technoui/settings/interfaces/SoundsActivity;
    iget-object v1, p0, Lcom/techno/technoui/settings/interfaces/SoundsActivity$1;->val$ev:Ljava/lang/String;
    iput-object v1, v0, Lcom/techno/technoui/settings/interfaces/SoundsActivity;->pending:Ljava/lang/String;
  .line 37
    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.intent.action.OPEN_DOCUMENT"
    invoke-direct { v0, v1 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
  .line 38
    const-string v1, "android.intent.category.OPENABLE"
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;
  .line 39
    const-string v1, "audio/*"
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;
  .line 40
    iget-object v1, p0, Lcom/techno/technoui/settings/interfaces/SoundsActivity$1;->this$0:Lcom/techno/technoui/settings/interfaces/SoundsActivity;
    const/16 v2, 91
    invoke-virtual { v1, v0, v2 }, Lcom/techno/technoui/settings/interfaces/SoundsActivity;->startActivityForResult(Landroid/content/Intent;I)V
  .line 41
    const/4 v0, 0
  :L0
  .line 44
    return v0
  :L1
  .line 43
    iget-object v2, p0, Lcom/techno/technoui/settings/interfaces/SoundsActivity$1;->this$0:Lcom/techno/technoui/settings/interfaces/SoundsActivity;
    iget-object v3, p0, Lcom/techno/technoui/settings/interfaces/SoundsActivity$1;->val$ev:Ljava/lang/String;
    invoke-static { v2, v3, v1, v0 }, Lcom/techno/technoui/themes/common/sound/SoundFx;->play(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V
    goto :L0
.end method
