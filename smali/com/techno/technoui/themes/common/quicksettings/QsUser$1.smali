.class public Lcom/techno/technoui/themes/common/quicksettings/QsUser$1;
.super Landroid/database/ContentObserver;
.source "QsUser.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/quicksettings/QsUser;->register(Landroid/content/Context;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$app:Landroid/content/Context;

.method constructor <init>(Landroid/os/Handler;Landroid/content/Context;)V
  .registers 3
  .prologue
  .line 51
    iput-object p2, p0, Lcom/techno/technoui/themes/common/quicksettings/QsUser$1;->val$app:Landroid/content/Context;
    invoke-direct { p0, p1 }, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V
    return-void
.end method

.method public onChange(Z)V
  .registers 3
  .prologue
  .line 54
    iget-object v0, p0, Lcom/techno/technoui/themes/common/quicksettings/QsUser$1;->val$app:Landroid/content/Context;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/quicksettings/QsUser;->reload(Landroid/content/Context;)V
  .line 55
    return-void
.end method
