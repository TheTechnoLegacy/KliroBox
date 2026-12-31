.class public Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$3;
.super Ljava/lang/Object;
.implements Landroid/content/DialogInterface$OnClickListener;
.source "QsSettingsActivity.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->resetTiles()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;

.method constructor <init>(Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;)V
  .registers 2
  .prologue
  .line 270
    iput-object p1, p0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$3;->this$0:Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
  .registers 5
  .prologue
  .line 272
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$3;->this$0:Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/quicksettings/QsCfg;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "qs_tiles"
    invoke-interface { v0, v1 }, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences$Editor;->commit()Z
  .line 273
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$3;->this$0:Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;
    invoke-virtual { v0 }, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->genTiles()V
  .line 274
    return-void
.end method
