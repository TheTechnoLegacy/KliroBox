.class public Lcom/techno/technoui/settings/interfaces/PatternSetupActivity$2;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "PatternSetupActivity.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;

.method constructor <init>(Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;)V
  .registers 2
  .prologue
  .line 62
    iput-object p1, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity$2;->this$0:Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 5
  .prologue
  .line 64
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity$2;->this$0:Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;
    invoke-static { v0 }, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->access$000(Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;)I
    move-result v0
    const/4 v1, 1
    if-ne v0, v1, :L1
  .line 65
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity$2;->this$0:Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;
    new-instance v1, Ljava/util/ArrayList;
    iget-object v2, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity$2;->this$0:Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;
    invoke-static { v2 }, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->access$300(Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;)Ljava/util/List;
    move-result-object v2
    invoke-direct { v1, v2 }, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    invoke-static { v0, v1 }, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->access$202(Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;Ljava/util/List;)Ljava/util/List;
  .line 66
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity$2;->this$0:Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;
    const/4 v1, 2
    invoke-static { v0, v1 }, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->access$002(Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;I)I
  .line 67
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity$2;->this$0:Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;
    invoke-static { v0 }, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->access$400(Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;)Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->clearPattern()V
  .line 68
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity$2;->this$0:Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;
    invoke-static { v0 }, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->access$400(Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;)Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->enableInput()V
  .line 69
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity$2;->this$0:Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;
    invoke-static { v0 }, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->access$500(Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;)V
  :L0
  .line 75
    return-void
  :L1
  .line 70
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity$2;->this$0:Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;
    invoke-static { v0 }, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->access$000(Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;)I
    move-result v0
    const/4 v1, 3
    if-ne v0, v1, :L0
  .line 71
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity$2;->this$0:Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;
    iget-object v1, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity$2;->this$0:Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;
    invoke-static { v1 }, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->access$200(Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;)Ljava/util/List;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/common/lockscreen/PatternStore;->save(Landroid/content/Context;Ljava/util/List;)V
  .line 72
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity$2;->this$0:Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;
    const-string v1, "Pattern saved"
    const/4 v2, 0
    invoke-static { v0, v1, v2 }, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/widget/Toast;->show()V
  .line 73
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity$2;->this$0:Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;
    invoke-virtual { v0 }, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->finish()V
    goto :L0
.end method
