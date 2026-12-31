.class public Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$8;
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
  .line 930
    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$8;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public dismiss(Z)V
  .registers 2
  .prologue
  .line 932
    return-void
.end method

.method public getFailedAttempts()I
  .registers 2
  .prologue
  .line 936
    const/4 v0, 0
    return v0
.end method

.method public isVerifyUnlockOnly()Z
  .registers 2
  .prologue
  .line 933
    const/4 v0, 0
    return v0
.end method

.method public reportFailedUnlockAttempt()V
  .registers 1
  .prologue
  .line 935
    return-void
.end method

.method public reportSuccessfulUnlockAttempt()V
  .registers 1
  .prologue
  .line 934
    return-void
.end method

.method public setOnDismissAction(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$OnDismissAction;)V
  .registers 2
  .prologue
  .line 938
    return-void
.end method

.method public showBackupSecurity()V
  .registers 1
  .prologue
  .line 937
    return-void
.end method

.method public userActivity(J)V
  .registers 3
  .prologue
  .line 931
    return-void
.end method
