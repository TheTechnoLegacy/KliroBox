.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44$3;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "Lock44.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->dump(Ljava/lang/String;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;)V
  .registers 2
  .prologue
  .line 109
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44$3;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 3
  .prologue
  .line 111
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44$3;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;
    iget-object v0, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->hideAnimated()V
  .line 112
    return-void
.end method
