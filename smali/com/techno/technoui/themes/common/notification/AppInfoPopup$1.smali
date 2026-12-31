.class public Lcom/techno/technoui/themes/common/notification/AppInfoPopup$1;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "AppInfoPopup.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/notification/AppInfoPopup;->show(Landroid/view/View;Landroid/service/notification/StatusBarNotification;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$anchor:Landroid/view/View;

.field final synthetic val$c:Landroid/content/Context;

.field final synthetic val$pkg:Ljava/lang/String;

.field final synthetic val$pw:Landroid/widget/PopupWindow;

.method constructor <init>(Landroid/widget/PopupWindow;Landroid/content/Context;Ljava/lang/String;Landroid/view/View;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 5
  .prologue
  .line 83
    iput-object p1, p0, Lcom/techno/technoui/themes/common/notification/AppInfoPopup$1;->val$pw:Landroid/widget/PopupWindow;
    iput-object p2, p0, Lcom/techno/technoui/themes/common/notification/AppInfoPopup$1;->val$c:Landroid/content/Context;
    iput-object p3, p0, Lcom/techno/technoui/themes/common/notification/AppInfoPopup$1;->val$pkg:Ljava/lang/String;
    iput-object p4, p0, Lcom/techno/technoui/themes/common/notification/AppInfoPopup$1;->val$anchor:Landroid/view/View;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 4
  .prologue
  .line 86
    iget-object v0, p0, Lcom/techno/technoui/themes/common/notification/AppInfoPopup$1;->val$pw:Landroid/widget/PopupWindow;
    invoke-virtual { v0 }, Landroid/widget/PopupWindow;->dismiss()V
  .line 87
    iget-object v0, p0, Lcom/techno/technoui/themes/common/notification/AppInfoPopup$1;->val$c:Landroid/content/Context;
    iget-object v1, p0, Lcom/techno/technoui/themes/common/notification/AppInfoPopup$1;->val$pkg:Ljava/lang/String;
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/common/notification/AppInfoPopup;->startDetails(Landroid/content/Context;Ljava/lang/String;)V
  .line 88
    iget-object v0, p0, Lcom/techno/technoui/themes/common/notification/AppInfoPopup$1;->val$anchor:Landroid/view/View;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/notification/AppInfoPopup;->collapse(Landroid/view/View;)V
  .line 89
    return-void
.end method
