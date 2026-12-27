.class public Lcom/techno/technoui/themes/lollipop/panel/P51Shade$2;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelBar$Listener;
.source "P51Shade.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/panel/P51Shade;-><init>(Landroid/accessibilityservice/AccessibilityService;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;)V
  .registers 2
  .prologue
  .line 108
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public closed()V
  .registers 3
  .prologue
  .line 123
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->access$600(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBarView;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    invoke-static { v1 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->access$500(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;)Ljava/lang/Runnable;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBarView;->removeCallbacks(Ljava/lang/Runnable;)Z
  .line 124
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->access$600(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBarView;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    invoke-static { v1 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->access$500(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;)Ljava/lang/Runnable;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBarView;->post(Ljava/lang/Runnable;)Z
  .line 125
    return-void
.end method

.method public expansion(FZ)V
  .registers 14
  .prologue
    const/high16 v10, 0x3f800000
    const-wide v8, 4607182418800017408L
  .line 112
    sub-float v0, v10, p1
    float-to-double v0, v0
    const-wide v2, 4611686018427387904L
    invoke-static { v0, v1, v2, v3 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v0
  .line 113
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    invoke-static { v2 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->access$300(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;)Landroid/view/View;
    move-result-object v2
    const v3, 1058977874
    const-wide v4, 4602678819172646912L
    const-wide v6, 4614256650843324416L
    mul-double/2addr v0, v6
    invoke-static { v0, v1 }, Ljava/lang/Math;->cos(D)D
    move-result-wide v0
    sub-double v0, v8, v0
    mul-double/2addr v0, v4
    sub-double v0, v8, v0
    double-to-float v0, v0
    mul-float/2addr v0, v3
    invoke-virtual { v2, v0 }, Landroid/view/View;->setAlpha(F)V
  .line 114
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    cmpl-float v0, p1, v10
    if-ltz v0, :L2
    const/4 v0, 1
  :L0
    invoke-static { v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->access$402(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;Z)Z
  .line 115
    if-nez p2, :L1
  .line 116
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->access$600(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBarView;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    invoke-static { v1 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->access$500(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;)Ljava/lang/Runnable;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBarView;->removeCallbacks(Ljava/lang/Runnable;)Z
  .line 117
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->access$600(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBarView;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    invoke-static { v1 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->access$500(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;)Ljava/lang/Runnable;
    move-result-object v1
    const-wide/16 v2, 100
    invoke-virtual { v0, v1, v2, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBarView;->postDelayed(Ljava/lang/Runnable;J)Z
  :L1
  .line 119
    return-void
  :L2
  .line 114
    const/4 v0, 0
    goto :L0
.end method
