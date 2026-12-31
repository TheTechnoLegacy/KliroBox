.class public Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$2;
.super Ljava/lang/Object;
.implements Landroid/widget/AdapterView$OnItemClickListener;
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
  .line 103
    iput-object p1, p0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$2;->this$0:Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/widget/AdapterView",
      "<*>;",
      "Landroid/view/View;",
      "IJ)V"
    }
  .end annotation
  .registers 10
  .prologue
  .line 105
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$2;->this$0:Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;
    invoke-static { v0 }, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->access$000(Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;)Lcom/techno/technoui/settings/interfaces/QsDragGrid;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getChildCount()I
    move-result v0
    add-int/lit8 v0, v0, -1
    if-eq p3, v0, :L1
  :L0
  .line 121
    return-void
  :L1
  .line 108
    new-instance v0, Landroid/app/AlertDialog$Builder;
    iget-object v1, p0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$2;->this$0:Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;
    invoke-direct { v0, v1 }, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V
  .line 109
    const-string v1, "Choose a tile"
    invoke-virtual { v0, v1 }, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    move-result-object v1
    iget-object v2, p0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$2;->this$0:Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;
    invoke-static { v2 }, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->access$100(Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;)Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$TileAdapter;
    move-result-object v2
    new-instance v3, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$2$1;
    invoke-direct { v3, p0 }, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$2$1;-><init>(Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$2;)V
    invoke-virtual { v1, v2, v3 }, Landroid/app/AlertDialog$Builder;->setAdapter(Landroid/widget/ListAdapter;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
  .line 120
    invoke-virtual { v0 }, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/AlertDialog;->show()V
    goto :L0
.end method
