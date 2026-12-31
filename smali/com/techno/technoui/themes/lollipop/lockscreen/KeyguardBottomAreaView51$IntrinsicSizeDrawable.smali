.class public Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51$IntrinsicSizeDrawable;
.super Landroid/graphics/drawable/InsetDrawable;
.source "KeyguardBottomAreaView51.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "IntrinsicSizeDrawable"
.end annotation

.field private final mIntrinsicHeight:I

.field private final mIntrinsicWidth:I

.method public constructor <init>(Landroid/graphics/drawable/Drawable;II)V
  .registers 5
  .prologue
  .line 245
    const/4 v0, 0
    invoke-direct { p0, p1, v0 }, Landroid/graphics/drawable/InsetDrawable;-><init>(Landroid/graphics/drawable/Drawable;I)V
  .line 246
    iput p2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51$IntrinsicSizeDrawable;->mIntrinsicWidth:I
  .line 247
    iput p3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51$IntrinsicSizeDrawable;->mIntrinsicHeight:I
  .line 248
    return-void
.end method

.method public getIntrinsicHeight()I
  .registers 2
  .prologue
  .line 257
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51$IntrinsicSizeDrawable;->mIntrinsicHeight:I
    return v0
.end method

.method public getIntrinsicWidth()I
  .registers 2
  .prologue
  .line 252
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51$IntrinsicSizeDrawable;->mIntrinsicWidth:I
    return v0
.end method
