.class public Lcom/techno/technoui/themes/keylimepie/notification/KkGrow$2;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "KkGrow.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->animateTo(I)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;

.field final synthetic val$a:Landroid/animation/ObjectAnimator;

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;Landroid/animation/ObjectAnimator;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 155
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow$2;->this$0:Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;
    iput-object p2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow$2;->val$a:Landroid/animation/ObjectAnimator;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 158
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow$2;->this$0:Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->access$000(Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;)Landroid/animation/ObjectAnimator;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow$2;->val$a:Landroid/animation/ObjectAnimator;
    if-ne v0, v1, :L0
  .line 159
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow$2;->val$a:Landroid/animation/ObjectAnimator;
    invoke-virtual { v0 }, Landroid/animation/ObjectAnimator;->start()V
  :L0
  .line 161
    return-void
.end method
