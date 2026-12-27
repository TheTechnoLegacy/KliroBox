.class public Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$6$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "G23Recents.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$6;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$6;

.field final synthetic val$out:Ljava/util/List;

.method constructor <init>(Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$6;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 443
    iput-object p1, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$6$1;->this$0:Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$6;
    iput-object p2, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$6$1;->val$out:Ljava/util/List;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 445
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$6$1;->this$0:Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$6;
    iget v0, v0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$6;->val$my:I
    sget v1, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->token:I
    if-ne v0, v1, :L0
    sget-object v0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->root:Landroid/view/View;
    if-nez v0, :L1
  :L0
  .line 449
    return-void
  :L1
  .line 448
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$6$1;->this$0:Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$6;
    iget-object v0, v0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$6;->val$s:Landroid/accessibilityservice/AccessibilityService;
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$6$1;->val$out:Ljava/util/List;
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->fill(Landroid/content/Context;Ljava/util/List;)V
    goto :L0
.end method
