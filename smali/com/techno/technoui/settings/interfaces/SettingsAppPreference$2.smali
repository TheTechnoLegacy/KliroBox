.class Lcom/techno/technoui/settings/interfaces/SettingsAppPreference$2;
.super Ljava/lang/Object;
.implements Landroid/content/DialogInterface$OnClickListener;
.source "SettingsAppPreference.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/settings/interfaces/SettingsAppPreference;->onClick()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/settings/interfaces/SettingsAppPreference;

.field final synthetic val$apps:Ljava/util/List;

.field final synthetic val$c:Landroid/content/Context;

.method constructor <init>(Lcom/techno/technoui/settings/interfaces/SettingsAppPreference;Ljava/util/List;Landroid/content/Context;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 82
    iput-object p1, p0, Lcom/techno/technoui/settings/interfaces/SettingsAppPreference$2;->this$0:Lcom/techno/technoui/settings/interfaces/SettingsAppPreference;
    iput-object p2, p0, Lcom/techno/technoui/settings/interfaces/SettingsAppPreference$2;->val$apps:Ljava/util/List;
    iput-object p3, p0, Lcom/techno/technoui/settings/interfaces/SettingsAppPreference$2;->val$c:Landroid/content/Context;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
  .registers 6
  .prologue
  .line 85
    const/4 v0, 0
  .line 86
    if-lez p2, :L0
  .line 87
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/SettingsAppPreference$2;->val$apps:Ljava/util/List;
    add-int/lit8 v1, p2, -1
    invoke-interface { v0, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/content/pm/ResolveInfo;
  .line 88
    new-instance v1, Landroid/content/ComponentName;
    iget-object v2, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;
    iget-object v2, v2, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;
    iget-object v0, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;
    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;
    invoke-direct { v1, v2, v0 }, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { v1 }, Landroid/content/ComponentName;->flattenToString()Ljava/lang/String;
    move-result-object v0
  :L0
  .line 90
    iget-object v1, p0, Lcom/techno/technoui/settings/interfaces/SettingsAppPreference$2;->val$c:Landroid/content/Context;
    invoke-static { v1 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    invoke-interface { v1 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    const-string v2, "settings_button_app"
    invoke-interface { v1, v2, v0 }, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences$Editor;->apply()V
  .line 91
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/SettingsAppPreference$2;->this$0:Lcom/techno/technoui/settings/interfaces/SettingsAppPreference;
    invoke-static { v0 }, Lcom/techno/technoui/settings/interfaces/SettingsAppPreference;->access$000(Lcom/techno/technoui/settings/interfaces/SettingsAppPreference;)V
  .line 92
    return-void
.end method
