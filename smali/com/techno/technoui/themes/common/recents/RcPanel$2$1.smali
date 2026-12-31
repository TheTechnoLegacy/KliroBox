.class public Lcom/techno/technoui/themes/common/recents/RcPanel$2$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "RcPanel.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/recents/RcPanel$2;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/common/recents/RcPanel$2;

.method constructor <init>(Lcom/techno/technoui/themes/common/recents/RcPanel$2;)V
  .registers 2
  .prologue
  .line 157
    iput-object p1, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$2$1;->this$0:Lcom/techno/technoui/themes/common/recents/RcPanel$2;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 160
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "am start -n "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$2$1;->this$0:Lcom/techno/technoui/themes/common/recents/RcPanel$2;
    iget-object v1, v1, Lcom/techno/technoui/themes/common/recents/RcPanel$2;->val$s:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v1 }, Landroid/accessibilityservice/AccessibilityService;->getPackageName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "/com.techno.technoui.themes.common.recents.RcActivity -f 0x10810000"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/recents/RcStore;->su(Ljava/lang/String;)Ljava/lang/String;
  .line 162
    return-void
.end method
