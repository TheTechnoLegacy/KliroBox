.class public Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$7;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityCallback;
.source "KeyguardHostView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;

.method constructor <init>(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;)V
  .registers 2
  .prologue
  .line 808
    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$7;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public dismiss(Z)V
  .registers 3
  .prologue
  .line 816
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$7;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
    invoke-static { v0, p1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->access$1100(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;Z)V
  .line 817
    return-void
.end method

.method public getFailedAttempts()I
  .registers 2
  .prologue
  .line 830
    const/4 v0, 0
    return v0
.end method

.method public isVerifyUnlockOnly()Z
  .registers 2
  .prologue
  .line 820
    const/4 v0, 0
    return v0
.end method

.method public reportFailedUnlockAttempt()V
  .registers 1
  .prologue
  .line 827
    return-void
.end method

.method public reportSuccessfulUnlockAttempt()V
  .registers 1
  .prologue
  .line 824
    return-void
.end method

.method public setOnDismissAction(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$OnDismissAction;)V
  .registers 3
  .prologue
  .line 839
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$7;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->setOnDismissAction(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$OnDismissAction;)V
  .line 840
    return-void
.end method

.method public showBackupSecurity()V
  .registers 1
  .prologue
  .line 835
    return-void
.end method

.method public userActivity(J)V
  .registers 4
  .prologue
  .line 810
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$7;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
    iget-object v0, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mViewMediatorCallback:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewMediator$ViewMediatorCallback;
    if-eqz v0, :L0
  .line 811
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$7;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
    iget-object v0, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mViewMediatorCallback:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewMediator$ViewMediatorCallback;
    invoke-interface { v0, p1, p2 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewMediator$ViewMediatorCallback;->userActivity(J)V
  :L0
  .line 813
    return-void
.end method
