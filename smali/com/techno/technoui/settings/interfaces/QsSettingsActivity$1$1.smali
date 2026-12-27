.class public Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$1$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "QsSettingsActivity.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$1;->onDelete(I)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$1;

.method constructor <init>(Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$1;)V
  .registers 2
  .prologue
  .line 95
    iput-object p1, p0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$1$1;->this$1:Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$1;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .prologue
  .line 97
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$1$1;->this$1:Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$1;
    iget-object v0, v0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$1;->this$0:Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;
    invoke-virtual { v0 }, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->genTiles()V
  .line 98
    return-void
.end method
