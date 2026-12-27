.class public Lcom/techno/technoui/settings/interfaces/SoundsActivity$2;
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

.method constructor <init>(Lcom/techno/technoui/settings/interfaces/SoundsActivity;)V
  .registers 2
  .prologue
  .line 51
    iput-object p1, p0, Lcom/techno/technoui/settings/interfaces/SoundsActivity$2;->this$0:Lcom/techno/technoui/settings/interfaces/SoundsActivity;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onPreferenceChange(Landroid/preference/Preference;Ljava/lang/Object;)Z
  .registers 7
  .prologue
    const/4 v3, 1
  .line 55
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/SoundsActivity$2;->this$0:Lcom/techno/technoui/settings/interfaces/SoundsActivity;
    invoke-virtual { v0 }, Lcom/techno/technoui/settings/interfaces/SoundsActivity;->getPreferenceManager()Landroid/preference/PreferenceManager;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/preference/PreferenceManager;->getSharedPreferences()Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "sounds_pack"
    invoke-static { p2 }, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v2
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences$Editor;->commit()Z
  .line 56
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/SoundsActivity$2;->this$0:Lcom/techno/technoui/settings/interfaces/SoundsActivity;
    const-string v1, "unlock"
    const-string v2, "default"
    invoke-static { v0, v1, v2, v3 }, Lcom/techno/technoui/themes/common/sound/SoundFx;->play(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V
  .line 57
    return v3
.end method
