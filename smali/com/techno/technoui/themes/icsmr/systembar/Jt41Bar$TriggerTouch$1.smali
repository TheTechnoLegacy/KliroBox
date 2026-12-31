.class Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$TriggerTouch$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "Jt41Bar.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$TriggerTouch;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$TriggerTouch;

.method constructor <init>(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$TriggerTouch;)V
  .registers 2
  .prologue
  .line 300
    iput-object p1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$TriggerTouch$1;->this$1:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$TriggerTouch;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
  .line 303
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$TriggerTouch$1;->this$1:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$TriggerTouch;
    iget-object v0, v0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$TriggerTouch;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->access$300(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;)Landroid/widget/LinearLayout;
    move-result-object v0
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;
    const v2, 1714664933
    invoke-direct { v1, v2 }, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 304
    return-void
.end method
