.class Lcom/techno/technoui/VolumePanel$10;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "VolumePanel.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/VolumePanel;->rowView(Lcom/techno/technoui/VolumePanel$Row;Z)Landroid/widget/LinearLayout;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/VolumePanel;

.method constructor <init>(Lcom/techno/technoui/VolumePanel;)V
  .registers 2
  .prologue
  .line 414
    iput-object p1, p0, Lcom/techno/technoui/VolumePanel$10;->this$0:Lcom/techno/technoui/VolumePanel;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 3
  .prologue
  .line 417
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel$10;->this$0:Lcom/techno/technoui/VolumePanel;
    invoke-virtual { v0 }, Lcom/techno/technoui/VolumePanel;->startSecondary()V
  .line 418
    return-void
.end method
