.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44$2;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "EmergencyButton44.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44;->onFinishInflate()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44;

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44;)V
  .registers 2
  .prologue
  .line 83
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 3
  .prologue
  .line 85
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44;->takeEmergencyCallAction()V
  .line 86
    return-void
.end method
