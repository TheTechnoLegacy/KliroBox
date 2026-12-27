.class public Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42$2;
.super Ljava/lang/Object;
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;
.source "SearchPanelView42.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;

.method constructor <init>(Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;)V
  .registers 2
  .prologue
  .line 148
    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42$2;->this$0:Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onPreDraw()Z
  .registers 2
  .prologue
  .line 150
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42$2;->this$0:Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->getViewTreeObserver()Landroid/view/ViewTreeObserver;
    move-result-object v0
    invoke-virtual { v0, p0 }, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V
  .line 151
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42$2;->this$0:Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;
    invoke-static { v0 }, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->access$100(Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;)Lcom/techno/technoui/themes/jellybean/glowpad/GlowPad42;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/glowpad/GlowPad42;->resumeAnimations()V
  .line 152
    const/4 v0, 0
    return v0
.end method
