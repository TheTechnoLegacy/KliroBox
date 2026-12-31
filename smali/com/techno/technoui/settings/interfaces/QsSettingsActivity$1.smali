.class public Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$1;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/settings/interfaces/QsDragGrid$OnRearrangeListener;
.source "QsSettingsActivity.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;

.method constructor <init>(Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;)V
  .registers 2
  .prologue
  .line 76
    iput-object p1, p0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$1;->this$0:Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onDelete(I)V
  .registers 4
  .prologue
  .line 88
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$1;->this$0:Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;
    invoke-virtual { v0 }, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->current()Ljava/util/ArrayList;
    move-result-object v0
  .line 89
    if-ltz p1, :L0
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v1
    if-ge p1, v1, :L0
  .line 90
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;
  :L0
  .line 92
    iget-object v1, p0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$1;->this$0:Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->save(Ljava/util/ArrayList;)V
  .line 93
    invoke-virtual { v0 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    if-eqz v0, :L1
  .line 95
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$1;->this$0:Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;
    invoke-static { v0 }, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->access$000(Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;)Lcom/techno/technoui/settings/interfaces/QsDragGrid;
    move-result-object v0
    new-instance v1, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$1$1;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$1$1;-><init>(Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$1;)V
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->post(Ljava/lang/Runnable;)Z
  :L1
  .line 101
    return-void
.end method

.method public onRearrange(II)V
  .registers 6
  .prologue
  .line 78
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$1;->this$0:Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;
    invoke-virtual { v0 }, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->current()Ljava/util/ArrayList;
    move-result-object v1
  .line 79
    if-ltz p1, :L0
    invoke-virtual { v1 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-lt p1, v0, :L1
  :L0
  .line 85
    return-void
  :L1
  .line 82
    invoke-virtual { v1, p1 }, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Integer;
  .line 83
    invoke-virtual { v1 }, Ljava/util/ArrayList;->size()I
    move-result v2
    invoke-static { p2, v2 }, Ljava/lang/Math;->min(II)I
    move-result v2
    invoke-virtual { v1, v2, v0 }, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V
  .line 84
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$1;->this$0:Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->save(Ljava/util/ArrayList;)V
    goto :L0
.end method
