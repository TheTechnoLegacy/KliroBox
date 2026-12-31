.class public Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel$4;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "H32PhonePanel.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;-><init>(Landroid/accessibilityservice/AccessibilityService;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;

.method constructor <init>(Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;)V
  .registers 2
  .prologue
  .line 212
    iput-object p1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel$4;->this$0:Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .prologue
  .line 216
    invoke-static { }, Lcom/techno/technoui/UiNotificationListener;->cancelAll()V
  :L1
  .line 220
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel$4;->this$0:Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->animateCollapse()V
  .line 221
    return-void
  :L2
  .line 217
    move-exception v0
    goto :L1
.end method
