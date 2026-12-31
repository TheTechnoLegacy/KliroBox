.class public Lcom/techno/technoui/themes/common/lowbattery/LbHeads$4;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "LbHeads.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/lowbattery/LbHeads;->build(Lcom/techno/technoui/themes/common/lowbattery/LowBattery;)V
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
  .line 331
    iput-object p1, p0, Lcom/techno/technoui/themes/common/lowbattery/LbHeads$4;->val$lb:Lcom/techno/technoui/themes/common/lowbattery/LowBattery;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 3
  .prologue
  .line 334
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LbHeads$4;->val$lb:Lcom/techno/technoui/themes/common/lowbattery/LowBattery;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->usage()V
  .line 335
    return-void
.end method
