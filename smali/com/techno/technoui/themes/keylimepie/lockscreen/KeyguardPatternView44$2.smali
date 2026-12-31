.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44$2;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "KeyguardPatternView44.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->onFinishInflate()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;)V
  .registers 2
  .prologue
  .line 123
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 3
  .prologue
  .line 125
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->access$200(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;
    move-result-object v0
    invoke-interface { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;->showBackupSecurity()V
  .line 126
    return-void
.end method
