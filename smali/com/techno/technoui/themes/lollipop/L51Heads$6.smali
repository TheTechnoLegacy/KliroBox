.class public Lcom/techno/technoui/themes/lollipop/L51Heads$6;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "L51Heads.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/L51Heads;->bind(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;Landroid/service/notification/StatusBarNotification;Z)Z
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/L51Heads;

.field final synthetic val$sized:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/L51Heads;Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 314
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/L51Heads$6;->this$0:Lcom/techno/technoui/themes/lollipop/L51Heads;
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/L51Heads$6;->val$sized:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
  .line 317
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads$6;->val$sized:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/L51Heads$6;->val$sized:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->getIntrinsicHeight()I
    move-result v1
    const/4 v2, 0
    invoke-virtual { v0, v1, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->setActualHeight(IZ)V
  .line 318
    return-void
.end method
