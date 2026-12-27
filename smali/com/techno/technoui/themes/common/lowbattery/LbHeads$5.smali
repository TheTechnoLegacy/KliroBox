.class public Lcom/techno/technoui/themes/common/lowbattery/LbHeads$5;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "LbHeads.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/lowbattery/LbHeads;->build(Lcom/techno/technoui/themes/common/lowbattery/LowBattery;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$lb:Lcom/techno/technoui/themes/common/lowbattery/LowBattery;

.field final synthetic val$rt:Landroid/widget/FrameLayout;

.method constructor <init>(Lcom/techno/technoui/themes/common/lowbattery/LowBattery;Landroid/widget/FrameLayout;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 339
    iput-object p1, p0, Lcom/techno/technoui/themes/common/lowbattery/LbHeads$5;->val$lb:Lcom/techno/technoui/themes/common/lowbattery/LowBattery;
    iput-object p2, p0, Lcom/techno/technoui/themes/common/lowbattery/LbHeads$5;->val$rt:Landroid/widget/FrameLayout;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 342
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LbHeads$5;->val$lb:Lcom/techno/technoui/themes/common/lowbattery/LowBattery;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->root:Landroid/widget/FrameLayout;
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lowbattery/LbHeads$5;->val$rt:Landroid/widget/FrameLayout;
    if-ne v0, v1, :L0
  .line 343
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LbHeads$5;->val$lb:Lcom/techno/technoui/themes/common/lowbattery/LowBattery;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->dismiss()V
  :L0
  .line 345
    return-void
.end method
