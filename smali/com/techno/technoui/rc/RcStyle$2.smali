.class Lcom/techno/technoui/rc/RcStyle$2;
.super Landroid/app/Dialog;
.source "RcStyle.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/rc/RcStyle;->show(Landroid/accessibilityservice/AccessibilityService;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.method constructor <init>(Landroid/content/Context;)V
  .registers 2
  .prologue
  .line 177
    invoke-direct { p0, p1 }, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V
    return-void
.end method

.method public onBackPressed()V
  .registers 2
  .prologue
  .line 180
    const/4 v0, 0
    invoke-static { v0 }, Lcom/techno/technoui/rc/RcStyle;->hide(Z)V
  .line 181
    return-void
.end method
