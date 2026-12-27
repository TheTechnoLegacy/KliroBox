.class public Lcom/techno/technoui/themes/lollipop/L51Theme$4;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnTouchListener;
.source "L51Theme.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/L51Theme;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/L51Theme;)V
  .registers 2
  .prologue
  .line 106
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$4;->this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 14
  .prologue
    const/4 v10, 4
    const/4 v9, 0
    const/4 v8, 1
  .line 109
    invoke-virtual { p1 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I
    move-result v0
  .line 110
    invoke-static { }, Lcom/techno/technoui/themes/common/notification/TapOpen;->tapMode()Z
    move-result v1
  .line 111
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$4;->this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/L51Theme;->useOwnShade()Z
    move-result v2
  .line 112
    if-eqz v2, :L3
    if-nez v1, :L3
  :L0
  .line 114
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$4;->this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;
    iget-object v0, v0, Lcom/techno/technoui/themes/lollipop/L51Theme;->shade:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    invoke-virtual { v0, p2 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->onStatusBarTouch(Landroid/view/MotionEvent;)V
  :L1
  .line 146
    return v8
  :L2
  .line 115
    move-exception v0
  .line 116
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$4;->this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;
    const-string v2, "touch"
    invoke-virtual { v1, v2, v0 }, Lcom/techno/technoui/themes/lollipop/L51Theme;->report(Ljava/lang/String;Ljava/lang/Throwable;)V
    goto :L1
  :L3
  .line 120
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v3
    packed-switch v3, :L10
  .line 145
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$4;->this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;
    iput-boolean v9, v0, Lcom/techno/technoui/themes/lollipop/L51Theme;->down:Z
    goto :L1
  :L4
  .line 122
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$4;->this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getRawX()F
    move-result v1
    iput v1, v0, Lcom/techno/technoui/themes/lollipop/L51Theme;->dx:F
  .line 123
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$4;->this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v1
    iput v1, v0, Lcom/techno/technoui/themes/lollipop/L51Theme;->dy:F
  .line 124
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$4;->this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;
    iput-boolean v8, v0, Lcom/techno/technoui/themes/lollipop/L51Theme;->down:Z
    goto :L1
  :L5
  .line 127
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$4;->this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;
    iget-boolean v2, v2, Lcom/techno/technoui/themes/lollipop/L51Theme;->down:Z
    if-eqz v2, :L1
    if-nez v1, :L1
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v1
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$4;->this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;
    iget v2, v2, Lcom/techno/technoui/themes/lollipop/L51Theme;->dy:F
    sub-float/2addr v1, v2
    int-to-float v0, v0
    cmpl-float v0, v1, v0
    if-lez v0, :L1
  .line 128
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$4;->this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;
    iget-object v0, v0, Lcom/techno/technoui/themes/lollipop/L51Theme;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v0, v10 }, Landroid/accessibilityservice/AccessibilityService;->performGlobalAction(I)Z
  .line 129
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$4;->this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;
    iput-boolean v9, v0, Lcom/techno/technoui/themes/lollipop/L51Theme;->down:Z
    goto :L1
  :L6
  .line 133
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$4;->this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;
    iget-boolean v1, v1, Lcom/techno/technoui/themes/lollipop/L51Theme;->down:Z
    if-eqz v1, :L7
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getRawX()F
    move-result v1
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$4;->this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;
    iget v3, v3, Lcom/techno/technoui/themes/lollipop/L51Theme;->dx:F
    sub-float/2addr v1, v3
    float-to-double v4, v1
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v1
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$4;->this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;
    iget v3, v3, Lcom/techno/technoui/themes/lollipop/L51Theme;->dy:F
    sub-float/2addr v1, v3
    float-to-double v6, v1
    invoke-static { v4, v5, v6, v7 }, Ljava/lang/Math;->hypot(DD)D
    move-result-wide v4
    mul-int/lit8 v0, v0, 2
    int-to-double v0, v0
    cmpg-double v0, v4, v0
    if-gtz v0, :L7
  .line 134
    if-nez v2, :L8
  .line 135
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$4;->this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;
    iget-object v0, v0, Lcom/techno/technoui/themes/lollipop/L51Theme;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v0, v10 }, Landroid/accessibilityservice/AccessibilityService;->performGlobalAction(I)Z
  :L7
  .line 142
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$4;->this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;
    iput-boolean v9, v0, Lcom/techno/technoui/themes/lollipop/L51Theme;->down:Z
    goto :L1
  :L8
  .line 136
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$4;->this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;
    iget-object v0, v0, Lcom/techno/technoui/themes/lollipop/L51Theme;->shade:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->isOpen()Z
    move-result v0
    if-eqz v0, :L9
  .line 137
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$4;->this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;
    iget-object v0, v0, Lcom/techno/technoui/themes/lollipop/L51Theme;->shade:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->collapse()V
    goto :L7
  :L9
  .line 139
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$4;->this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;
    iget-object v0, v0, Lcom/techno/technoui/themes/lollipop/L51Theme;->shade:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->expand()V
    goto :L7
  .line 120
  :L10
  .packed-switch 0
    :L4
    :L6
    :L5
  .end packed-switch
.end method
