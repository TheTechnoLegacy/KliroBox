.class public Lcom/techno/technoui/themes/common/recents/RcPanel$3;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "RcPanel.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/recents/RcPanel;->show(Landroid/accessibilityservice/AccessibilityService;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.method constructor <init>()V
  .registers 1
  .prologue
  .line 167
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .prologue
  .line 170
    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->act:Landroid/app/Activity;
    if-nez v0, :L0
  .line 171
    const/4 v0, 0
    sput-boolean v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->starting:Z
  :L0
  .line 173
    return-void
.end method
