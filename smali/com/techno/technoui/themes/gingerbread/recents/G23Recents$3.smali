.class public Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$3;
.super Landroid/app/Dialog;
.source "G23Recents.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->showOld(Landroid/accessibilityservice/AccessibilityService;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.method constructor <init>(Landroid/content/Context;)V
  .registers 2
  .prologue
  .line 242
    invoke-direct { p0, p1 }, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V
    return-void
.end method

.method public onBackPressed()V
  .registers 1
  .prologue
  .line 245
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$3;->hide()V
  .line 246
    return-void
.end method
