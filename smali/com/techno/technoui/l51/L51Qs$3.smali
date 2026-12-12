.class Lcom/techno/technoui/l51/L51Qs$3;
.super Ljava/lang/Object;
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;
.source "L51Qs.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/l51/L51Qs;-><init>(Landroid/accessibilityservice/AccessibilityService;Lcom/techno/technoui/l51/L51Qs$Closer;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/l51/L51Qs;

.method constructor <init>(Lcom/techno/technoui/l51/L51Qs;)V
  .registers 2
  .prologue
  .line 228
    iput-object p1, p0, Lcom/techno/technoui/l51/L51Qs$3;->this$0:Lcom/techno/technoui/l51/L51Qs;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 7
  .prologue
  .line 231
    if-eqz p3, :L1
  :L0
  .line 233
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Qs$3;->this$0:Lcom/techno/technoui/l51/L51Qs;
    iget-object v0, v0, Lcom/techno/technoui/l51/L51Qs;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v0 }, Landroid/accessibilityservice/AccessibilityService;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    const-string v1, "screen_brightness_mode"
    const/4 v2, 0
    invoke-static { v0, v1, v2 }, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
  .line 234
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Qs$3;->this$0:Lcom/techno/technoui/l51/L51Qs;
    iget-object v0, v0, Lcom/techno/technoui/l51/L51Qs;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v0 }, Landroid/accessibilityservice/AccessibilityService;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    const-string v1, "screen_brightness"
    const/16 v2, 10
    invoke-static { v2, p2 }, Ljava/lang/Math;->max(II)I
    move-result v2
    invoke-static { v0, v1, v2 }, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
  :L1
  .line 239
    return-void
  :L2
  .line 235
    move-exception v0
    goto :L1
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
  .registers 4
  .prologue
  .line 243
    invoke-virtual { p1 }, Landroid/widget/SeekBar;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    const/4 v1, 1
    invoke-interface { v0, v1 }, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V
  .line 244
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
  .registers 2
  .prologue
  .line 248
    return-void
.end method
