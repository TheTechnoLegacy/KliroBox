.class public Lcom/techno/technoui/themes/lollipop/L51Theme$4;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "L51Theme.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/L51Theme;->report(Ljava/lang/String;Ljava/lang/Throwable;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;

.field final synthetic val$wm:Landroid/view/WindowManager;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/L51Theme;Landroid/view/WindowManager;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 102
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$4;->this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$4;->val$wm:Landroid/view/WindowManager;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 4
  .prologue
  .line 105
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$4;->val$wm:Landroid/view/WindowManager;
    invoke-interface { v0, p1 }, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
  .line 106
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$4;->this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/L51Theme;->access$002(Lcom/techno/technoui/themes/lollipop/L51Theme;Landroid/view/View;)Landroid/view/View;
  .line 107
    return-void
.end method
