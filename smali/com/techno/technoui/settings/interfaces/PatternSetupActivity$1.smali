.class public Lcom/techno/technoui/settings/interfaces/PatternSetupActivity$1;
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
  .line 53
    iput-object p1, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity$1;->this$0:Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 4
  .prologue
  .line 55
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity$1;->this$0:Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;
    invoke-static { v0 }, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->access$000(Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;)I
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity$1;->this$0:Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;
    invoke-static { v0 }, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->access$000(Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;)I
    move-result v0
    const/4 v1, 3
    if-ne v0, v1, :L2
  :L0
  .line 56
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity$1;->this$0:Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;
    invoke-virtual { v0 }, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->finish()V
  :L1
  .line 60
    return-void
  :L2
  .line 58
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity$1;->this$0:Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;
    invoke-static { v0 }, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->access$100(Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;)V
    goto :L1
.end method
