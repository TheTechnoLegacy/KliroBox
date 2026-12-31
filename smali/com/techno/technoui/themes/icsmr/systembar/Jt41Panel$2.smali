.class Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$2;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "Jt41Panel.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;-><init>(Landroid/accessibilityservice/AccessibilityService;Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status;Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$Host;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;

.method constructor <init>(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;)V
  .registers 2
  .prologue
  .line 121
    iput-object p1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$2;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .prologue
  .line 125
    invoke-static { }, Lcom/techno/technoui/UiNotificationListener;->cancelAll()V
  :L1
  .line 129
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$2;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->collapse()V
  .line 130
    return-void
  :L2
  .line 126
    move-exception v0
    goto :L1
.end method
