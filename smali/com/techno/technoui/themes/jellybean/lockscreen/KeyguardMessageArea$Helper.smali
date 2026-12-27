.class public Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea$Helper;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/themes/jellybean/lockscreen/SecurityMessageDisplay;
.source "KeyguardMessageArea.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "Helper"
.end annotation

.field mMessageArea:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;

.method constructor <init>(Landroid/view/View;)V
  .registers 5
  .prologue
  .line 86
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 87
    const-string v0, "keyguard_message_area"
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/lockscreen/K;->id(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea$Helper;->mMessageArea:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;
  .line 88
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea$Helper;->mMessageArea:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;
    if-nez v0, :L0
  .line 89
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
  .line 91
    return-void
.end method

.method public hideBouncer(I)V
  .registers 4
  .prologue
  .line 122
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea$Helper;->mMessageArea:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;
    invoke-static { v0, p1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->access$100(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;I)V
  .line 123
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea$Helper;->mMessageArea:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;
    const/4 v1, 0
    iput-boolean v1, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->mShowingBouncer:Z
  .line 124
    return-void
.end method

.method public setMessage(IZ)V
  .registers 5
  .prologue
  .line 101
    if-eqz p1, :L0
    if-eqz p2, :L0
  .line 102
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea$Helper;->mMessageArea:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea$Helper;->mMessageArea:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v1, p1 }, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;
    move-result-object v1
    iput-object v1, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->mMessage:Ljava/lang/CharSequence;
  .line 103
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea$Helper;->mMessageArea:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->securityMessageChanged()V
  :L0
  .line 105
    return-void
.end method

.method public varargs setMessage(IZ[Ljava/lang/Object;)V
  .registers 6
  .prologue
  .line 108
    if-eqz p1, :L0
    if-eqz p2, :L0
  .line 109
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea$Helper;->mMessageArea:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea$Helper;->mMessageArea:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { v1, p1, p3 }, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v1
    iput-object v1, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->mMessage:Ljava/lang/CharSequence;
  .line 110
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea$Helper;->mMessageArea:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->securityMessageChanged()V
  :L0
  .line 112
    return-void
.end method

.method public setMessage(Ljava/lang/CharSequence;Z)V
  .registers 4
  .prologue
  .line 94
    invoke-static { p1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L0
    if-eqz p2, :L0
  .line 95
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea$Helper;->mMessageArea:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;
    iput-object p1, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->mMessage:Ljava/lang/CharSequence;
  .line 96
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea$Helper;->mMessageArea:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->securityMessageChanged()V
  :L0
  .line 98
    return-void
.end method

.method public setTimeout(I)V
  .registers 6
  .prologue
  .line 128
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea$Helper;->mMessageArea:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;
    int-to-long v2, p1
    iput-wide v2, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->mTimeout:J
  .line 129
    return-void
.end method

.method public showBouncer(I)V
  .registers 4
  .prologue
  .line 116
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea$Helper;->mMessageArea:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;
    const/4 v1, 0
    invoke-static { v0, p1, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->access$000(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;IZ)V
  .line 117
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea$Helper;->mMessageArea:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;
    const/4 v1, 1
    iput-boolean v1, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->mShowingBouncer:Z
  .line 118
    return-void
.end method
