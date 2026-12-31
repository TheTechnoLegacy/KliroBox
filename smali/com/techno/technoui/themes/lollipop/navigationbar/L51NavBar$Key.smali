.class public final Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;
.super Landroid/widget/ImageView;
.source "L51NavBar.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 17
  name = "Key"
.end annotation

.field final action:I

.field final ime:I

.field final normal:I

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)V
  .registers 8
  .prologue
  .line 28
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;->this$0:Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;
  .line 29
    invoke-direct { p0, p2 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
  .line 30
    iput p3, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;->action:I
  .line 31
    invoke-static { p2, p4 }, Lcom/techno/technoui/themes/lollipop/L51Res;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;->normal:I
  .line 32
    if-nez p5, :L1
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;->normal:I
  :L0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;->ime:I
  .line 33
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;->normal:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;->setImageResource(I)V
  .line 34
    sget-object v0, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 35
    const/4 v0, 1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;->setClickable(Z)V
  .line 36
    new-instance v0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;
    const/high16 v1, 0x42be0000
    invoke-static { p2, v1 }, Lcom/techno/technoui/themes/lollipop/L51Res;->dp(Landroid/content/Context;F)I
    move-result v1
    invoke-direct { v0, v1 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;-><init>(I)V
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 37
    return-void
  :L1
  .line 32
    invoke-static { p2, p5 }, Lcom/techno/technoui/themes/lollipop/L51Res;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v0
    goto :L0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 7
  .prologue
    const/4 v4, 0
    const/4 v0, 0
    const/4 v1, 1
  .line 45
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v2
    packed-switch v2, :L7
  .line 67
    invoke-super { p0, p1 }, Landroid/widget/ImageView;->onTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v1
  :L0
    return v1
  :L1
  .line 47
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;->setPressed(Z)V
  .line 48
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;->performHapticFeedback(I)Z
    goto :L0
  :L2
  .line 51
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v2
    cmpl-float v2, v2, v4
    if-ltz v2, :L3
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;->getWidth()I
    move-result v3
    int-to-float v3, v3
    cmpg-float v2, v2, v3
    if-gtz v2, :L3
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v2
    cmpl-float v2, v2, v4
    if-ltz v2, :L3
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;->getHeight()I
    move-result v3
    int-to-float v3, v3
    cmpg-float v2, v2, v3
    if-gtz v2, :L3
    move v0, v1
  :L3
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;->setPressed(Z)V
    goto :L0
  :L4
  .line 54
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;->isPressed()Z
    move-result v2
  .line 55
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;->setPressed(Z)V
  .line 56
    if-eqz v2, :L0
  .line 57
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;->this$0:Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;
    iget-object v0, v0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;->hook:Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Hook;
    if-eqz v0, :L5
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;->this$0:Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;
    iget-object v0, v0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;->hook:Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Hook;
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;->action:I
    invoke-interface { v0, v2 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Hook;->onKeyAction(I)Z
    move-result v0
    if-nez v0, :L0
  :L5
  .line 60
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;->this$0:Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;
    iget-object v0, v0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;->svc:Landroid/accessibilityservice/AccessibilityService;
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;->action:I
    invoke-static { v0, v2 }, Lcom/techno/technoui/themes/common/recents/Rc;->perform(Landroid/accessibilityservice/AccessibilityService;I)Z
    goto :L0
  :L6
  .line 64
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;->setPressed(Z)V
    goto :L0
  .line 45
  :L7
  .packed-switch 0
    :L1
    :L4
    :L2
    :L6
  .end packed-switch
.end method

.method setIme(Z)V
  .registers 3
  .prologue
  .line 40
    if-eqz p1, :L1
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;->ime:I
  :L0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;->setImageResource(I)V
  .line 41
    return-void
  :L1
  .line 40
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;->normal:I
    goto :L0
.end method
