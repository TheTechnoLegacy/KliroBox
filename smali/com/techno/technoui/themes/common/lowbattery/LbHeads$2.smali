.class public Lcom/techno/technoui/themes/common/lowbattery/LbHeads$2;
.super Ljava/lang/Object;
.implements Landroid/content/DialogInterface$OnDismissListener;
.source "LbHeads.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/lowbattery/LbHeads;->holo(Lcom/techno/technoui/themes/common/lowbattery/LowBattery;Z)Z
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$dg:Landroid/app/AlertDialog;

.field final synthetic val$lb:Lcom/techno/technoui/themes/common/lowbattery/LowBattery;

.method constructor <init>(Landroid/app/AlertDialog;Lcom/techno/technoui/themes/common/lowbattery/LowBattery;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 178
    iput-object p1, p0, Lcom/techno/technoui/themes/common/lowbattery/LbHeads$2;->val$dg:Landroid/app/AlertDialog;
    iput-object p2, p0, Lcom/techno/technoui/themes/common/lowbattery/LbHeads$2;->val$lb:Lcom/techno/technoui/themes/common/lowbattery/LowBattery;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onDismiss(Landroid/content/DialogInterface;)V
  .registers 4
  .prologue
  .line 181
    sget-object v0, Lcom/techno/technoui/themes/common/lowbattery/LbHeads;->dlg:Landroid/app/AlertDialog;
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lowbattery/LbHeads$2;->val$dg:Landroid/app/AlertDialog;
    if-ne v0, v1, :L0
  .line 182
    const/4 v0, 0
    sput-object v0, Lcom/techno/technoui/themes/common/lowbattery/LbHeads;->dlg:Landroid/app/AlertDialog;
  .line 183
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LbHeads$2;->val$lb:Lcom/techno/technoui/themes/common/lowbattery/LowBattery;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->dismiss()V
  :L0
  .line 185
    return-void
.end method
