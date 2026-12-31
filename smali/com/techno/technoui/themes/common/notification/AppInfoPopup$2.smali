.class public Lcom/techno/technoui/themes/common/notification/AppInfoPopup$2;
.super Ljava/lang/Object;
.implements Landroid/widget/PopupWindow$OnDismissListener;
.source "AppInfoPopup.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/notification/AppInfoPopup;->show(Landroid/view/View;Landroid/service/notification/StatusBarNotification;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$pw:Landroid/widget/PopupWindow;

.method constructor <init>(Landroid/widget/PopupWindow;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 2
  .prologue
  .line 91
    iput-object p1, p0, Lcom/techno/technoui/themes/common/notification/AppInfoPopup$2;->val$pw:Landroid/widget/PopupWindow;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onDismiss()V
  .registers 3
  .prologue
  .line 94
    sget-object v0, Lcom/techno/technoui/themes/common/notification/AppInfoPopup;->open:Landroid/widget/PopupWindow;
    iget-object v1, p0, Lcom/techno/technoui/themes/common/notification/AppInfoPopup$2;->val$pw:Landroid/widget/PopupWindow;
    if-ne v0, v1, :L0
  .line 95
    const/4 v0, 0
    sput-object v0, Lcom/techno/technoui/themes/common/notification/AppInfoPopup;->open:Landroid/widget/PopupWindow;
  :L0
  .line 97
    return-void
.end method
