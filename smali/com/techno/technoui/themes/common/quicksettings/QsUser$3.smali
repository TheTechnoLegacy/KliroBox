.class public Lcom/techno/technoui/themes/common/quicksettings/QsUser$3;
.super Ljava/lang/Object;
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;
.source "QsUser.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/quicksettings/QsUser;->register(Landroid/content/Context;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$app:Landroid/content/Context;

.method constructor <init>(Landroid/content/Context;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 2
  .prologue
  .line 69
    iput-object p1, p0, Lcom/techno/technoui/themes/common/quicksettings/QsUser$3;->val$app:Landroid/content/Context;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
  .registers 4
  .prologue
  .line 71
    const-string v0, "qs_default_avatar"
    invoke-virtual { v0, p2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
  .line 72
    iget-object v0, p0, Lcom/techno/technoui/themes/common/quicksettings/QsUser$3;->val$app:Landroid/content/Context;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/quicksettings/QsUser;->refreshAll(Landroid/content/Context;)V
  :L0
  .line 74
    return-void
.end method
