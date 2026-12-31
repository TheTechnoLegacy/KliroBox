.class public Lcom/techno/technoui/themes/lollipop/panel/P51Rows$1;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "P51Rows.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->actions(Landroid/view/View;Landroid/service/notification/StatusBarNotification;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Rows;

.field final synthetic val$pi:Landroid/app/PendingIntent;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/P51Rows;Landroid/app/PendingIntent;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 245
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Rows$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Rows;
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Rows$1;->val$pi:Landroid/app/PendingIntent;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .prologue
  .line 249
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Rows$1;->val$pi:Landroid/app/PendingIntent;
    invoke-virtual { v0 }, Landroid/app/PendingIntent;->send()V
  :L1
  .line 253
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Rows$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Rows;
    iget-object v0, v0, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->collapse:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  .line 254
    return-void
  :L2
  .line 250
    move-exception v0
    goto :L1
.end method
