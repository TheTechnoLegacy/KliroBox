.class public Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "QSDetailClipper.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;)V
  .registers 2
  .prologue
  .line 68
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 7
  .prologue
  .line 71
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;->access$000(Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;)Landroid/animation/Animator;
    move-result-object v0
    if-eqz v0, :L0
  .line 72
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;->access$100(Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;)Landroid/graphics/drawable/TransitionDrawable;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;
    invoke-static { v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;->access$000(Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;)Landroid/animation/Animator;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/animation/Animator;->getDuration()J
    move-result-wide v2
    long-to-double v2, v2
    const-wide v4, 4599976659396224614L
    mul-double/2addr v2, v4
    double-to-int v1, v2
    invoke-virtual { v0, v1 }, Landroid/graphics/drawable/TransitionDrawable;->reverseTransition(I)V
  :L0
  .line 74
    return-void
.end method
