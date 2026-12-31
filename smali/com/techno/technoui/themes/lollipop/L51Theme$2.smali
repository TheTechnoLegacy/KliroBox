.class public Lcom/techno/technoui/themes/lollipop/L51Theme$2;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "L51Theme.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/L51Theme;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/L51Theme;)V
  .registers 2
  .prologue
  .line 47
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$2;->this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 50
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$2;->this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$2;->this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;
    iget-object v1, v1, Lcom/techno/technoui/themes/lollipop/L51Theme;->last:[Landroid/service/notification/StatusBarNotification;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/L51Theme;->onNotificationsChanged([Landroid/service/notification/StatusBarNotification;)V
  .line 51
    return-void
.end method
