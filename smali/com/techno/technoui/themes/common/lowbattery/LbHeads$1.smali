.class public Lcom/techno/technoui/themes/common/lowbattery/LbHeads$1;
.super Ljava/lang/Object;
.implements Landroid/content/DialogInterface$OnClickListener;
.source "LbHeads.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/lowbattery/LbHeads;->holo(Lcom/techno/technoui/themes/common/lowbattery/LowBattery;Z)Z
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$lb:Lcom/techno/technoui/themes/common/lowbattery/LowBattery;

.method constructor <init>(Lcom/techno/technoui/themes/common/lowbattery/LowBattery;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 2
  .prologue
  .line 167
    iput-object p1, p0, Lcom/techno/technoui/themes/common/lowbattery/LbHeads$1;->val$lb:Lcom/techno/technoui/themes/common/lowbattery/LowBattery;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
  .registers 4
  .prologue
  .line 170
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LbHeads$1;->val$lb:Lcom/techno/technoui/themes/common/lowbattery/LowBattery;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->usage()V
  .line 171
    return-void
.end method
