.class public Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40$4;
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
  .line 130
    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40$4;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 5
  .prologue
    const/4 v2, 0
  .line 132
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40$4;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->access$400(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;)I
    move-result v0
    if-eqz v0, :L0
  .line 133
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40$4;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40$4;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;
    invoke-static { v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->access$400(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;)I
    move-result v1
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->access$500(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;I)V
  .line 134
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40$4;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;
    invoke-static { v0, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->access$402(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;I)I
  .line 135
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40$4;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;
    invoke-static { v0, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->access$600(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;Z)V
  :L0
  .line 137
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40$4;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;
    invoke-static { v0, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->access$702(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;Z)Z
  .line 138
    return-void
.end method
