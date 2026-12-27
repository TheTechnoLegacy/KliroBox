.class public Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel$6;
.super Landroid/widget/FrameLayout;
.source "H32PhonePanel.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->makeRow(Landroid/service/notification/StatusBarNotification;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;

.method constructor <init>(Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;Landroid/content/Context;)V
  .registers 3
  .prologue
  .line 445
    iput-object p1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel$6;->this$0:Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;
    invoke-direct { p0, p2 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 3
  .prologue
  .line 448
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel$6;->onTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v0
    return v0
.end method
