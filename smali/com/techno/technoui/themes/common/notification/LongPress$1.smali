.class public Lcom/techno/technoui/themes/common/notification/LongPress$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "LongPress.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/notification/LongPress;->track(Ljava/lang/Object;Landroid/view/MotionEvent;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$child:Landroid/view/View;

.method constructor <init>(Landroid/view/View;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 2
  .prologue
  .line 79
    iput-object p1, p0, Lcom/techno/technoui/themes/common/notification/LongPress$1;->val$child:Landroid/view/View;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .prologue
  .line 82
    const/4 v0, 0
    sput-object v0, Lcom/techno/technoui/themes/common/notification/LongPress;->pending:Ljava/lang/Runnable;
  .line 83
    iget-object v0, p0, Lcom/techno/technoui/themes/common/notification/LongPress$1;->val$child:Landroid/view/View;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/notification/LongPress;->fire(Landroid/view/View;)V
  .line 84
    return-void
.end method
