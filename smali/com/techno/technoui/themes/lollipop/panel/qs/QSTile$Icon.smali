.class public abstract Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Icon;
.super Ljava/lang/Object;
.source "QSTile.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1033
  name = "Icon"
.end annotation

.method public constructor <init>()V
  .registers 1
  .prologue
  .line 297
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public abstract getDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
.end method

.method public hashCode()I
  .registers 2
  .prologue
  .line 302
    const-class v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Icon;
    invoke-virtual { v0 }, Ljava/lang/Object;->hashCode()I
    move-result v0
    return v0
.end method
