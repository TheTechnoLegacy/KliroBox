.class Lcom/techno/technoui/settings/interfaces/SettingsAppPreference$1;
.super Landroid/widget/ArrayAdapter;
.source "SettingsAppPreference.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/settings/interfaces/SettingsAppPreference;->onClick()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Landroid/widget/ArrayAdapter",
    "<",
    "Ljava/lang/CharSequence;",
    ">;"
  }
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/settings/interfaces/SettingsAppPreference;

.field final synthetic val$apps:Ljava/util/List;

.field final synthetic val$d:F

.field final synthetic val$pm:Landroid/content/pm/PackageManager;

.method constructor <init>(Lcom/techno/technoui/settings/interfaces/SettingsAppPreference;Landroid/content/Context;ILjava/util/List;Landroid/content/pm/PackageManager;Ljava/util/List;F)V
  .registers 8
  .prologue
  .line 61
    iput-object p1, p0, Lcom/techno/technoui/settings/interfaces/SettingsAppPreference$1;->this$0:Lcom/techno/technoui/settings/interfaces/SettingsAppPreference;
    iput-object p5, p0, Lcom/techno/technoui/settings/interfaces/SettingsAppPreference$1;->val$pm:Landroid/content/pm/PackageManager;
    iput-object p6, p0, Lcom/techno/technoui/settings/interfaces/SettingsAppPreference$1;->val$apps:Ljava/util/List;
    iput p7, p0, Lcom/techno/technoui/settings/interfaces/SettingsAppPreference$1;->val$d:F
    invoke-direct { p0, p2, p3, p4 }, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V
    return-void
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
  .catch Ljava/lang/Throwable; { :L1 .. :L2 } :L5
  .registers 11
  .prologue
    const/4 v6, 0
    const/4 v5, 0
  .line 64
    invoke-super { p0, p1, p2, p3 }, Landroid/widget/ArrayAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
  .line 65
    if-nez p1, :L4
    iget-object v1, p0, Lcom/techno/technoui/settings/interfaces/SettingsAppPreference$1;->val$pm:Landroid/content/pm/PackageManager;
    invoke-virtual { v1 }, Landroid/content/pm/PackageManager;->getDefaultActivityIcon()Landroid/graphics/drawable/Drawable;
    move-result-object v1
  :L0
  .line 66
    if-nez p1, :L3
  :L1
  .line 68
    iget-object v2, p0, Lcom/techno/technoui/settings/interfaces/SettingsAppPreference$1;->val$pm:Landroid/content/pm/PackageManager;
    new-instance v3, Landroid/content/Intent;
    const-string v4, "android.settings.SETTINGS"
    invoke-direct { v3, v4 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    const/4 v4, 0
    invoke-virtual { v2, v3, v4 }, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;
    move-result-object v2
    iget-object v3, p0, Lcom/techno/technoui/settings/interfaces/SettingsAppPreference$1;->val$pm:Landroid/content/pm/PackageManager;
    invoke-virtual { v2, v3 }, Landroid/content/pm/ResolveInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;
  :L2
    move-result-object v1
  :L3
  .line 73
    const/high16 v2, 0x42000000
    iget v3, p0, Lcom/techno/technoui/settings/interfaces/SettingsAppPreference$1;->val$d:F
    mul-float/2addr v2, v3
    invoke-static { v2 }, Ljava/lang/Math;->round(F)I
    move-result v2
  .line 74
    invoke-virtual { v1, v5, v5, v2, v2 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  .line 75
    invoke-virtual { v0, v1, v6, v6, v6 }, Landroid/widget/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
  .line 76
    const/high16 v1, 0x41400000
    iget v2, p0, Lcom/techno/technoui/settings/interfaces/SettingsAppPreference$1;->val$d:F
    mul-float/2addr v1, v2
    invoke-static { v1 }, Ljava/lang/Math;->round(F)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V
  .line 77
    return-object v0
  :L4
  .line 65
    iget-object v1, p0, Lcom/techno/technoui/settings/interfaces/SettingsAppPreference$1;->val$apps:Ljava/util/List;
    add-int/lit8 v2, p1, -1
    invoke-interface { v1, v2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/content/pm/ResolveInfo;
    iget-object v2, p0, Lcom/techno/technoui/settings/interfaces/SettingsAppPreference$1;->val$pm:Landroid/content/pm/PackageManager;
    invoke-virtual { v1, v2 }, Landroid/content/pm/ResolveInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    goto :L0
  :L5
  .line 69
    move-exception v2
    goto :L3
.end method
