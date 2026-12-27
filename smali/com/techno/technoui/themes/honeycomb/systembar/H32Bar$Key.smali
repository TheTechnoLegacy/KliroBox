.class public Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Key;
.super Landroid/widget/ImageView;
.source "H32Bar.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = "Key"
.end annotation

.field final action:I

.field final ime:Ljava/lang/String;

.field imeOn:Z

.field final normal:Ljava/lang/String;

.field final synthetic this$0:Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;

.method constructor <init>(Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)V
  .registers 7
  .prologue
  .line 49
    iput-object p1, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Key;->this$0:Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;
  .line 50
    invoke-direct { p0, p2 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
  .line 51
    iput p3, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Key;->action:I
  .line 52
    iput-object p4, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Key;->normal:Ljava/lang/String;
  .line 53
    iput-object p5, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Key;->ime:Ljava/lang/String;
  .line 54
    sget-object v0, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Key;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 55
    invoke-static { p2, p4 }, Lcom/techno/technoui/themes/honeycomb/H32R;->d(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Key;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 56
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 7
  .prologue
    const/4 v0, 0
    const/4 v1, 1
  .line 67
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v2
    packed-switch v2, :L6
  .line 90
    invoke-super { p0, p1 }, Landroid/widget/ImageView;->onTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v1
  :L0
    return v1
  :L1
  .line 69
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Key;->setPressed(Z)V
    goto :L0
  :L2
  .line 72
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Key;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-static { v2 }, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I
    move-result v2
  .line 73
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v3
    neg-int v4, v2
    int-to-float v4, v4
    cmpl-float v3, v3, v4
    if-ltz v3, :L3
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v3
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Key;->getWidth()I
    move-result v4
    add-int/2addr v4, v2
    int-to-float v4, v4
    cmpg-float v3, v3, v4
    if-gez v3, :L3
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v3
    neg-int v4, v2
    int-to-float v4, v4
    cmpl-float v3, v3, v4
    if-ltz v3, :L3
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v3
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Key;->getHeight()I
    move-result v4
    add-int/2addr v2, v4
    int-to-float v2, v2
    cmpg-float v2, v3, v2
    if-gez v2, :L3
    move v0, v1
  :L3
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Key;->setPressed(Z)V
    goto :L0
  :L4
  .line 76
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Key;->isPressed()Z
    move-result v2
  .line 77
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Key;->setPressed(Z)V
  .line 78
    if-eqz v2, :L0
  .line 79
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Key;->playSoundEffect(I)V
  .line 80
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Key;->this$0:Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;
    iget-object v0, v0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->host:Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Host;
    iget v2, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Key;->action:I
    invoke-interface { v0, v2 }, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Host;->onKey(I)Z
    move-result v0
    if-nez v0, :L0
  .line 83
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Key;->this$0:Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;
    iget-object v0, v0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->svc:Landroid/accessibilityservice/AccessibilityService;
    iget v2, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Key;->action:I
    invoke-static { v0, v2 }, Lcom/techno/technoui/themes/common/recents/Rc;->perform(Landroid/accessibilityservice/AccessibilityService;I)Z
    goto :L0
  :L5
  .line 87
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Key;->setPressed(Z)V
    goto :L0
  .line 67
  :L6
  .packed-switch 0
    :L1
    :L4
    :L2
    :L5
  .end packed-switch
.end method

.method setIme(Z)V
  .registers 4
  .prologue
  .line 59
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Key;->ime:Ljava/lang/String;
    if-eqz v0, :L1
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Key;->imeOn:Z
    if-eq p1, v0, :L1
  .line 60
    iput-boolean p1, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Key;->imeOn:Z
  .line 61
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Key;->getContext()Landroid/content/Context;
    move-result-object v1
    if-eqz p1, :L2
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Key;->ime:Ljava/lang/String;
  :L0
    invoke-static { v1, v0 }, Lcom/techno/technoui/themes/honeycomb/H32R;->d(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Key;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  :L1
  .line 63
    return-void
  :L2
  .line 61
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Key;->normal:Ljava/lang/String;
    goto :L0
.end method
