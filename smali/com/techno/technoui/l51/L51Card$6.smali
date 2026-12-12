.class Lcom/techno/technoui/l51/L51Card$6;
.super Landroid/animation/AnimatorListenerAdapter;
.source "L51Card.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/l51/L51Card;->dismiss(FJZJ)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/l51/L51Card;

.method constructor <init>(Lcom/techno/technoui/l51/L51Card;)V
  .registers 2
  .prologue
  .line 685
    iput-object p1, p0, Lcom/techno/technoui/l51/L51Card$6;->this$0:Lcom/techno/technoui/l51/L51Card;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 4
  .prologue
  .line 688
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Card$6;->this$0:Lcom/techno/technoui/l51/L51Card;
    iget-object v0, v0, Lcom/techno/technoui/l51/L51Card;->host:Lcom/techno/technoui/l51/L51Card$Host;
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Card$6;->this$0:Lcom/techno/technoui/l51/L51Card;
    invoke-interface { v0, v1 }, Lcom/techno/technoui/l51/L51Card$Host;->onDismissed(Lcom/techno/technoui/l51/L51Card;)V
  .line 689
    return-void
.end method
