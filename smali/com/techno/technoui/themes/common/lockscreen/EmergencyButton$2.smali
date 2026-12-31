.class public Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton$2;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "EmergencyButton.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton;->onFinishInflate()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton;

.method constructor <init>(Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton;)V
  .registers 2
  .prologue
  .line 82
    iput-object p1, p0, Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton$2;->this$0:Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 3
  .prologue
  .line 84
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton$2;->this$0:Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton;->takeEmergencyCallAction()V
  .line 85
    return-void
.end method
