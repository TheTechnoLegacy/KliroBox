.class public Lcom/techno/technoui/themes/eclair/lockscreen/Lock22$3;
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

.field final synthetic val$oldColors:Landroid/content/res/ColorStateList;

.field final synthetic val$oldText:Ljava/lang/CharSequence;

.field final synthetic val$t:Landroid/widget/TextView;

.method constructor <init>(Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;Landroid/widget/TextView;Ljava/lang/CharSequence;Landroid/content/res/ColorStateList;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 5
  .prologue
  .line 364
    iput-object p1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22$3;->this$0:Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;
    iput-object p2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22$3;->val$t:Landroid/widget/TextView;
    iput-object p3, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22$3;->val$oldText:Ljava/lang/CharSequence;
    iput-object p4, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22$3;->val$oldColors:Landroid/content/res/ColorStateList;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
    const/4 v2, 0
  .line 366
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22$3;->val$t:Landroid/widget/TextView;
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22$3;->val$oldText:Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 367
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22$3;->val$t:Landroid/widget/TextView;
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22$3;->val$oldColors:Landroid/content/res/ColorStateList;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V
  .line 368
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22$3;->val$t:Landroid/widget/TextView;
    invoke-virtual { v0, v2, v2, v2, v2 }, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(IIII)V
  .line 369
    return-void
.end method
