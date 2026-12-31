.class public Lcom/techno/technoui/themes/keylimepie/notification/KkTpl$2;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "KkTpl.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->actions(Landroid/content/Context;Landroid/content/Context;Landroid/app/Notification;Lcom/techno/technoui/themes/keylimepie/notification/KkTpl$Sink;)Landroid/widget/LinearLayout;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$a:Landroid/app/Notification$Action;

.field final synthetic val$sink:Lcom/techno/technoui/themes/keylimepie/notification/KkTpl$Sink;

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/notification/KkTpl$Sink;Landroid/app/Notification$Action;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 442
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl$2;->val$sink:Lcom/techno/technoui/themes/keylimepie/notification/KkTpl$Sink;
    iput-object p2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl$2;->val$a:Landroid/app/Notification$Action;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 4
  .prologue
  .line 445
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl$2;->val$sink:Lcom/techno/technoui/themes/keylimepie/notification/KkTpl$Sink;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl$2;->val$a:Landroid/app/Notification$Action;
    iget-object v1, v1, Landroid/app/Notification$Action;->actionIntent:Landroid/app/PendingIntent;
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl$Sink;->action(Landroid/app/PendingIntent;)V
  .line 446
    return-void
.end method
