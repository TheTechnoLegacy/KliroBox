.class public Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "H32PhonePanel.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;

.method constructor <init>(Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;)V
  .registers 2
  .prologue
  .line 87
    iput-object p1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel$1;->this$0:Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .prologue
  .line 90
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel$1;->this$0:Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->doAnimation()V
  .line 91
    return-void
.end method
