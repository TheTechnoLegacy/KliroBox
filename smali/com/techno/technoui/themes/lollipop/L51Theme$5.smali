.class public Lcom/techno/technoui/themes/lollipop/L51Theme$5;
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
  .line 128
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$5;->this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
  .catch Ljava/lang/Throwable; { :L1 .. :L2 } :L3
  .registers 14
  .prologue
    const/4 v10, 4
    const/4 v9, 0
    const/4 v8, 1
  .line 131
    invoke-virtual { p1 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I
    move-result v0
  .line 132
    invoke-static { }, Lcom/techno/technoui/themes/common/notification/TapOpen;->tapMode()Z
    move-result v1
  .line 133
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$5;->this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/L51Theme;->useOwnShade()Z
    move-result v2
  .line 134
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$5;->this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;
    iget-object v3, v3, Lcom/techno/technoui/themes/lollipop/L51Theme;->heads:Lcom/techno/technoui/themes/lollipop/L51Heads;
    if-eqz v3, :L0
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v3
    if-nez v3, :L0
  .line 135
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$5;->this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;
    iget-object v3, v3, Lcom/techno/technoui/themes/lollipop/L51Theme;->heads:Lcom/techno/technoui/themes/lollipop/L51Heads;
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/lollipop/L51Heads;->close()V
  :L0
  .line 137
    if-eqz v2, :L4
    if-nez v1, :L4
  :L1
  .line 139
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$5;->this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;
    iget-object v0, v0, Lcom/techno/technoui/themes/lollipop/L51Theme;->shade:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    invoke-virtual { v0, p2 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->onStatusBarTouch(Landroid/view/MotionEvent;)V
  :L2
  .line 171
    return v8
  :L3
  .line 140
    move-exception v0
  .line 141
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$5;->this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;
    const-string v2, "touch"
    invoke-virtual { v1, v2, v0 }, Lcom/techno/technoui/themes/lollipop/L51Theme;->report(Ljava/lang/String;Ljava/lang/Throwable;)V
    goto :L2
  :L4
  .line 145
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v3
    packed-switch v3, :L11
  .line 170
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$5;->this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;
    iput-boolean v9, v0, Lcom/techno/technoui/themes/lollipop/L51Theme;->down:Z
    goto :L2
  :L5
  .line 147
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$5;->this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getRawX()F
    move-result v1
    iput v1, v0, Lcom/techno/technoui/themes/lollipop/L51Theme;->dx:F
  .line 148
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$5;->this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v1
    iput v1, v0, Lcom/techno/technoui/themes/lollipop/L51Theme;->dy:F
  .line 149
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$5;->this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;
    iput-boolean v8, v0, Lcom/techno/technoui/themes/lollipop/L51Theme;->down:Z
    goto :L2
  :L6
  .line 152
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$5;->this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;
    iget-boolean v2, v2, Lcom/techno/technoui/themes/lollipop/L51Theme;->down:Z
    if-eqz v2, :L2
    if-nez v1, :L2
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v1
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$5;->this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;
    iget v2, v2, Lcom/techno/technoui/themes/lollipop/L51Theme;->dy:F
    sub-float/2addr v1, v2
    int-to-float v0, v0
    cmpl-float v0, v1, v0
    if-lez v0, :L2
  .line 153
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$5;->this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;
    iget-object v0, v0, Lcom/techno/technoui/themes/lollipop/L51Theme;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v0, v10 }, Landroid/accessibilityservice/AccessibilityService;->performGlobalAction(I)Z
  .line 154
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$5;->this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;
    iput-boolean v9, v0, Lcom/techno/technoui/themes/lollipop/L51Theme;->down:Z
    goto :L2
  :L7
  .line 158
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$5;->this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;
    iget-boolean v1, v1, Lcom/techno/technoui/themes/lollipop/L51Theme;->down:Z
    if-eqz v1, :L8
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getRawX()F
    move-result v1
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$5;->this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;
    iget v3, v3, Lcom/techno/technoui/themes/lollipop/L51Theme;->dx:F
    sub-float/2addr v1, v3
    float-to-double v4, v1
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v1
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$5;->this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;
    iget v3, v3, Lcom/techno/technoui/themes/lollipop/L51Theme;->dy:F
    sub-float/2addr v1, v3
    float-to-double v6, v1
    invoke-static { v4, v5, v6, v7 }, Ljava/lang/Math;->hypot(DD)D
    move-result-wide v4
    mul-int/lit8 v0, v0, 2
    int-to-double v0, v0
    cmpg-double v0, v4, v0
    if-gtz v0, :L8
  .line 159
    if-nez v2, :L9
  .line 160
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$5;->this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;
    iget-object v0, v0, Lcom/techno/technoui/themes/lollipop/L51Theme;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v0, v10 }, Landroid/accessibilityservice/AccessibilityService;->performGlobalAction(I)Z
  :L8
  .line 167
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$5;->this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;
    iput-boolean v9, v0, Lcom/techno/technoui/themes/lollipop/L51Theme;->down:Z
    goto :L2
  :L9
  .line 161
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$5;->this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;
    iget-object v0, v0, Lcom/techno/technoui/themes/lollipop/L51Theme;->shade:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->isOpen()Z
    move-result v0
    if-eqz v0, :L10
  .line 162
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$5;->this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;
    iget-object v0, v0, Lcom/techno/technoui/themes/lollipop/L51Theme;->shade:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->collapse()V
    goto :L8
  :L10
  .line 164
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$5;->this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;
    iget-object v0, v0, Lcom/techno/technoui/themes/lollipop/L51Theme;->shade:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->expand()V
    goto :L8
  .line 145
  :L11
  .packed-switch 0
    :L5
    :L7
    :L6
  .end packed-switch
.end method
