.class public Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$5;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "G23Recents.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.method constructor <init>()V
  .registers 1
  .prologue
  .line 384
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 4
  .prologue
  .line 387
    invoke-virtual { p1 }, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v0
  .line 388
    instance-of v1, v0, Landroid/content/Intent;
    if-eqz v1, :L1
    sget-object v1, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->svc:Landroid/accessibilityservice/AccessibilityService;
    if-eqz v1, :L1
  :L0
  .line 390
    sget-object v1, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->svc:Landroid/accessibilityservice/AccessibilityService;
    check-cast v0, Landroid/content/Intent;
    invoke-virtual { v1, v0 }, Landroid/accessibilityservice/AccessibilityService;->startActivity(Landroid/content/Intent;)V
  :L1
  .line 395
    const/4 v0, 1
    invoke-static { v0 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->hide(Z)V
  .line 396
    return-void
  :L2
  .line 391
    move-exception v0
    goto :L1
.end method
