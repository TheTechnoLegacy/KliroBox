.class public Lcom/techno/technoui/themes/lollipop/panel/P51Shade$8;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "P51Shade.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->clearAll()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;

.field final synthetic val$keys:Ljava/util/ArrayList;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;Ljava/util/ArrayList;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 394
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$8;->this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$8;->val$keys:Ljava/util/ArrayList;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 397
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$8;->this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->access$1100(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    move-result-object v0
    new-instance v1, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$8$1;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$8$1;-><init>(Lcom/techno/technoui/themes/lollipop/panel/P51Shade$8;)V
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->post(Ljava/lang/Runnable;)Z
  .line 407
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$8;->this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->collapse()V
  .line 408
    return-void
.end method
