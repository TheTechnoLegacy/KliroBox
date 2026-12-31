.class public Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$8;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "H32Recents.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->item([Ljava/lang/Object;)Landroid/view/View;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;

.method constructor <init>(Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;)V
  .registers 2
  .prologue
  .line 318
    iput-object p1, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$8;->this$0:Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 4
  :L0
  .prologue
  .line 322
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$8;->this$0:Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;
    iget-object v1, v0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { p1 }, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/content/Intent;
    invoke-virtual { v1, v0 }, Landroid/accessibilityservice/AccessibilityService;->startActivity(Landroid/content/Intent;)V
  :L1
  .line 326
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$8;->this$0:Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->hide(Z)V
  .line 327
    return-void
  :L2
  .line 323
    move-exception v0
    goto :L1
.end method
