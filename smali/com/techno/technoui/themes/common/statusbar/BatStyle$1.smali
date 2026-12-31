.class public Lcom/techno/technoui/themes/common/statusbar/BatStyle$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "BatStyle.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/statusbar/BatStyle;->install(Landroid/view/View;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$bar:Landroid/view/View;

.method constructor <init>(Landroid/view/View;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 2
  .prologue
  .line 31
    iput-object p1, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$1;->val$bar:Landroid/view/View;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .prologue
  .line 34
    iget-object v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$1;->val$bar:Landroid/view/View;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/statusbar/BatStyle;->undim(Landroid/view/View;)V
  .line 35
    return-void
.end method
