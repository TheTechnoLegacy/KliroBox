.class public Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$5;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "KeyguardHostView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->addDefaultWidgets()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;

.method constructor <init>(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;)V
  .registers 2
  .prologue
  .line 492
    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$5;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 4
  .prologue
  .line 496
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$5;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->access$800(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;)Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardActivityLauncher;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardActivityLauncher;->launchWidgetPicker(I)V
  .line 497
    return-void
.end method
