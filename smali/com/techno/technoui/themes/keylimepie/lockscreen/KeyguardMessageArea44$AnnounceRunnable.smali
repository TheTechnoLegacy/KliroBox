.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44$AnnounceRunnable;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "KeyguardMessageArea44.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "AnnounceRunnable"
.end annotation

.field private final mHost:Ljava/lang/ref/WeakReference;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/ref/WeakReference",
      "<",
      "Landroid/view/View;",
      ">;"
    }
  .end annotation
.end field

.field private final mTextToAnnounce:Ljava/lang/CharSequence;

.method public constructor <init>(Landroid/view/View;Ljava/lang/CharSequence;)V
  .registers 4
  .prologue
  .line 308
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 309
    new-instance v0, Ljava/lang/ref/WeakReference;
    invoke-direct { v0, p1 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44$AnnounceRunnable;->mHost:Ljava/lang/ref/WeakReference;
  .line 310
    iput-object p2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44$AnnounceRunnable;->mTextToAnnounce:Ljava/lang/CharSequence;
  .line 311
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 315
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44$AnnounceRunnable;->mHost:Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/View;
  .line 316
    if-eqz v0, :L0
  .line 317
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44$AnnounceRunnable;->mTextToAnnounce:Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/view/View;->announceForAccessibility(Ljava/lang/CharSequence;)V
  :L0
  .line 319
    return-void
.end method
