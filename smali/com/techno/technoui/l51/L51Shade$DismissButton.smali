.class final Lcom/techno/technoui/l51/L51Shade$DismissButton;
.super Landroid/widget/ImageView;
.source "L51Shade.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/l51/L51Shade;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16
  name = "DismissButton"
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/l51/L51Shade;

.method constructor <init>(Lcom/techno/technoui/l51/L51Shade;Landroid/content/Context;)V
  .registers 5
  .prologue
  .line 260
    iput-object p1, p0, Lcom/techno/technoui/l51/L51Shade$DismissButton;->this$0:Lcom/techno/technoui/l51/L51Shade;
  .line 261
    invoke-direct { p0, p2 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
  .line 262
    const-string v0, "dismiss_all_shape"
    invoke-static { p2, v0 }, Lcom/techno/technoui/l51/L51Res;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Shade$DismissButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 263
    sget-object v0, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Shade$DismissButton;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 264
    new-instance v0, Lcom/techno/technoui/l51/L51Ripple;
    const/high16 v1, 0x42be0000
    invoke-static { p2, v1 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v1
    invoke-direct { v0, v1 }, Lcom/techno/technoui/l51/L51Ripple;-><init>(I)V
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Shade$DismissButton;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 265
    const/4 v0, 1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Shade$DismissButton;->setClickable(Z)V
  .line 266
    const-string v0, "Clear all notifications"
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Shade$DismissButton;->setContentDescription(Ljava/lang/CharSequence;)V
  .line 267
    return-void
.end method
