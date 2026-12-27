.class public final Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$FixedSizeFrameLayout;
.super Landroid/widget/FrameLayout;
.source "CameraWidgetFrame44.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 26
  name = "FixedSizeFrameLayout"
.end annotation

.field height:I

.field width:I

.method constructor <init>(Landroid/content/Context;)V
  .registers 2
  .prologue
  .line 126
    invoke-direct { p0, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 127
    return-void
.end method

.method protected onMeasure(II)V
  .registers 6
  .prologue
    const/high16 v2, 0x40000000
  .line 131
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$FixedSizeFrameLayout;->width:I
  .line 132
    invoke-static { v0, v2 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v0
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$FixedSizeFrameLayout;->height:I
  .line 133
    invoke-static { v1, v2 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v1
  .line 131
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$FixedSizeFrameLayout;->measureChildren(II)V
  .line 134
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$FixedSizeFrameLayout;->width:I
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$FixedSizeFrameLayout;->height:I
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$FixedSizeFrameLayout;->setMeasuredDimension(II)V
  .line 135
    return-void
.end method
