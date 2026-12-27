.class public final Lcom/techno/technoui/themes/common/assist/AssistIntent;
.super Ljava/lang/Object;
.source "AssistIntent.java"

.method private constructor <init>()V
  .registers 1
  .prologue
  .line 9
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 10
    return-void
.end method

.method public static get(Landroid/content/Context;)Landroid/content/Intent;
  .registers 5
  .prologue
  .line 14
    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.intent.action.ASSIST"
    invoke-direct { v0, v1 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
  .line 15
    invoke-virtual { p0 }, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v1
    const/4 v2, 0
    invoke-virtual { v1, v0, v2 }, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;
    move-result-object v1
  .line 16
    if-eqz v1, :L0
    iget-object v2, v1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;
    if-nez v2, :L2
  :L0
  .line 17
    const/4 v0, 0
  :L1
  .line 20
    return-object v0
  :L2
  .line 19
    new-instance v2, Landroid/content/ComponentName;
    iget-object v3, v1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;
    iget-object v3, v3, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;
    iget-object v1, v1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;
    iget-object v1, v1, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;
    invoke-direct { v2, v3, v1 }, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { v0, v2 }, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;
    goto :L1
.end method
