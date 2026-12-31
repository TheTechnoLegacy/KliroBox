.class final Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$TriggerTouch;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnTouchListener;
.source "Jt41Bar.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 18
  name = "TriggerTouch"
.end annotation

.field private final hilite:Ljava/lang/Runnable;

.field final synthetic this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;

.field private vt:Landroid/view/VelocityTracker;

.field private x:F

.field private y:F

.method private constructor <init>(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;)V
  .registers 3
  .prologue
  .line 297
    iput-object p1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$TriggerTouch;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 300
    new-instance v0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$TriggerTouch$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$TriggerTouch$1;-><init>(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$TriggerTouch;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$TriggerTouch;->hilite:Ljava/lang/Runnable;
    return-void
.end method

.method synthetic constructor <init>(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$1;)V
  .registers 3
  .prologue
  .line 297
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$TriggerTouch;-><init>(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;)V
    return-void
.end method

.method private hilite(Z)V
  .registers 6
  .prologue
  .line 308
    if-eqz p1, :L1
  .line 309
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$TriggerTouch;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->access$300(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;)Landroid/widget/LinearLayout;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$TriggerTouch;->hilite:Ljava/lang/Runnable;
    const-wide/16 v2, 100
    invoke-virtual { v0, v1, v2, v3 }, Landroid/widget/LinearLayout;->postDelayed(Ljava/lang/Runnable;J)Z
  :L0
  .line 314
    return-void
  :L1
  .line 311
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$TriggerTouch;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->access$300(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;)Landroid/widget/LinearLayout;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$TriggerTouch;->hilite:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->removeCallbacks(Ljava/lang/Runnable;)Z
  .line 312
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$TriggerTouch;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->access$300(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;)Landroid/widget/LinearLayout;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
    goto :L0
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
  .registers 9
  .prologue
    const/4 v5, 0
    const/4 v4, 0
    const/4 v3, 1
  .line 318
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v0
    packed-switch v0, :L5
  :L0
  .line 338
    invoke-direct { p0, v4 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$TriggerTouch;->hilite(Z)V
  .line 339
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$TriggerTouch;->vt:Landroid/view/VelocityTracker;
    if-eqz v0, :L2
  .line 340
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$TriggerTouch;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->access$000(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;)Landroid/accessibilityservice/AccessibilityService;
    move-result-object v0
    invoke-static { v0 }, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I
    move-result v0
  .line 341
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v1
    if-ne v1, v3, :L1
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getX()F
    move-result v1
    iget v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$TriggerTouch;->x:F
    sub-float/2addr v1, v2
    invoke-static { v1 }, Ljava/lang/Math;->abs(F)F
    move-result v1
    int-to-float v2, v0
    cmpg-float v1, v1, v2
    if-gez v1, :L1
  .line 342
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getY()F
    move-result v1
    iget v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$TriggerTouch;->y:F
    sub-float/2addr v1, v2
    invoke-static { v1 }, Ljava/lang/Math;->abs(F)F
    move-result v1
    int-to-float v0, v0
    cmpg-float v0, v1, v0
    if-gez v0, :L1
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getY()F
    move-result v0
    invoke-virtual { p1 }, Landroid/view/View;->getBottom()I
    move-result v1
    int-to-float v1, v1
    cmpg-float v0, v0, v1
    if-gez v0, :L1
  .line 343
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$TriggerTouch;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->access$200(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;)Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Host;
    move-result-object v0
    invoke-interface { v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Host;->openPanel()V
  .line 344
    invoke-virtual { p1, v4 }, Landroid/view/View;->playSoundEffect(I)V
  :L1
  .line 346
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$TriggerTouch;->vt:Landroid/view/VelocityTracker;
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->recycle()V
  .line 347
    iput-object v5, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$TriggerTouch;->vt:Landroid/view/VelocityTracker;
  :L2
  .line 349
    return v3
  :L3
  .line 320
    invoke-static { }, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$TriggerTouch;->vt:Landroid/view/VelocityTracker;
  .line 321
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$TriggerTouch;->x:F
  .line 322
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getY()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$TriggerTouch;->y:F
  .line 323
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$TriggerTouch;->hilite(Z)V
    goto :L2
  :L4
  .line 326
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$TriggerTouch;->vt:Landroid/view/VelocityTracker;
    if-eqz v0, :L2
  .line 327
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$TriggerTouch;->vt:Landroid/view/VelocityTracker;
    invoke-virtual { v0, p2 }, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V
  .line 328
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$TriggerTouch;->vt:Landroid/view/VelocityTracker;
    const/16 v1, 1000
    invoke-virtual { v0, v1 }, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V
  .line 329
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$TriggerTouch;->vt:Landroid/view/VelocityTracker;
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->getYVelocity()F
    move-result v0
    const/high16 v1, 0xc3960000
    cmpg-float v0, v0, v1
    if-gez v0, :L2
  .line 330
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$TriggerTouch;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->access$200(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;)Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Host;
    move-result-object v0
    invoke-interface { v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Host;->openPanel()V
  .line 331
    invoke-direct { p0, v4 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$TriggerTouch;->hilite(Z)V
  .line 332
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$TriggerTouch;->vt:Landroid/view/VelocityTracker;
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->recycle()V
  .line 333
    iput-object v5, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$TriggerTouch;->vt:Landroid/view/VelocityTracker;
    goto :L2
  .line 318
  :L5
  .packed-switch 0
    :L3
    :L0
    :L4
  .end packed-switch
.end method
