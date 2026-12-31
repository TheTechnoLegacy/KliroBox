.class public Lcom/techno/technoui/themes/eclair/lockscreen/Lock20$2;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "Lock20.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->toast(Ljava/lang/String;I)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;

.field final synthetic val$t:Landroid/widget/TextView;

.method constructor <init>(Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;Landroid/widget/TextView;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 266
    iput-object p1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20$2;->this$0:Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;
    iput-object p2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20$2;->val$t:Landroid/widget/TextView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
    const/4 v2, 0
  .line 268
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20$2;->val$t:Landroid/widget/TextView;
    const-string v1, ""
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 269
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20$2;->val$t:Landroid/widget/TextView;
    invoke-virtual { v0, v2, v2, v2, v2 }, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(IIII)V
  .line 270
    return-void
.end method
