.class Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$1;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "Jt41Bar.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;-><init>(Landroid/accessibilityservice/AccessibilityService;Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Host;Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status;ZZ)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;

.method constructor <init>(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;)V
  .registers 2
  .prologue
  .line 213
    iput-object p1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$1;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 4
  :L0
  .prologue
  .line 217
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$1;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->access$000(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;)Landroid/accessibilityservice/AccessibilityService;
    move-result-object v0
    const-string v1, "input_method"
    invoke-virtual { v0, v1 }, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/inputmethod/InputMethodManager;
    invoke-virtual { v0 }, Landroid/view/inputmethod/InputMethodManager;->showInputMethodPicker()V
  :L1
  .line 221
    return-void
  :L2
  .line 218
    move-exception v0
    goto :L1
.end method
