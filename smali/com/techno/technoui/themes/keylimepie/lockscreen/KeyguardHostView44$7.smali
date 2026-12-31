.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$7;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;
.source "KeyguardHostView44.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;)V
  .registers 2
  .prologue
  .line 809
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$7;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public dismiss(Z)V
  .registers 3
  .prologue
  .line 817
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$7;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
    invoke-static { v0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->access$1100(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;Z)V
  .line 818
    return-void
.end method

.method public getFailedAttempts()I
  .registers 2
  .prologue
  .line 831
    const/4 v0, 0
    return v0
.end method

.method public isVerifyUnlockOnly()Z
  .registers 2
  .prologue
  .line 821
    const/4 v0, 0
    return v0
.end method

.method public reportFailedUnlockAttempt()V
  .registers 1
  .prologue
  .line 828
    return-void
.end method

.method public reportSuccessfulUnlockAttempt()V
  .registers 1
  .prologue
  .line 825
    return-void
.end method

.method public setOnDismissAction(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$OnDismissAction;)V
  .registers 3
  .prologue
  .line 840
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$7;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->setOnDismissAction(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$OnDismissAction;)V
  .line 841
    return-void
.end method

.method public showBackupSecurity()V
  .registers 1
  .prologue
  .line 836
    return-void
.end method

.method public userActivity(J)V
  .registers 4
  .prologue
  .line 811
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$7;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
    iget-object v0, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mViewMediatorCallback:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewMediator44$ViewMediatorCallback;
    if-eqz v0, :L0
  .line 812
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$7;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
    iget-object v0, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mViewMediatorCallback:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewMediator44$ViewMediatorCallback;
    invoke-interface { v0, p1, p2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewMediator44$ViewMediatorCallback;->userActivity(J)V
  :L0
  .line 814
    return-void
.end method
