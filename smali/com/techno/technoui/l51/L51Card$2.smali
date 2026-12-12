.class Lcom/techno/technoui/l51/L51Card$2;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "L51Card.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/l51/L51Card;->build(Z)Landroid/view/View;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/l51/L51Card;

.field final synthetic val$a:Landroid/app/Notification$Action;

.method constructor <init>(Lcom/techno/technoui/l51/L51Card;Landroid/app/Notification$Action;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 382
    iput-object p1, p0, Lcom/techno/technoui/l51/L51Card$2;->this$0:Lcom/techno/technoui/l51/L51Card;
    iput-object p2, p0, Lcom/techno/technoui/l51/L51Card$2;->val$a:Landroid/app/Notification$Action;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 5
  .prologue
  .line 385
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Card$2;->this$0:Lcom/techno/technoui/l51/L51Card;
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Card$2;->val$a:Landroid/app/Notification$Action;
    iget-object v1, v1, Landroid/app/Notification$Action;->actionIntent:Landroid/app/PendingIntent;
    const/4 v2, 0
    invoke-virtual { v0, v1, v2 }, Lcom/techno/technoui/l51/L51Card;->fire(Landroid/app/PendingIntent;Z)V
  .line 386
    return-void
.end method
