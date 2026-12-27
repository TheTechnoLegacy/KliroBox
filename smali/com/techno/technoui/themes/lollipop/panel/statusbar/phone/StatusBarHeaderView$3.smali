.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$3;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/UserInfoController$OnUserInfoChangedListener;
.source "StatusBarHeaderView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->setUserInfoController(Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/UserInfoController;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;)V
  .registers 2
  .prologue
  .line 485
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$3;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onUserInfoChanged(Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V
  .registers 4
  .prologue
  .line 488
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$3;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->access$500(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;)Landroid/widget/ImageView;
    move-result-object v0
    invoke-virtual { v0, p2 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 489
    return-void
.end method
