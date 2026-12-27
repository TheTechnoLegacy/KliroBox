.class public Lcom/techno/technoui/themes/keylimepie/assist/SearchPanelView44$2;
.super Ljava/lang/Object;
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;
.source "SearchPanelView44.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/keylimepie/assist/SearchPanelView44;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/assist/SearchPanelView44;

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/assist/SearchPanelView44;)V
  .registers 2
  .prologue
  .line 145
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/assist/SearchPanelView44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/assist/SearchPanelView44;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onPreDraw()Z
  .registers 2
  .prologue
  .line 147
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/assist/SearchPanelView44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/assist/SearchPanelView44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/assist/SearchPanelView44;->getViewTreeObserver()Landroid/view/ViewTreeObserver;
    move-result-object v0
    invoke-virtual { v0, p0 }, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V
  .line 148
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/assist/SearchPanelView44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/assist/SearchPanelView44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/assist/SearchPanelView44;->access$100(Lcom/techno/technoui/themes/keylimepie/assist/SearchPanelView44;)Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->resumeAnimations()V
  .line 149
    const/4 v0, 0
    return v0
.end method
