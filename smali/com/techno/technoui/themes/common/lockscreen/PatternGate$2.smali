.class public Lcom/techno/technoui/themes/common/lockscreen/PatternGate$2;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "PatternGate.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->emergency(Landroid/content/Context;I)Landroid/widget/Button;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/common/lockscreen/PatternGate;

.method constructor <init>(Lcom/techno/technoui/themes/common/lockscreen/PatternGate;)V
  .registers 2
  .prologue
  .line 113
    iput-object p1, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate$2;->this$0:Lcom/techno/technoui/themes/common/lockscreen/PatternGate;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 5
  :L0
  .prologue
  .line 116
    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.intent.action.DIAL"
    const-string v2, "tel:112"
    invoke-static { v2 }, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v2
    invoke-direct { v0, v1, v2 }, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V
  .line 117
    const/high16 v1, 0x10000000
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
  .line 118
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate$2;->this$0:Lcom/techno/technoui/themes/common/lockscreen/PatternGate;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { v1, v0 }, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
  :L1
  .line 122
    return-void
  :L2
  .line 119
    move-exception v0
    goto :L1
.end method
