.class final Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;
.super Ljava/lang/Object;
.source "StatusBarIcon.java"

.field final image:Landroid/widget/ImageView;

.field number:I

.field private final numberView:Landroid/widget/TextView;

.field private resId:I

.field final view:Landroid/view/View;

.method constructor <init>(Landroid/content/Context;I)V
  .registers 10
  .prologue
    const/4 v6, -2
    const/4 v4, -1
  .line 22
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 23
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
  .line 24
    new-instance v1, Landroid/widget/FrameLayout;
    invoke-direct { v1, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 25
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v2, p2, p2 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v2 }, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 26
    new-instance v2, Landroid/widget/ImageView;
    invoke-direct { v2, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v2, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->image:Landroid/widget/ImageView;
  .line 27
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->image:Landroid/widget/ImageView;
    sget-object v3, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v2, v3 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 28
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->image:Landroid/widget/ImageView;
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v3, v4, v4 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v2, v3 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 29
    new-instance v2, Landroid/widget/TextView;
    invoke-direct { v2, p1 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    iput-object v2, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->numberView:Landroid/widget/TextView;
  .line 30
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->numberView:Landroid/widget/TextView;
    const/high16 v3, 0x41200000
    invoke-virtual { v2, v3 }, Landroid/widget/TextView;->setTextSize(F)V
  .line 31
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->numberView:Landroid/widget/TextView;
    invoke-virtual { v2, v4 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 32
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->numberView:Landroid/widget/TextView;
    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;
    invoke-virtual { v2, v3 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
  .line 33
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->numberView:Landroid/widget/TextView;
    const/16 v3, 17
    invoke-virtual { v2, v3 }, Landroid/widget/TextView;->setGravity(I)V
  .line 34
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    const-string v3, "sb_ic_notification_overlay"
    const-string v4, "drawable"
  .line 35
    invoke-virtual { p1 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v5
  .line 34
    invoke-virtual { v2, v3, v4, v5 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
  .line 36
    iget-object v3, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->numberView:Landroid/widget/TextView;
    invoke-virtual { v3, v2 }, Landroid/widget/TextView;->setBackgroundResource(I)V
  .line 37
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;
    const/16 v3, 85
    invoke-direct { v2, v6, v6, v3 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
  .line 38
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v3
    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I
  .line 39
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
    iput v0, v2, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I
  .line 40
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->numberView:Landroid/widget/TextView;
    invoke-virtual { v1, v0, v2 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 41
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->numberView:Landroid/widget/TextView;
    const/16 v2, 8
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 42
    invoke-virtual { v1, p0 }, Landroid/widget/FrameLayout;->setTag(Ljava/lang/Object;)V
  .line 43
    iput-object v1, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->view:Landroid/view/View;
  .line 44
    return-void
.end method

.method setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .registers 3
  .prologue
  .line 47
    const/4 v0, 0
    iput v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->resId:I
  .line 48
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->image:Landroid/widget/ImageView;
    invoke-virtual { v0, p1 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 49
    return-void
.end method

.method setImageResource(I)Z
  .registers 3
  .prologue
  .line 53
    iget v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->resId:I
    if-ne p1, v0, :L1
  .line 54
    const/4 v0, 0
  :L0
  .line 58
    return v0
  :L1
  .line 56
    iput p1, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->resId:I
  .line 57
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->image:Landroid/widget/ImageView;
    invoke-virtual { v0, p1 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 58
    const/4 v0, 1
    goto :L0
.end method

.method update(I)V
  .registers 4
  .prologue
  .line 62
    iput p1, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->number:I
  .line 63
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->numberView:Landroid/widget/TextView;
    if-lez p1, :L2
    invoke-static { p1 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v0
  :L0
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 64
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->numberView:Landroid/widget/TextView;
    if-lez p1, :L3
    const/4 v0, 0
  :L1
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 65
    return-void
  :L2
  .line 63
    const-string v0, ""
    goto :L0
  :L3
  .line 64
    const/16 v0, 8
    goto :L1
.end method
