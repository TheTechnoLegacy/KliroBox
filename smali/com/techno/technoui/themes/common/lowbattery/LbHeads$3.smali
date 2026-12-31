.class public Lcom/techno/technoui/themes/common/lowbattery/LbHeads$3;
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
  .line 318
    iput-object p1, p0, Lcom/techno/technoui/themes/common/lowbattery/LbHeads$3;->val$lb:Lcom/techno/technoui/themes/common/lowbattery/LowBattery;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 4
  :L0
  .prologue
  .line 322
    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.settings.BATTERY_SAVER_SETTINGS"
    invoke-direct { v0, v1 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
  .line 323
    const/high16 v1, 0x58800000
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;
  .line 324
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lowbattery/LbHeads$3;->val$lb:Lcom/techno/technoui/themes/common/lowbattery/LowBattery;
    iget-object v1, v1, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v1, v0 }, Landroid/accessibilityservice/AccessibilityService;->startActivity(Landroid/content/Intent;)V
  :L1
  .line 328
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LbHeads$3;->val$lb:Lcom/techno/technoui/themes/common/lowbattery/LowBattery;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->dismiss()V
  .line 329
    return-void
  :L2
  .line 325
    move-exception v0
    goto :L1
.end method
