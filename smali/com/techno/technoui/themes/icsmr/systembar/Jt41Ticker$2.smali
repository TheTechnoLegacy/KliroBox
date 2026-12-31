.class Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker$2;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "Jt41Ticker.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->makeView(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker$Entry;)Landroid/view/View;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;

.field final synthetic val$n:Landroid/app/Notification;

.method constructor <init>(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;Landroid/app/Notification;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 170
    iput-object p1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker$2;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;
    iput-object p2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker$2;->val$n:Landroid/app/Notification;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 3
  .prologue
  .line 173
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker$2;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->halt()V
  .line 174
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker$2;->val$n:Landroid/app/Notification;
    iget-object v0, v0, Landroid/app/Notification;->contentIntent:Landroid/app/PendingIntent;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->send(Landroid/app/PendingIntent;)V
  .line 175
    return-void
.end method
