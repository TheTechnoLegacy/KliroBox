.class public Lcom/techno/technoui/themes/gingerbread/notification/G23Panel$2;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "G23Panel.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;

.method constructor <init>(Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;)V
  .registers 2
  .prologue
  .line 93
    iput-object p1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel$2;->this$0:Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .prologue
  .line 96
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel$2;->this$0:Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->doRevealAnimation()V
  .line 97
    return-void
.end method
