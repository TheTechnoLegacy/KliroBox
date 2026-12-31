.class public Lcom/techno/technoui/themes/icsmr/notification/Jb41$3;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnAttachStateChangeListener;
.source "Jb41.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/icsmr/notification/Jb41;->fix(Landroid/content/Context;Landroid/view/View;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/view/View;Landroid/widget/TextView;Landroid/widget/LinearLayout;Ljava/lang/Object;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$c:Landroid/content/Context;

.field final synthetic val$rot:Landroid/widget/ImageView;

.method constructor <init>(Landroid/widget/ImageView;Landroid/content/Context;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 101
    iput-object p1, p0, Lcom/techno/technoui/themes/icsmr/notification/Jb41$3;->val$rot:Landroid/widget/ImageView;
    iput-object p2, p0, Lcom/techno/technoui/themes/icsmr/notification/Jb41$3;->val$c:Landroid/content/Context;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onViewAttachedToWindow(Landroid/view/View;)V
  .registers 4
  .prologue
  .line 103
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/notification/Jb41$3;->val$rot:Landroid/widget/ImageView;
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/notification/Jb41$3;->val$c:Landroid/content/Context;
    invoke-static { v1 }, Lcom/techno/technoui/themes/icsmr/notification/Jb41;->locked(Landroid/content/Context;)Z
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setSelected(Z)V
  .line 104
    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
  .registers 2
  .prologue
  .line 107
    return-void
.end method
