.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$5;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "KeyguardHostView44.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->addDefaultWidgets()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;)V
  .registers 2
  .prologue
  .line 493
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$5;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 4
  .prologue
  .line 497
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$5;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->access$800(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;->launchWidgetPicker(I)V
  .line 498
    return-void
.end method
