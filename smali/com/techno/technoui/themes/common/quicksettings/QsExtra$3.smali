.class public Lcom/techno/technoui/themes/common/quicksettings/QsExtra$3;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "QsExtra.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/quicksettings/QsExtra;->click(Landroid/accessibilityservice/AccessibilityService;ILjava/lang/Runnable;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$act:I

.field final synthetic val$s:Landroid/accessibilityservice/AccessibilityService;

.method constructor <init>(Landroid/accessibilityservice/AccessibilityService;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 167
    iput-object p1, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$3;->val$s:Landroid/accessibilityservice/AccessibilityService;
    iput p2, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$3;->val$act:I
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 169
    iget-object v0, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$3;->val$s:Landroid/accessibilityservice/AccessibilityService;
    iget v1, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$3;->val$act:I
    invoke-virtual { v0, v1 }, Landroid/accessibilityservice/AccessibilityService;->performGlobalAction(I)Z
  .line 170
    return-void
.end method
