.class public Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "Mw40.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;

.method constructor <init>(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;)V
  .registers 2
  .prologue
  .line 115
    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40$2;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 6
  .prologue
  .line 117
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40$2;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->ping()V
  .line 118
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40$2;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;
    const/4 v1, 0
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40$2;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;
    invoke-static { v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->access$000(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;)F
    move-result v2
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40$2;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;
    invoke-static { v3 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->access$100(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;)F
    move-result v3
    invoke-static { v0, v1, v2, v3 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->access$200(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;IFF)V
  .line 119
    return-void
.end method
