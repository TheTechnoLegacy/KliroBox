.class public Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41$2;
.super Ljava/lang/Object;
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;
.source "SearchPanelView41.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41;

.method constructor <init>(Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41;)V
  .registers 2
  .prologue
  .line 141
    iput-object p1, p0, Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41$2;->this$0:Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onPreDraw()Z
  .registers 2
  .prologue
  .line 143
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41$2;->this$0:Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41;->getViewTreeObserver()Landroid/view/ViewTreeObserver;
    move-result-object v0
    invoke-virtual { v0, p0 }, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V
  .line 144
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41$2;->this$0:Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41;->access$100(Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41;)Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->resumeAnimations()V
  .line 145
    const/4 v0, 0
    return v0
.end method
