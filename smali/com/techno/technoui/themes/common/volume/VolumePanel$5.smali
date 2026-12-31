.class public Lcom/techno/technoui/themes/common/volume/VolumePanel$5;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "VolumePanel.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/volume/VolumePanel;->chord(Landroid/accessibilityservice/AccessibilityService;Landroid/view/KeyEvent;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$sv:Landroid/accessibilityservice/AccessibilityService;

.method constructor <init>(Landroid/accessibilityservice/AccessibilityService;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 2
  .prologue
  .line 129
    iput-object p1, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$5;->val$sv:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 3
  .prologue
  .line 132
    const/4 v0, 0
    sput-object v0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->chordR:Ljava/lang/Runnable;
  :L0
  .line 134
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$5;->val$sv:Landroid/accessibilityservice/AccessibilityService;
    const/16 v1, 13
    invoke-virtual { v0, v1 }, Landroid/accessibilityservice/AccessibilityService;->performGlobalAction(I)Z
  :L1
  .line 138
    return-void
  :L2
  .line 135
    move-exception v0
    goto :L1
.end method
