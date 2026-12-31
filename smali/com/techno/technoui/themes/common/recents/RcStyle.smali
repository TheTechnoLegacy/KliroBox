.class public final Lcom/techno/technoui/themes/common/recents/RcStyle;
.super Ljava/lang/Object;
.source "RcStyle.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/common/recents/RcStyle$Stack51;,
    Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;,
    Lcom/techno/technoui/themes/common/recents/RcStyle$Panel;,
    Lcom/techno/technoui/themes/common/recents/RcStyle$XDraw;,
    Lcom/techno/technoui/themes/common/recents/RcStyle$Card;
  }
.end annotation

.field final static H:Landroid/os/Handler;

.field final static PEEK_MIN_SCALE:F = 0.8F

.field final static STACK_LOGBASE:F = 3000.0F

.field final static STACK_PRECISION:I = 250

.field final static STACK_XSCALE:F = 1.75F

.field final static closeRcv:Landroid/content/BroadcastReceiver;

.field static density:F

.field static dialog:Landroid/app/Dialog;

.field static gen:I

.field static px:[F

.field static rcvOn:Z

.field static root:Landroid/view/View;

.field static style:I

.field public static svc:Landroid/accessibilityservice/AccessibilityService;

.field static ui:Landroid/content/Context;

.field static xp:[F

.method static constructor <clinit>()V
  .registers 2
  .prologue
  .line 65
    new-instance v0, Landroid/os/Handler;
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v1
    invoke-direct { v0, v1 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    sput-object v0, Lcom/techno/technoui/themes/common/recents/RcStyle;->H:Landroid/os/Handler;
  .line 73
    const/high16 v0, 0x3f800000
    sput v0, Lcom/techno/technoui/themes/common/recents/RcStyle;->density:F
  .line 75
    new-instance v0, Lcom/techno/technoui/themes/common/recents/RcStyle$1;
    invoke-direct { v0 }, Lcom/techno/technoui/themes/common/recents/RcStyle$1;-><init>()V
    sput-object v0, Lcom/techno/technoui/themes/common/recents/RcStyle;->closeRcv:Landroid/content/BroadcastReceiver;
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .prologue
  .line 64
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static appInfo(Lcom/techno/technoui/themes/common/recents/RcItem;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 6
  :L0
  .prologue
  .line 361
    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.settings.APPLICATION_DETAILS_SETTINGS"
    const-string v2, "package"
    iget-object v3, p0, Lcom/techno/technoui/themes/common/recents/RcItem;->pkg:Ljava/lang/String;
    const/4 v4, 0
  .line 362
    invoke-static { v2, v3, v4 }, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v2
    invoke-direct { v0, v1, v2 }, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V
  .line 363
    const/high16 v1, 0x10000000
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
  .line 364
    const/4 v1, 1
    invoke-static { v1 }, Lcom/techno/technoui/themes/common/recents/RcStyle;->hide(Z)V
  .line 365
    sget-object v1, Lcom/techno/technoui/themes/common/recents/RcStyle;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v1, v0 }, Landroid/accessibilityservice/AccessibilityService;->startActivity(Landroid/content/Intent;)V
  :L1
  .line 369
    return-void
  :L2
  .line 366
    move-exception v0
    goto :L1
.end method

.method static art(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 4
  :L0
  .prologue
  .line 129
    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcStyle;->ui:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
  .line 130
    const-string v1, "drawable"
    sget-object v2, Lcom/techno/technoui/themes/common/recents/RcStyle;->ui:Landroid/content/Context;
    invoke-virtual { v2 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, p0, v1, v2 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
  :L1
    move-result-object v0
  :L2
  .line 132
    return-object v0
  :L3
  .line 131
    move-exception v0
  .line 132
    new-instance v0, Landroid/graphics/drawable/ColorDrawable;
    const/4 v1, 0
    invoke-direct { v0, v1 }, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V
    goto :L2
.end method

.method static dp(F)I
  .registers 2
  .prologue
  .line 124
    sget v0, Lcom/techno/technoui/themes/common/recents/RcStyle;->density:F
    mul-float/2addr v0, p0
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
    return v0
.end method

.method public static hide(Z)V
  .catch Ljava/lang/Throwable; { :L2 .. :L3 } :L7
  .registers 9
  .prologue
    const/4 v3, 0
  .line 214
    sget-object v2, Lcom/techno/technoui/themes/common/recents/RcStyle;->root:Landroid/view/View;
  .line 215
    if-nez v2, :L1
  :L0
  .line 250
    return-void
  :L1
  .line 218
    sput-object v3, Lcom/techno/technoui/themes/common/recents/RcStyle;->root:Landroid/view/View;
  .line 219
    sget v0, Lcom/techno/technoui/themes/common/recents/RcStyle;->gen:I
    add-int/lit8 v0, v0, 1
    sput v0, Lcom/techno/technoui/themes/common/recents/RcStyle;->gen:I
  .line 220
    sget-boolean v0, Lcom/techno/technoui/themes/common/recents/RcStyle;->rcvOn:Z
    if-eqz v0, :L3
  .line 221
    const/4 v0, 0
    sput-boolean v0, Lcom/techno/technoui/themes/common/recents/RcStyle;->rcvOn:Z
  :L2
  .line 223
    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcStyle;->svc:Landroid/accessibilityservice/AccessibilityService;
    sget-object v1, Lcom/techno/technoui/themes/common/recents/RcStyle;->closeRcv:Landroid/content/BroadcastReceiver;
    invoke-virtual { v0, v1 }, Landroid/accessibilityservice/AccessibilityService;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
  :L3
  .line 228
    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcStyle;->dialog:Landroid/app/Dialog;
  .line 229
    sput-object v3, Lcom/techno/technoui/themes/common/recents/RcStyle;->dialog:Landroid/app/Dialog;
  .line 230
    new-instance v3, Lcom/techno/technoui/themes/common/recents/RcStyle$3;
    invoke-direct { v3, v0 }, Lcom/techno/technoui/themes/common/recents/RcStyle$3;-><init>(Landroid/app/Dialog;)V
  .line 241
    if-eqz p0, :L4
  .line 242
    invoke-interface { v3 }, Ljava/lang/Runnable;->run()V
    goto :L0
  :L4
  .line 245
    new-instance v4, Landroid/view/animation/AlphaAnimation;
    const/high16 v0, 0x3f800000
    const/4 v1, 0
    invoke-direct { v4, v0, v1 }, Landroid/view/animation/AlphaAnimation;-><init>(FF)V
  .line 246
    new-instance v0, Landroid/view/animation/AccelerateInterpolator;
    invoke-direct { v0 }, Landroid/view/animation/AccelerateInterpolator;-><init>()V
    invoke-virtual { v4, v0 }, Landroid/view/animation/Animation;->setInterpolator(Landroid/view/animation/Interpolator;)V
  .line 247
    sget v0, Lcom/techno/technoui/themes/common/recents/RcStyle;->style:I
    const/16 v1, 51
    if-ne v0, v1, :L6
    const-wide/16 v0, 150
  :L5
    invoke-virtual { v4, v0, v1 }, Landroid/view/animation/Animation;->setDuration(J)V
  .line 248
    invoke-virtual { v2, v4 }, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V
  .line 249
    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcStyle;->H:Landroid/os/Handler;
    invoke-virtual { v4 }, Landroid/view/animation/Animation;->getDuration()J
    move-result-wide v4
    const-wide/16 v6, 20
    add-long/2addr v4, v6
    invoke-virtual { v0, v3, v4, v5 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    goto :L0
  :L6
  .line 247
    const-wide/16 v0, 200
    goto :L5
  :L7
  .line 224
    move-exception v0
    goto :L3
.end method

.method static initCurve()V
  .registers 14
  .prologue
  .line 699
    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcStyle;->xp:[F
    if-eqz v0, :L1
  :L0
  .line 747
    return-void
  :L1
  .line 702
    const/16 v0, 251
    new-array v3, v0, [F
  .line 703
    const/16 v0, 251
    new-array v4, v0, [F
  .line 704
    const/16 v0, 251
    new-array v5, v0, [F
  .line 705
    const v6, 998445679
  .line 706
    const/4 v1, 0
  .line 707
    const/4 v0, 0
  :L2
    const/16 v2, 250
    if-gt v0, v2, :L3
  .line 708
    invoke-static { v1 }, Lcom/techno/technoui/themes/common/recents/RcStyle;->logFunc(F)F
    move-result v2
    aput v2, v5, v0
  .line 709
    add-float/2addr v1, v6
  .line 707
    add-int/lit8 v0, v0, 1
    goto :L2
  :L3
  .line 711
    const/4 v1, 0
  .line 712
    const/16 v0, 251
    new-array v7, v0, [F
  .line 713
    const/4 v0, 0
    const/4 v2, 0
    aput v2, v7, v0
  .line 714
    const/4 v0, 1
    move v2, v1
  :L4
    const/16 v1, 250
    if-ge v0, v1, :L5
  .line 715
    aget v1, v5, v0
    add-int/lit8 v8, v0, -1
    aget v8, v5, v8
    sub-float/2addr v1, v8
    float-to-double v8, v1
    const-wide v10, 4611686018427387904L
    invoke-static { v8, v9, v10, v11 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v8
    float-to-double v10, v6
    const-wide v12, 4611686018427387904L
    invoke-static { v10, v11, v12, v13 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v10
    add-double/2addr v8, v10
    invoke-static { v8, v9 }, Ljava/lang/Math;->sqrt(D)D
    move-result-wide v8
    double-to-float v1, v8
    aput v1, v7, v0
  .line 716
    aget v1, v7, v0
    add-float/2addr v1, v2
  .line 714
    add-int/lit8 v0, v0, 1
    move v2, v1
    goto :L4
  :L5
  .line 718
    const/4 v1, 0
  .line 719
    const/4 v0, 0
    const/4 v5, 0
    aput v5, v4, v0
  .line 720
    const/16 v0, 250
    const/high16 v5, 0x3f800000
    aput v5, v4, v0
  .line 721
    const/4 v0, 1
  :L6
    const/16 v5, 250
    if-gt v0, v5, :L7
  .line 722
    aget v5, v7, v0
    div-float/2addr v5, v2
    invoke-static { v5 }, Ljava/lang/Math;->abs(F)F
    move-result v5
    add-float/2addr v1, v5
  .line 723
    aput v1, v4, v0
  .line 721
    add-int/lit8 v0, v0, 1
    goto :L6
  :L7
  .line 725
    const/4 v0, 0
  .line 726
    const/4 v2, 0
  .line 727
    const/4 v1, 0
    const/4 v5, 0
    aput v5, v3, v1
  .line 728
    const/16 v1, 250
    const/high16 v5, 0x3f800000
    aput v5, v3, v1
  .line 729
    const/4 v1, 0
  :L8
    const/16 v5, 250
    if-ge v1, v5, :L14
  :L9
  .line 730
    const/16 v5, 250
    if-ge v0, v5, :L10
  .line 731
    aget v5, v4, v0
    cmpl-float v5, v5, v2
    if-lez v5, :L12
  :L10
  .line 736
    if-nez v0, :L13
  .line 737
    const/4 v5, 0
    aput v5, v3, v1
  :L11
  .line 743
    add-float/2addr v2, v6
  .line 729
    add-int/lit8 v1, v1, 1
    goto :L8
  :L12
  .line 734
    add-int/lit8 v0, v0, 1
    goto :L9
  :L13
  .line 739
    add-int/lit8 v5, v0, -1
    aget v5, v4, v5
    sub-float v5, v2, v5
    aget v7, v4, v0
    add-int/lit8 v8, v0, -1
    aget v8, v4, v8
    sub-float/2addr v7, v8
    div-float/2addr v5, v7
  .line 740
    add-int/lit8 v7, v0, -1
    int-to-float v7, v7
    add-float/2addr v5, v7
    mul-float/2addr v5, v6
  .line 741
    aput v5, v3, v1
    goto :L11
  :L14
  .line 745
    sput-object v4, Lcom/techno/technoui/themes/common/recents/RcStyle;->px:[F
  .line 746
    sput-object v3, Lcom/techno/technoui/themes/common/recents/RcStyle;->xp:[F
    goto/16 :L0
.end method

.method public static isShowing()Z
  .registers 1
  .prologue
  .line 85
    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcStyle;->root:Landroid/view/View;
    if-eqz v0, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method static launch(Lcom/techno/technoui/themes/common/recents/RcItem;)V
  .registers 2
  .prologue
  .line 320
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcItem;->pkg:Ljava/lang/String;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/recents/RcStyle;->startApp(Ljava/lang/String;)V
  .line 321
    const/4 v0, 1
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/recents/RcStyle;->hide(Z)V
  .line 322
    return-void
.end method

.method static lightText(I)Z
  .registers 13
  .prologue
    const v11, 1095678034
    const v10, 1065814589
    const v9, 1029785518
    const v8, 1025565713
    const-wide v6, 4612586738352862003L
  .line 837
    invoke-static { p0 }, Landroid/graphics/Color;->red(I)I
    move-result v0
    int-to-float v0, v0
    const/high16 v1, 0x437f0000
    div-float/2addr v0, v1
    invoke-static { p0 }, Landroid/graphics/Color;->green(I)I
    move-result v1
    int-to-float v1, v1
    const/high16 v2, 0x437f0000
    div-float/2addr v1, v2
    invoke-static { p0 }, Landroid/graphics/Color;->blue(I)I
    move-result v2
    int-to-float v2, v2
    const/high16 v3, 0x437f0000
    div-float v3, v2, v3
  .line 838
    cmpg-float v2, v0, v8
    if-gtz v2, :L4
    div-float/2addr v0, v11
    move v2, v0
  :L0
  .line 839
    cmpg-float v0, v1, v8
    if-gtz v0, :L5
    div-float v0, v1, v11
    move v1, v0
  :L1
  .line 840
    cmpg-float v0, v3, v8
    if-gtz v0, :L6
    div-float v0, v3, v11
  :L2
  .line 841
    const v3, 1046066128
    mul-float/2addr v2, v3
    const v3, 1060575065
    mul-float/2addr v1, v3
    add-float/2addr v1, v2
    const v2, 1033100696
    mul-float/2addr v0, v2
    add-float/2addr v0, v1
  .line 842
    const v1, 1065772646
    const v2, 1028443341
    add-float/2addr v0, v2
    div-float v0, v1, v0
    const/high16 v1, 0x40400000
    cmpl-float v0, v0, v1
    if-ltz v0, :L7
    const/4 v0, 1
  :L3
    return v0
  :L4
  .line 838
    add-float/2addr v0, v9
    div-float/2addr v0, v10
    float-to-double v4, v0
    invoke-static { v4, v5, v6, v7 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v4
    double-to-float v0, v4
    move v2, v0
    goto :L0
  :L5
  .line 839
    add-float v0, v1, v9
    div-float/2addr v0, v10
    float-to-double v0, v0
    invoke-static { v0, v1, v6, v7 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v0
    double-to-float v0, v0
    move v1, v0
    goto :L1
  :L6
  .line 840
    add-float v0, v3, v9
    div-float/2addr v0, v10
    float-to-double v4, v0
    invoke-static { v4, v5, v6, v7 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v4
    double-to-float v0, v4
    goto :L2
  :L7
  .line 842
    const/4 v0, 0
    goto :L3
.end method

.method static loadThumbs(Ljava/util/List;ILcom/techno/technoui/themes/common/recents/RcStyle$Panel;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List",
      "<",
      "Lcom/techno/technoui/themes/common/recents/RcItem;",
      ">;I",
      "Lcom/techno/technoui/themes/common/recents/RcStyle$Panel;",
      ")V"
    }
  .end annotation
  .registers 5
  .prologue
  .line 260
    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcStyle;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/recents/Rc;->root(Landroid/content/Context;)Z
    move-result v0
    if-nez v0, :L1
  :L0
  .line 305
    return-void
  :L1
  .line 263
    new-instance v0, Ljava/lang/Thread;
    new-instance v1, Lcom/techno/technoui/themes/common/recents/RcStyle$4;
    invoke-direct { v1, p0, p1, p2 }, Lcom/techno/technoui/themes/common/recents/RcStyle$4;-><init>(Ljava/util/List;ILcom/techno/technoui/themes/common/recents/RcStyle$Panel;)V
    invoke-direct { v0, v1 }, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V
  .line 304
    invoke-virtual { v0 }, Ljava/lang/Thread;->start()V
    goto :L0
.end method

.method static logFunc(F)F
  .registers 7
  .prologue
  .line 754
    const/high16 v0, 0x3f800000
    const-wide v2, 4658815484840378368L
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/recents/RcStyle;->reverse(F)F
    move-result v1
    float-to-double v4, v1
    invoke-static { v2, v3, v4, v5 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v2
    double-to-float v1, v2
    const v2, 1161527296
    div-float/2addr v1, v2
    sub-float/2addr v0, v1
    return v0
.end method

.method static menu(Landroid/view/View;Lcom/techno/technoui/themes/common/recents/RcItem;Ljava/lang/Runnable;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L2 } :L4
  .registers 9
  :L0
  .prologue
  .line 373
    new-instance v1, Landroid/widget/PopupMenu;
    new-instance v2, Landroid/view/ContextThemeWrapper;
    sget-object v3, Lcom/techno/technoui/themes/common/recents/RcStyle;->svc:Landroid/accessibilityservice/AccessibilityService;
  .line 374
    sget v0, Lcom/techno/technoui/themes/common/recents/RcStyle;->style:I
    const/16 v4, 51
    if-ne v0, v4, :L3
    const v0, 16974372
  :L1
    invoke-direct { v2, v3, v0 }, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V
    invoke-direct { v1, v2, p0 }, Landroid/widget/PopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V
  .line 375
    invoke-virtual { v1 }, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;
    move-result-object v0
    const/4 v2, 0
    const/4 v3, 1
    const/4 v4, 0
    const-string v5, "Remove from list"
    invoke-interface { v0, v2, v3, v4, v5 }, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;
  .line 376
    invoke-virtual { v1 }, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;
    move-result-object v0
    const/4 v2, 0
    const/4 v3, 2
    const/4 v4, 1
    const-string v5, "App info"
    invoke-interface { v0, v2, v3, v4, v5 }, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;
  .line 377
    new-instance v0, Lcom/techno/technoui/themes/common/recents/RcStyle$6;
    invoke-direct { v0, p2, p1 }, Lcom/techno/technoui/themes/common/recents/RcStyle$6;-><init>(Ljava/lang/Runnable;Lcom/techno/technoui/themes/common/recents/RcItem;)V
    invoke-virtual { v1, v0 }, Landroid/widget/PopupMenu;->setOnMenuItemClickListener(Landroid/widget/PopupMenu$OnMenuItemClickListener;)V
  .line 388
    invoke-virtual { v1 }, Landroid/widget/PopupMenu;->show()V
  :L2
  .line 392
    return-void
  :L3
  .line 374
    const v0, 16974120
    goto :L1
  :L4
  .line 389
    move-exception v0
    goto :L2
.end method

.method public static perform(Landroid/accessibilityservice/AccessibilityService;I)Z
  .catch Ljava/lang/Throwable; { :L0 .. :L4 } :L5
  .registers 6
  .prologue
    const/4 v3, 3
    const/4 v0, 0
    const/4 v1, 1
  :L0
  .line 109
    invoke-static { }, Lcom/techno/technoui/themes/common/recents/RcStyle;->isShowing()Z
    move-result v2
    if-eqz v2, :L3
  .line 110
    const/4 v2, 0
    invoke-static { v2 }, Lcom/techno/technoui/themes/common/recents/RcStyle;->hide(Z)V
  .line 111
    if-eq p1, v3, :L1
    if-ne p1, v1, :L2
  :L1
    move v0, v1
  :L2
  .line 120
    return v0
  :L3
  .line 113
    if-ne p1, v3, :L2
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/recents/Rc;->enabled(Landroid/content/Context;)Z
    move-result v2
    if-eqz v2, :L2
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/recents/RcStyle;->styleOf(Landroid/content/Context;)I
    move-result v2
    if-eqz v2, :L2
  .line 114
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/recents/RcStyle;->show(Landroid/accessibilityservice/AccessibilityService;)V
  :L4
    move v0, v1
  .line 115
    goto :L2
  :L5
  .line 117
    move-exception v2
  .line 118
    invoke-static { v1 }, Lcom/techno/technoui/themes/common/recents/RcStyle;->hide(Z)V
    goto :L2
.end method

.method static primaryColor(Landroid/content/Context;Ljava/lang/String;)I
  .catch Ljava/lang/Throwable; { :L0 .. :L5 } :L6
  .registers 6
  .prologue
    const/4 v0, 0
  :L0
  .line 810
    invoke-virtual { p0 }, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v1
  .line 811
    invoke-virtual { v1, p1 }, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v2
  .line 812
    if-nez v2, :L4
    const/4 v1, 0
  :L1
  .line 813
    const/4 v2, 0
    invoke-virtual { p0, p1, v2 }, Landroid/content/Context;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;
    move-result-object v2
  .line 814
    invoke-virtual { v2 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/content/res/Resources;->newTheme()Landroid/content/res/Resources$Theme;
    move-result-object v2
  .line 816
    if-eqz v1, :L2
  .line 817
    iget-object v0, v1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;
    invoke-virtual { v0 }, Landroid/content/pm/ActivityInfo;->getThemeResource()I
    move-result v0
  .line 818
    if-nez v0, :L2
  .line 819
    iget-object v0, v1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;
    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;
    iget v0, v0, Landroid/content/pm/ApplicationInfo;->theme:I
  :L2
  .line 822
    if-eqz v0, :L7
  .line 823
    const/4 v1, 1
    invoke-virtual { v2, v0, v1 }, Landroid/content/res/Resources$Theme;->applyStyle(IZ)V
  .line 824
    new-instance v0, Landroid/util/TypedValue;
    invoke-direct { v0 }, Landroid/util/TypedValue;-><init>()V
  .line 825
    const v1, 16843827
    const/4 v3, 1
    invoke-virtual { v2, v1, v0, v3 }, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z
    move-result v1
    if-eqz v1, :L7
    iget v1, v0, Landroid/util/TypedValue;->type:I
    const/16 v2, 28
    if-lt v1, v2, :L7
    iget v1, v0, Landroid/util/TypedValue;->type:I
    const/16 v2, 31
    if-gt v1, v2, :L7
  .line 827
    const/high16 v1, 0xff000000
    iget v0, v0, Landroid/util/TypedValue;->data:I
    or-int/2addr v0, v1
  :L3
  .line 833
    return v0
  :L4
  .line 812
    const/4 v3, 0
    invoke-virtual { v1, v2, v3 }, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;
  :L5
    move-result-object v1
    goto :L1
  :L6
  .line 830
    move-exception v0
  :L7
  .line 833
    const v0, -1644826
    goto :L3
.end method

.method public static remove(Lcom/techno/technoui/themes/common/recents/RcItem;)V
  .catchall { :L0 .. :L1 } :L3
  .catch Ljava/lang/Throwable; { :L1 .. :L2 } :L6
  .catchall { :L4 .. :L5 } :L3
  .registers 5
  .prologue
  .line 325
    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcStyle;->svc:Landroid/accessibilityservice/AccessibilityService;
  .line 326
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/recents/Rc;->root(Landroid/content/Context;)Z
    move-result v1
  .line 327
    new-instance v2, Ljava/lang/Thread;
    new-instance v3, Lcom/techno/technoui/themes/common/recents/RcStyle$5;
    invoke-direct { v3, v1, p0, v0 }, Lcom/techno/technoui/themes/common/recents/RcStyle$5;-><init>(ZLcom/techno/technoui/themes/common/recents/RcItem;Landroid/accessibilityservice/AccessibilityService;)V
    invoke-direct { v2, v3 }, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V
  .line 346
    invoke-virtual { v2 }, Ljava/lang/Thread;->start()V
  .line 347
    sget-object v1, Lcom/techno/technoui/themes/common/recents/RcStore;->dismissed:Ljava/util/HashSet;
    monitor-enter v1
  :L0
  .line 348
    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcStore;->dismissed:Ljava/util/HashSet;
    iget-object v2, p0, Lcom/techno/technoui/themes/common/recents/RcItem;->pkg:Ljava/lang/String;
    invoke-virtual { v0, v2 }, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
  .line 349
    monitor-exit v1
  :L1
  .line 351
    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcStyle;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/recents/RcStore;->mru(Landroid/content/Context;)Ljava/util/List;
    move-result-object v0
  .line 352
    iget-object v1, p0, Lcom/techno/technoui/themes/common/recents/RcItem;->pkg:Ljava/lang/String;
    invoke-interface { v0, v1 }, Ljava/util/List;->remove(Ljava/lang/Object;)Z
  .line 353
    sget-object v1, Lcom/techno/technoui/themes/common/recents/RcStyle;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v1, v0 }, Lcom/techno/technoui/themes/common/recents/RcStore;->saveMru(Landroid/content/Context;Ljava/util/List;)V
  :L2
  .line 357
    return-void
  :L3
  .line 349
    move-exception v0
  :L4
    monitor-exit v1
  :L5
    throw v0
  :L6
  .line 354
    move-exception v0
    goto :L2
.end method

.method static reverse(F)F
  .registers 3
  .prologue
  .line 750
    neg-float v0, p0
    const/high16 v1, 0x3fe00000
    mul-float/2addr v0, v1
    const/high16 v1, 0x3f800000
    add-float/2addr v0, v1
    return v0
.end method

.method public static show(Landroid/accessibilityservice/AccessibilityService;)V
  .catch Ljava/lang/Throwable; { :L2 .. :L3 } :L11
  .catch Ljava/lang/Throwable; { :L5 .. :L6 } :L13
  .catch Ljava/lang/Throwable; { :L9 .. :L10 } :L16
  .registers 15
  .prologue
    const/16 v13, 768
    const/16 v12, 51
    const/4 v11, 2
    const/4 v2, 1
    const/4 v3, 0
  .line 138
    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcStyle;->root:Landroid/view/View;
    if-eqz v0, :L1
  :L0
  .line 211
    return-void
  :L1
  .line 141
    sput-object p0, Lcom/techno/technoui/themes/common/recents/RcStyle;->svc:Landroid/accessibilityservice/AccessibilityService;
  .line 142
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/recents/RcStyle;->styleOf(Landroid/content/Context;)I
    move-result v0
    sput v0, Lcom/techno/technoui/themes/common/recents/RcStyle;->style:I
  .line 143
    invoke-virtual { p0 }, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    sput v0, Lcom/techno/technoui/themes/common/recents/RcStyle;->density:F
  .line 144
    sget v0, Lcom/techno/technoui/themes/common/recents/RcStyle;->gen:I
    add-int/lit8 v0, v0, 1
    sput v0, Lcom/techno/technoui/themes/common/recents/RcStyle;->gen:I
  .line 145
    sget v4, Lcom/techno/technoui/themes/common/recents/RcStyle;->gen:I
  .line 146
    new-instance v5, Landroid/view/ContextThemeWrapper;
    const v0, 16974120
    invoke-direct { v5, p0, v0 }, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V
  .line 147
    sput-object p0, Lcom/techno/technoui/themes/common/recents/RcStyle;->ui:Landroid/content/Context;
  .line 148
    const-string v0, "window"
    invoke-virtual { p0, v0 }, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/WindowManager;
  .line 149
    new-instance v6, Landroid/util/DisplayMetrics;
    invoke-direct { v6 }, Landroid/util/DisplayMetrics;-><init>()V
  .line 150
    invoke-interface { v0 }, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;
    move-result-object v0
    invoke-virtual { v0, v6 }, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V
  :L2
  .line 153
    invoke-static { p0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->heightPx(Landroid/content/Context;)I
  :L3
    move-result v0
  :L4
  .line 157
    invoke-virtual { p0 }, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object v1
    iget v1, v1, Landroid/content/res/Configuration;->orientation:I
    if-eq v1, v11, :L12
    move v1, v2
  :L5
  .line 160
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->isNavBarEnabled(Landroid/content/Context;)Z
    move-result v7
    if-eqz v7, :L17
    if-eqz v1, :L17
  .line 161
    const/4 v1, 1
    invoke-static { p0, v1 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->navBarThicknessPx(Landroid/content/Context;Z)I
  :L6
    move-result v1
  :L7
  .line 166
    iget v7, v6, Landroid/util/DisplayMetrics;->widthPixels:I
  .line 167
    iget v6, v6, Landroid/util/DisplayMetrics;->heightPixels:I
    sub-int/2addr v6, v0
    sub-int/2addr v6, v1
  .line 169
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/recents/RcStore;->merged(Landroid/content/Context;)Ljava/util/List;
    move-result-object v8
  .line 171
    sget v1, Lcom/techno/technoui/themes/common/recents/RcStyle;->style:I
    if-ne v1, v12, :L14
  .line 172
    new-instance v1, Lcom/techno/technoui/themes/common/recents/RcStyle$Stack51;
    invoke-direct { v1, p0, v7, v6, v8 }, Lcom/techno/technoui/themes/common/recents/RcStyle$Stack51;-><init>(Landroid/content/Context;IILjava/util/List;)V
  :L8
  .line 178
    sput-object v1, Lcom/techno/technoui/themes/common/recents/RcStyle;->root:Landroid/view/View;
  .line 179
    new-instance v9, Lcom/techno/technoui/themes/common/recents/RcStyle$2;
    invoke-direct { v9, v5 }, Lcom/techno/technoui/themes/common/recents/RcStyle$2;-><init>(Landroid/content/Context;)V
  .line 185
    sput-object v9, Lcom/techno/technoui/themes/common/recents/RcStyle;->dialog:Landroid/app/Dialog;
  .line 186
    invoke-virtual { v9 }, Landroid/app/Dialog;->getWindow()Landroid/view/Window;
    move-result-object v5
  .line 187
    invoke-virtual { v5, v2 }, Landroid/view/Window;->requestFeature(I)Z
  .line 188
    new-instance v2, Landroid/graphics/drawable/ColorDrawable;
    invoke-direct { v2, v3 }, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V
    invoke-virtual { v5, v2 }, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 189
    const/16 v2, 2032
    invoke-virtual { v5, v2 }, Landroid/view/Window;->setType(I)V
  .line 190
    const/high16 v2, 0x20000
    const/high16 v10, 0x20000
    invoke-virtual { v5, v2, v10 }, Landroid/view/Window;->setFlags(II)V
  .line 191
    const-string v2, "Recents"
    invoke-virtual { v5, v2 }, Landroid/view/Window;->setTitle(Ljava/lang/CharSequence;)V
  .line 192
    invoke-virtual { v9, v1 }, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V
  .line 193
    invoke-virtual { v5 }, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;
    move-result-object v2
  .line 194
    iput v7, v2, Landroid/view/WindowManager$LayoutParams;->width:I
  .line 195
    iput v6, v2, Landroid/view/WindowManager$LayoutParams;->height:I
  .line 196
    iput v12, v2, Landroid/view/WindowManager$LayoutParams;->gravity:I
  .line 197
    iput v0, v2, Landroid/view/WindowManager$LayoutParams;->y:I
  .line 198
    invoke-virtual { v5, v2 }, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V
  .line 199
    invoke-virtual { v5, v3, v11 }, Landroid/view/Window;->setFlags(II)V
  .line 200
    invoke-virtual { v5, v13, v13 }, Landroid/view/Window;->setFlags(II)V
  .line 201
    invoke-virtual { v5, v3 }, Landroid/view/Window;->setWindowAnimations(I)V
  .line 202
    invoke-virtual { v9 }, Landroid/app/Dialog;->show()V
  :L9
  .line 204
    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcStyle;->closeRcv:Landroid/content/BroadcastReceiver;
    new-instance v2, Landroid/content/IntentFilter;
    const-string v5, "android.intent.action.CLOSE_SYSTEM_DIALOGS"
    invoke-direct { v2, v5 }, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0, v0, v2 }, Landroid/accessibilityservice/AccessibilityService;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
  .line 205
    const/4 v0, 1
    sput-boolean v0, Lcom/techno/technoui/themes/common/recents/RcStyle;->rcvOn:Z
  :L10
    move-object v0, v1
  .line 209
    check-cast v0, Lcom/techno/technoui/themes/common/recents/RcStyle$Panel;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/common/recents/RcStyle$Panel;->enter()V
  .line 210
    check-cast v1, Lcom/techno/technoui/themes/common/recents/RcStyle$Panel;
    invoke-static { v8, v4, v1 }, Lcom/techno/technoui/themes/common/recents/RcStyle;->loadThumbs(Ljava/util/List;ILcom/techno/technoui/themes/common/recents/RcStyle$Panel;)V
    goto/16 :L0
  :L11
  .line 154
    move-exception v0
  .line 155
    const/high16 v0, 0x41c00000
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/recents/RcStyle;->dp(F)I
    move-result v0
    goto/16 :L4
  :L12
    move v1, v3
  .line 157
    goto/16 :L5
  :L13
  .line 163
    move-exception v1
    move v1, v3
    goto/16 :L7
  :L14
  .line 173
    sget v1, Lcom/techno/technoui/themes/common/recents/RcStyle;->style:I
    const/16 v9, 44
    if-ne v1, v9, :L15
  .line 174
    new-instance v1, Lcom/techno/technoui/themes/keylimepie/recents/Recents44;
    invoke-direct { v1, p0, v8 }, Lcom/techno/technoui/themes/keylimepie/recents/Recents44;-><init>(Landroid/accessibilityservice/AccessibilityService;Ljava/util/List;)V
    goto :L8
  :L15
  .line 176
    new-instance v1, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;
    invoke-direct { v1, p0, v8 }, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;-><init>(Landroid/content/Context;Ljava/util/List;)V
    goto/16 :L8
  :L16
  .line 206
    move-exception v0
  .line 207
    sput-boolean v3, Lcom/techno/technoui/themes/common/recents/RcStyle;->rcvOn:Z
    goto :L10
  :L17
    move v1, v3
    goto/16 :L7
.end method

.method public static startApp(Ljava/lang/String;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 6
  :L0
  .prologue
  .line 309
    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcStyle;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v0 }, Landroid/accessibilityservice/AccessibilityService;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v0
    invoke-virtual { v0, p0 }, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v0
  .line 310
    if-eqz v0, :L1
  .line 311
    const/high16 v1, 0x10100000
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
  .line 312
    sget-object v1, Lcom/techno/technoui/themes/common/recents/RcStyle;->svc:Landroid/accessibilityservice/AccessibilityService;
    sget-object v2, Lcom/techno/technoui/themes/common/recents/RcStyle;->svc:Landroid/accessibilityservice/AccessibilityService;
    const/high16 v3, 0x10a0000
    const v4, 17432577
    invoke-static { v2, v3, v4 }, Landroid/app/ActivityOptions;->makeCustomAnimation(Landroid/content/Context;II)Landroid/app/ActivityOptions;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;
    move-result-object v2
    invoke-virtual { v1, v0, v2 }, Landroid/accessibilityservice/AccessibilityService;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V
  :L1
  .line 317
    return-void
  :L2
  .line 314
    move-exception v0
    goto :L1
.end method

.method static styleOf(Landroid/content/Context;)I
  .catch Ljava/lang/Throwable; { :L0 .. :L4 } :L5
  .registers 4
  :L0
  .prologue
  .line 90
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "theme"
    const-string v2, ""
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 91
    const-string v1, "android_40"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L2
  .line 92
    const/16 v0, 40
  :L1
  .line 103
    return v0
  :L2
  .line 94
    const-string v1, "android_44"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L3
  .line 95
    const/16 v0, 44
    goto :L1
  :L3
  .line 97
    const-string v1, "android_51"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
  :L4
    move-result v0
    if-eqz v0, :L6
  .line 98
    const/16 v0, 51
    goto :L1
  :L5
  .line 100
    move-exception v0
  :L6
  .line 103
    const/4 v0, 0
    goto :L1
.end method
