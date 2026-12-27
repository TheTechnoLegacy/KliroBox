.class public Lcom/techno/technoui/themes/common/quicksettings/QsExtra$4;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "QsExtra.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/quicksettings/QsExtra;->click(Landroid/accessibilityservice/AccessibilityService;ILjava/lang/Runnable;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.method constructor <init>()V
  .registers 1
  .prologue
  .line 179
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 1
  .prologue
  .line 181
    invoke-static { }, Lcom/techno/technoui/themes/common/quicksettings/QsExtra;->startRecording()V
  .line 182
    return-void
.end method
