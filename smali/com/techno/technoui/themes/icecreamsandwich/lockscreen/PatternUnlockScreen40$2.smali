.class public Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$2;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "PatternUnlockScreen40.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;

.method constructor <init>(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;)V
  .registers 2
  .prologue
  .line 86
    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$2;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 4
  .prologue
  .line 88
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$2;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->access$100(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;)Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;
    move-result-object v0
    const/4 v1, 1
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;->forgotPattern(Z)V
  .line 89
    return-void
.end method
