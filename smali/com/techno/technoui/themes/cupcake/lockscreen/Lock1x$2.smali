.class public Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x$2;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnLongClickListener;
.source "Lock1x.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;-><init>(Landroid/content/Context;Lcom/techno/technoui/themes/common/lockscreen/LockScreen;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;

.method constructor <init>(Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;)V
  .registers 2
  .prologue
  .line 60
    iput-object p1, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x$2;->this$0:Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onLongClick(Landroid/view/View;)Z
  .registers 3
  .prologue
  .line 62
    iget-object v0, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x$2;->this$0:Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->unlock()V
  .line 63
    const/4 v0, 1
    return v0
.end method
