.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44$Helper;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/themes/keylimepie/lockscreen/SecurityMessageDisplay44;
.source "KeyguardMessageArea44.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "Helper"
.end annotation

.field mMessageArea:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;

.method constructor <init>(Landroid/view/View;)V
  .registers 5
  .prologue
  .line 105
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 106
    const-string v0, "keyguard_message_area"
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->id(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44$Helper;->mMessageArea:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;
  .line 107
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44$Helper;->mMessageArea:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;
    if-nez v0, :L0
  .line 108
    new-instance v0, Ljava/lang/RuntimeException;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "Can't find keyguard_message_area in "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    throw v0
  :L0
  .line 110
    return-void
.end method

.method public hideBouncer(I)V
  .registers 4
  .prologue
  .line 141
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44$Helper;->mMessageArea:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;
    invoke-static { v0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->access$100(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;I)V
  .line 142
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44$Helper;->mMessageArea:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;
    const/4 v1, 0
    iput-boolean v1, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->mShowingBouncer:Z
  .line 143
    return-void
.end method

.method public setMessage(IZ)V
  .registers 5
  .prologue
  .line 120
    if-eqz p1, :L0
    if-eqz p2, :L0
  .line 121
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44$Helper;->mMessageArea:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44$Helper;->mMessageArea:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v1, p1 }, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;
    move-result-object v1
    iput-object v1, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->mMessage:Ljava/lang/CharSequence;
  .line 122
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44$Helper;->mMessageArea:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->securityMessageChanged()V
  :L0
  .line 124
    return-void
.end method

.method public varargs setMessage(IZ[Ljava/lang/Object;)V
  .registers 6
  .prologue
  .line 127
    if-eqz p1, :L0
    if-eqz p2, :L0
  .line 128
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44$Helper;->mMessageArea:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44$Helper;->mMessageArea:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { v1, p1, p3 }, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v1
    iput-object v1, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->mMessage:Ljava/lang/CharSequence;
  .line 129
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44$Helper;->mMessageArea:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->securityMessageChanged()V
  :L0
  .line 131
    return-void
.end method

.method public setMessage(Ljava/lang/CharSequence;Z)V
  .registers 4
  .prologue
  .line 113
    invoke-static { p1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L0
    if-eqz p2, :L0
  .line 114
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44$Helper;->mMessageArea:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;
    iput-object p1, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->mMessage:Ljava/lang/CharSequence;
  .line 115
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44$Helper;->mMessageArea:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->securityMessageChanged()V
  :L0
  .line 117
    return-void
.end method

.method public setTimeout(I)V
  .registers 6
  .prologue
  .line 147
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44$Helper;->mMessageArea:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;
    int-to-long v2, p1
    iput-wide v2, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->mTimeout:J
  .line 148
    return-void
.end method

.method public showBouncer(I)V
  .registers 4
  .prologue
  .line 135
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44$Helper;->mMessageArea:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;
    const/4 v1, 0
    invoke-static { v0, p1, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->access$000(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;IZ)V
  .line 136
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44$Helper;->mMessageArea:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;
    const/4 v1, 1
    iput-boolean v1, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->mShowingBouncer:Z
  .line 137
    return-void
.end method
