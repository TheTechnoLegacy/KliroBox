.class public Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$2;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "PatternUnlockScreen23.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;-><init>(Landroid/content/Context;Landroid/content/res/Configuration;Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;I)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;

.method constructor <init>(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;)V
  .registers 2
  .prologue
  .line 202
    iput-object p1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$2;->this$0:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 3
  .prologue
  .line 204
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$2;->this$0:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;
    invoke-static { v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->access$100(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;)Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;
    move-result-object v0
    invoke-interface { v0 }, Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;->takeEmergencyCallAction()V
  .line 205
    return-void
.end method
