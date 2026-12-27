.class public Lcom/techno/technoui/themes/eclair/lockscreen/Lock22$2;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "Lock22.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->toast(Ljava/lang/String;II)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;

.field final synthetic val$color:I

.field final synthetic val$icon:I

.field final synthetic val$t:Landroid/widget/TextView;

.field final synthetic val$text:Ljava/lang/String;

.method constructor <init>(Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;Landroid/widget/TextView;Ljava/lang/String;II)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 6
  .prologue
  .line 356
    iput-object p1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22$2;->this$0:Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;
    iput-object p2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22$2;->val$t:Landroid/widget/TextView;
    iput-object p3, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22$2;->val$text:Ljava/lang/String;
    iput p4, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22$2;->val$color:I
    iput p5, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22$2;->val$icon:I
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
    const/4 v2, 0
  .line 358
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22$2;->val$t:Landroid/widget/TextView;
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22$2;->val$text:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 359
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22$2;->val$t:Landroid/widget/TextView;
    iget v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22$2;->val$color:I
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 360
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22$2;->val$t:Landroid/widget/TextView;
    iget v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22$2;->val$icon:I
    invoke-virtual { v0, v1, v2, v2, v2 }, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(IIII)V
  .line 361
    return-void
.end method
