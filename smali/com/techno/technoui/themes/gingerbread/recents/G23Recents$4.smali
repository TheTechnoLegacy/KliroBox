.class public Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$4;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "G23Recents.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->hide(Z)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$d:Landroid/app/Dialog;

.method constructor <init>(Landroid/app/Dialog;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 2
  .prologue
  .line 304
    iput-object p1, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$4;->val$d:Landroid/app/Dialog;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 2
  :L0
  .prologue
  .line 307
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$4;->val$d:Landroid/app/Dialog;
    if-eqz v0, :L1
  .line 308
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$4;->val$d:Landroid/app/Dialog;
    invoke-virtual { v0 }, Landroid/app/Dialog;->dismiss()V
  :L1
  .line 313
    return-void
  :L2
  .line 310
    move-exception v0
    goto :L1
.end method
