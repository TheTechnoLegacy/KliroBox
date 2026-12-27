.class public Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$2;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$SimStateCallback;
.source "KeyguardStatusViewManager40.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;

.method constructor <init>(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;)V
  .registers 2
  .prologue
  .line 660
    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$2;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onSimStateChanged(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;)V
  .registers 3
  .prologue
  .line 663
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$2;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;
    invoke-static { v0, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->access$1000(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;)V
  .line 664
    return-void
.end method
