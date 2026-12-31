.class public Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$2$1;
.super Ljava/lang/Object;
.implements Landroid/content/DialogInterface$OnClickListener;
.source "QsSettingsActivity.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$2;->onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$2;

.method constructor <init>(Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$2;)V
  .registers 2
  .prologue
  .line 109
    iput-object p1, p0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$2$1;->this$1:Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$2;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
  .registers 6
  .prologue
  .line 111
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$2$1;->this$1:Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$2;
    iget-object v0, v0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$2;->this$0:Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;
    invoke-virtual { v0 }, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->current()Ljava/util/ArrayList;
    move-result-object v0
  .line 112
    iget-object v1, p0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$2$1;->this$1:Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$2;
    iget-object v1, v1, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$2;->this$0:Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;
    invoke-static { v1 }, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->access$100(Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;)Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$TileAdapter;
    move-result-object v1
    invoke-virtual { v1, p2 }, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$TileAdapter;->getTileId(I)I
    move-result v1
  .line 113
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-virtual { v0, v2 }, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :L0
  .line 114
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-virtual { v0, v2 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 115
    iget-object v2, p0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$2$1;->this$1:Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$2;
    iget-object v2, v2, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$2;->this$0:Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;
    invoke-virtual { v2, v0 }, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->save(Ljava/util/ArrayList;)V
  .line 116
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$2$1;->this$1:Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$2;
    iget-object v0, v0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$2;->this$0:Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;
    const/4 v2, 1
    invoke-virtual { v0, v1, v2 }, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->addTile(IZ)V
  :L0
  .line 118
    return-void
.end method
