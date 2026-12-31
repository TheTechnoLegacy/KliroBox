.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow$2;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "ExpandableNotificationRow.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->animateShowingPublic(JJ)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;

.field final synthetic val$source:Landroid/view/View;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;Landroid/view/View;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 414
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow$2;->val$source:Landroid/view/View;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 417
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow$2;->val$source:Landroid/view/View;
    const/4 v1, 4
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  .line 418
    return-void
.end method
