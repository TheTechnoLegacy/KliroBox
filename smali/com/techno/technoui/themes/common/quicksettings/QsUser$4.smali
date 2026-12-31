.class public Lcom/techno/technoui/themes/common/quicksettings/QsUser$4;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "QsUser.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/quicksettings/QsUser;->reload(Landroid/content/Context;)V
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
  .line 86
    iput-object p1, p0, Lcom/techno/technoui/themes/common/quicksettings/QsUser$4;->val$app:Landroid/content/Context;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .catch Ljava/lang/Throwable; { :L0 .. :L2 } :L3
  .registers 3
  :L0
  .prologue
  .line 89
    iget-object v0, p0, Lcom/techno/technoui/themes/common/quicksettings/QsUser$4;->val$app:Landroid/content/Context;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/quicksettings/QsUser;->name(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v0
  .line 90
    iget-object v1, p0, Lcom/techno/technoui/themes/common/quicksettings/QsUser$4;->val$app:Landroid/content/Context;
    invoke-static { v1 }, Lcom/techno/technoui/themes/common/quicksettings/QsUser;->photo(Landroid/content/Context;)Landroid/graphics/Bitmap;
    move-result-object v1
  .line 91
    if-eqz v0, :L1
  .line 92
    sput-object v0, Lcom/techno/technoui/themes/common/quicksettings/QsUser;->cachedName:Ljava/lang/String;
  :L1
  .line 94
    if-eqz v1, :L2
  .line 95
    sput-object v1, Lcom/techno/technoui/themes/common/quicksettings/QsUser;->cachedPhoto:Landroid/graphics/Bitmap;
  :L2
  .line 99
    const/4 v0, 0
    sput-boolean v0, Lcom/techno/technoui/themes/common/quicksettings/QsUser;->loading:Z
  .line 100
    iget-object v0, p0, Lcom/techno/technoui/themes/common/quicksettings/QsUser$4;->val$app:Landroid/content/Context;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/quicksettings/QsUser;->refreshAll(Landroid/content/Context;)V
  .line 101
    return-void
  :L3
  .line 97
    move-exception v0
    goto :L2
.end method
