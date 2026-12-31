.class public Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$6;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "H32Panel.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->buildSettings()Landroid/widget/LinearLayout;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;

.method constructor <init>(Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;)V
  .registers 2
  .prologue
  .line 264
    iput-object p1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$6;->this$0:Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .prologue
  .line 268
    invoke-static { }, Lcom/techno/technoui/UiNotificationListener;->cancelAll()V
  :L1
  .line 272
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$6;->this$0:Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->swapPanels()V
  .line 273
    return-void
  :L2
  .line 269
    move-exception v0
    goto :L1
.end method
