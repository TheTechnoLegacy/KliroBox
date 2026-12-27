.class public final Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$CapScroll;
.super Landroid/widget/ScrollView;
.source "H32Panel.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = "CapScroll"
.end annotation

.field cap:I

.method constructor <init>(Landroid/content/Context;)V
  .registers 2
  .prologue
  .line 53
    invoke-direct { p0, p1 }, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V
  .line 54
    return-void
.end method

.method protected onMeasure(II)V
  .registers 5
  .prologue
  .line 58
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$CapScroll;->cap:I
    const/high16 v1, 0x80000000
    invoke-static { v0, v1 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v0
    invoke-super { p0, p1, v0 }, Landroid/widget/ScrollView;->onMeasure(II)V
  .line 59
    return-void
.end method
