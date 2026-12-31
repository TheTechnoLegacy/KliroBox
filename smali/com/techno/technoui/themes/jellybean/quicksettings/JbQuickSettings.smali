.class public Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;
.super Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;


# instance fields
.field private autoTv:Landroid/widget/TextView;

.field private brightBar:Landroid/widget/LinearLayout;

.field private final closer:Ljava/lang/Runnable;

.field private final density:F

.field private dis:Ljava/lang/Runnable;

.field private dlg:Landroid/widget/FrameLayout;

.field private dlgIcon:Landroid/widget/ImageView;

.field private final h:Landroid/os/Handler;

.field private final imgs:[Landroid/widget/ImageView;

.field private ov:Landroid/widget/ImageView;

.field private qsw:Ljava/lang/Object;

.field private seek:Landroid/widget/SeekBar;

.field private final svc:Landroid/accessibilityservice/AccessibilityService;

.field private final txts:[Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/accessibilityservice/AccessibilityService;Ljava/lang/Runnable;)V
    .locals 9

    invoke-direct {p0, p1}, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->svc:Landroid/accessibilityservice/AccessibilityService;

    iput-object p2, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->closer:Ljava/lang/Runnable;

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->h:Landroid/os/Handler;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    iput v0, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->density:F

    const/16 v0, 0x1a

    new-array v1, v0, [Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->imgs:[Landroid/widget/ImageView;

    new-array v1, v0, [Landroid/widget/TextView;

    iput-object v1, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->txts:[Landroid/widget/TextView;

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Landroid/view/View;->setOverScrollMode(I)V

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/view/View;->setPadding(IIII)V

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->buildBright()Landroid/widget/LinearLayout;

    move-result-object v2

    iput-object v2, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->brightBar:Landroid/widget/LinearLayout;

    const/4 v3, -0x1

    const/4 v4, -0x2

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->addRows(Landroid/widget/LinearLayout;)V

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/high16 v2, -0x40000000    # -2.0f

    invoke-direct {p0, v2}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->d(F)I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v2, v2, v3}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->refresh()V

    new-instance v0, Lcom/techno/technoui/themes/common/quicksettings/QsWatch;

    invoke-direct {v0, p0}, Lcom/techno/technoui/themes/common/quicksettings/QsWatch;-><init>(Landroid/view/View;)V

    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->qsw:Ljava/lang/Object;

    invoke-static {p0}, Lcom/techno/technoui/settings/customfont/Fonts;->apply(Landroid/view/View;)V

    return-void
.end method

.method private addFill(Landroid/widget/LinearLayout;)V
    .locals 5

    new-instance v0, Landroid/view/View;

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->svc:Landroid/accessibilityservice/AccessibilityService;

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v2, v1, v1, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v3, 0x40000000    # 2.0f

    invoke-direct {p0, v3}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->d(F)I

    move-result v3

    invoke-virtual {v2, v3, v3, v3, v3}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    invoke-virtual {p1, v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private addRow(Landroid/widget/LinearLayout;I)V
    .locals 5

    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->svc:Landroid/accessibilityservice/AccessibilityService;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->orientation:I

    const/4 v2, 0x2

    if-eq v1, v2, :cond_2

    if-nez p2, :cond_0

    const/16 v3, 0x0

    invoke-direct {p0, v0, v3}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->addTile(Landroid/widget/LinearLayout;I)V

    const/16 v3, 0x1

    invoke-direct {p0, v0, v3}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->addTile(Landroid/widget/LinearLayout;I)V

    const/16 v3, 0x2

    invoke-direct {p0, v0, v3}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->addTile(Landroid/widget/LinearLayout;I)V

    goto :goto_0

    :cond_0
    const/4 v2, 0x3

    if-ne p2, v2, :cond_1

    const/16 v3, 0x3

    invoke-direct {p0, v0, v3}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->addTile(Landroid/widget/LinearLayout;I)V

    const/16 v3, 0x4

    invoke-direct {p0, v0, v3}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->addTile(Landroid/widget/LinearLayout;I)V

    const/16 v3, 0x6

    invoke-direct {p0, v0, v3}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->addTile(Landroid/widget/LinearLayout;I)V

    goto :goto_0

    :cond_1
    const/16 v3, 0x7

    invoke-direct {p0, v0, v3}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->addTile(Landroid/widget/LinearLayout;I)V

    const/16 v3, 0x8

    invoke-direct {p0, v0, v3}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->addTile(Landroid/widget/LinearLayout;I)V

    const/16 v3, 0x9

    invoke-direct {p0, v0, v3}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->addTile(Landroid/widget/LinearLayout;I)V

    goto :goto_0

    :cond_2
    if-nez p2, :cond_3

    const/16 v3, 0x0

    invoke-direct {p0, v0, v3}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->addTile(Landroid/widget/LinearLayout;I)V

    const/16 v3, 0x1

    invoke-direct {p0, v0, v3}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->addTile(Landroid/widget/LinearLayout;I)V

    const/16 v3, 0x2

    invoke-direct {p0, v0, v3}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->addTile(Landroid/widget/LinearLayout;I)V

    goto :goto_0

    :cond_3
    const/4 v2, 0x3

    if-ne p2, v2, :cond_4

    const/16 v3, 0x3

    invoke-direct {p0, v0, v3}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->addTile(Landroid/widget/LinearLayout;I)V

    const/16 v3, 0x4

    invoke-direct {p0, v0, v3}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->addTile(Landroid/widget/LinearLayout;I)V

    const/16 v3, 0x6

    invoke-direct {p0, v0, v3}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->addTile(Landroid/widget/LinearLayout;I)V

    const/16 v3, 0x7

    invoke-direct {p0, v0, v3}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->addTile(Landroid/widget/LinearLayout;I)V

    const/16 v3, 0x8

    invoke-direct {p0, v0, v3}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->addTile(Landroid/widget/LinearLayout;I)V

    const/16 v3, 0x9

    invoke-direct {p0, v0, v3}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->addTile(Landroid/widget/LinearLayout;I)V

    goto :goto_0

    :cond_4
    return-void

    :goto_0
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private addRows(Landroid/widget/LinearLayout;)V
    .locals 10

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->svc:Landroid/accessibilityservice/AccessibilityService;

    invoke-static {v0}, Lcom/techno/technoui/themes/common/quicksettings/QsCfg;->ids(Landroid/content/Context;)[I

    move-result-object v1

    invoke-static {v0}, Lcom/techno/technoui/themes/common/quicksettings/QsCfg;->perRow(Landroid/content/Context;)I

    move-result v2

    array-length v3, v1

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_2

    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v6, 0x0

    :goto_1
    if-ge v6, v2, :cond_1

    add-int v7, v4, v6

    if-ge v7, v3, :cond_0

    aget v7, v1, v7

    invoke-direct {p0, v5, v7}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->addTile(Landroid/widget/LinearLayout;I)V

    goto :goto_2

    :cond_0
    invoke-direct {p0, v5}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->addFill(Landroid/widget/LinearLayout;)V

    :goto_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_1
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x1

    const/4 v9, -0x2

    invoke-direct {v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v5, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/2addr v4, v2

    goto :goto_0

    :cond_2
    return-void
.end method

.method private addTile(Landroid/widget/LinearLayout;I)V
    .locals 6

    invoke-direct {p0, p2}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->label(I)Ljava/lang/String;

    move-result-object v5

    if-nez p2, :cond_0

    invoke-direct {p0, v5}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->mkUser(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-direct {p0, p2, v5}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->mkBasic(ILjava/lang/String;)Landroid/view/View;

    move-result-object v0

    :goto_0
    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->bg()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v1, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings$Click;

    invoke-direct {v1, p0, p2}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings$Click;-><init>(Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v1, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings$Long;

    invoke-direct {v1, p0, p2}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings$Long;-><init>(Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    const/high16 v1, 0x42dc0000    # 110.0f

    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->svc:Landroid/accessibilityservice/AccessibilityService;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    iget v2, v2, Landroid/content/res/Configuration;->orientation:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_1

    const/high16 v1, 0x42c80000    # 100.0f

    :cond_1
    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->svc:Landroid/accessibilityservice/AccessibilityService;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    iget v2, v2, Landroid/content/res/Configuration;->smallestScreenWidthDp:I

    const/16 v3, 0x17c

    if-lt v2, v3, :cond_2

    const/high16 v1, 0x42f80000    # 124.0f

    :cond_2
    invoke-direct {p0, v1}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->d(F)I

    move-result v1

    const/4 v2, 0x0

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v3, v2, v1, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v4, 0x40000000    # 2.0f

    invoke-direct {p0, v4}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->d(F)I

    move-result v4

    invoke-virtual {v3, v4, v4, v4, v4}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    invoke-virtual {p1, v0, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private applyAuto(Z)V
    .locals 5

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->svc:Landroid/accessibilityservice/AccessibilityService;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    if-eqz p1, :cond_0

    const v1, 0x7f02038f

    const v2, 0x7f020392

    const v3, 0x7f020389

    goto :goto_0

    :cond_0
    const v1, 0x7f020390

    const v2, 0x7f020391

    const v3, 0x7f02038b

    :goto_0
    iget-object v4, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->seek:Landroid/widget/SeekBar;

    if-eqz v4, :cond_1

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v4, v1}, Landroid/widget/SeekBar;->setThumb(Landroid/graphics/drawable/Drawable;)V

    const/4 v1, 0x0

    invoke-virtual {v4, v1}, Landroid/widget/SeekBar;->setSplitTrack(Z)V

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v4, v1}, Landroid/widget/ProgressBar;->setProgressDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_1
    iget-object v4, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->autoTv:Landroid/widget/TextView;

    if-eqz v4, :cond_2

    invoke-virtual {v4, v3}, Landroid/view/View;->setBackgroundResource(I)V

    :cond_2
    iget-object v4, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->dlgIcon:Landroid/widget/ImageView;

    if-eqz v4, :cond_4

    const v3, 0x7f0200f3

    if-eqz p1, :cond_3

    const v3, 0x7f0200f4

    :cond_3
    invoke-virtual {v4, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_4
    return-void
.end method

.method private bg()Landroid/graphics/drawable/Drawable;
    .locals 4

    new-instance v0, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    const/4 v1, 0x1

    new-array v1, v1, [I

    const/4 v2, 0x0

    const v3, 0x10100a7

    aput v3, v1, v2

    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    const v3, -0xdededf

    invoke-direct {v2, v3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    const v3, -0xe9e9ea

    invoke-direct {v2, v3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    const/4 v1, 0x0

    new-array v1, v1, [I

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method private buildBright()Landroid/widget/LinearLayout;
    .locals 8

    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->svc:Landroid/accessibilityservice/AccessibilityService;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->dlgIcon:Landroid/widget/ImageView;

    const v3, 0x7f0200f3

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    const/high16 v3, 0x41200000    # 10.0f

    invoke-direct {p0, v3}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->d(F)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v4, v3, v4}, Landroid/view/View;->setPadding(IIII)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v5, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v6, 0x10

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    invoke-virtual {v0, v2, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/high16 v3, 0x42200000    # 40.0f

    invoke-direct {p0, v3}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->d(F)I

    move-result v3

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v5, v6, v3, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v3, 0x40000000    # 2.0f

    invoke-direct {p0, v3}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->d(F)I

    move-result v3

    invoke-virtual {v5, v4, v4, v3, v4}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    const/16 v3, 0x10

    iput v3, v5, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    invoke-virtual {v0, v2, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->autoTv:Landroid/widget/TextView;

    const-string v5, "AUTO"

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v5, 0x41400000    # 12.0f

    const/4 v6, 0x1

    invoke-virtual {v3, v6, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    const v5, -0x99999a

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v5, 0x11

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setGravity(I)V

    const v5, 0x7f02038b

    invoke-virtual {v3, v5}, Landroid/view/View;->setBackgroundResource(I)V

    const/high16 v5, 0x41d00000    # 26.0f

    invoke-direct {p0, v5}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->d(F)I

    move-result v5

    invoke-virtual {v3, v4, v5, v4, v4}, Landroid/view/View;->setPadding(IIII)V

    new-instance v5, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings$Click;

    const/16 v6, 0x64

    invoke-direct {v5, p0, v6}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings$Click;-><init>(Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;I)V

    invoke-virtual {v3, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/high16 v5, 0x42400000    # 48.0f

    invoke-direct {p0, v5}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->d(F)I

    move-result v5

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v7, -0x1

    invoke-direct {v6, v5, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/4 v7, 0x3

    iput v7, v6, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    invoke-virtual {v2, v3, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/SeekBar;

    invoke-direct {v3, v1}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    const/16 v6, 0xf5

    invoke-virtual {v3, v6}, Landroid/widget/ProgressBar;->setMax(I)V

    iput-object v3, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->seek:Landroid/widget/SeekBar;

    new-instance v6, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings$Seek;

    invoke-direct {v6, p0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings$Seek;-><init>(Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;)V

    invoke-virtual {v3, v6}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    const/high16 v6, 0x41a00000    # 20.0f

    invoke-direct {p0, v6}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->d(F)I

    move-result v6

    invoke-virtual {v3, v6, v4, v6, v4}, Landroid/view/View;->setPadding(IIII)V

    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v6, -0x1

    const/4 v4, -0x2

    invoke-direct {v7, v6, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v4, 0x10

    iput v4, v7, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    const/4 v4, 0x0

    invoke-virtual {v7, v5, v4, v4, v4}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    invoke-virtual {v2, v3, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v4, 0x0

    invoke-direct {p0, v4}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->applyAuto(Z)V

    return-object v0
.end method

.method private canWrite()Z
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->svc:Landroid/accessibilityservice/AccessibilityService;

    invoke-static {v0}, Landroid/provider/Settings$System;->canWrite(Landroid/content/Context;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    const/4 v0, 0x0

    return v0
.end method

.method private cr()Landroid/content/ContentResolver;
    .locals 1

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->svc:Landroid/accessibilityservice/AccessibilityService;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    return-object v0
.end method

.method private d(F)I
    .locals 1

    iget v0, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->density:F

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method private dismissBright()V
    .locals 3

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->dlg:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->dlg:Landroid/widget/FrameLayout;

    :try_start_0
    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->svc:Landroid/accessibilityservice/AccessibilityService;

    const-string v2, "window"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/WindowManager;

    invoke-interface {v1, v0}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method private fire(Landroid/content/Intent;)V
    .locals 2

    const/high16 v0, 0x10000000

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    :try_start_0
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->svc:Landroid/accessibilityservice/AccessibilityService;

    invoke-virtual {v0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->closer:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method private flip(Ljava/lang/String;)V
    .locals 5

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->canWrite()Z

    move-result v0

    if-eqz v0, :cond_0

    :try_start_0
    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->cr()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-static {v0, p1, v1}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->postRefresh()V

    return-void

    :catch_0
    move-exception v0

    :cond_0
    const/4 v1, 0x0

    :try_start_1
    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->cr()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v2, 0x0

    invoke-static {v0, p1, v2}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    move-exception v0

    :goto_0
    xor-int/lit8 v1, v1, 0x1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "settings put system "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->svc:Landroid/accessibilityservice/AccessibilityService;

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->perm()Landroid/content/Intent;

    move-result-object v2

    iget-object v3, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->closer:Ljava/lang/Runnable;

    invoke-static {v1, v0, v2, v3}, Lcom/techno/technoui/themes/common/quicksettings/QsRoot;->act(Landroid/content/Context;Ljava/lang/String;Landroid/content/Intent;Ljava/lang/Runnable;)V

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->postRefresh()V

    return-void
.end method

.method private label(I)Ljava/lang/String;
    .locals 1

    const/16 v0, 0xb

    if-lt p1, v0, :cond_0

    invoke-static {p1}, Lcom/techno/technoui/themes/common/quicksettings/QsExtra;->label(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const/16 v0, 0xa

    if-ne p1, v0, :cond_1

    const-string v0, "Location"

    return-object v0

    :cond_1
    packed-switch p1, :pswitch_data_0

    const-string v0, ""

    return-object v0

    :pswitch_0
    const-string v0, "Me"

    return-object v0

    :pswitch_1
    const-string v0, "Brightness"

    return-object v0

    :pswitch_2
    const-string v0, "Settings"

    return-object v0

    :pswitch_3
    const-string v0, "Wi-Fi"

    return-object v0

    :pswitch_4
    const-string v0, "Mobile"

    return-object v0

    :pswitch_5
    const-string v0, "Auto Rotate"

    return-object v0

    :pswitch_6
    const-string v0, "Battery"

    return-object v0

    :pswitch_7
    const-string v0, "Airplane mode"

    return-object v0

    :pswitch_8
    const-string v0, "Bluetooth"

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
        :pswitch_6
        :pswitch_7
        :pswitch_8
    .end packed-switch
.end method

.method private launch(Ljava/lang/String;)V
    .locals 1

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->fire(Landroid/content/Intent;)V

    return-void
.end method

.method private mkBasic(ILjava/lang/String;)Landroid/view/View;
    .locals 8

    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->svc:Landroid/accessibilityservice/AccessibilityService;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    sget-object v3, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    iget-object v3, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->imgs:[Landroid/widget/ImageView;

    aput-object v2, v3, p1

    const/high16 v3, 0x42000000    # 32.0f

    invoke-direct {p0, v3}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->d(F)I

    move-result v3

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v5, 0x31

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    const/high16 v5, 0x41d80000    # 27.0f

    invoke-direct {p0, v5}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->d(F)I

    move-result v5

    iput v5, v4, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    const/high16 v5, 0x41880000    # 17.0f

    invoke-direct {p0, v5}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->d(F)I

    move-result v5

    iput v5, v4, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    const/4 v6, 0x4

    if-ne p1, v6, :cond_0

    new-instance v6, Landroid/widget/FrameLayout;

    invoke-direct {v6, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v7, -0x2

    invoke-direct {v5, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v7, 0x11

    iput v7, v5, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    invoke-virtual {v6, v2, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->ov:Landroid/widget/ImageView;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v7, -0x2

    invoke-direct {v5, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v7, 0x11

    iput v7, v5, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    invoke-virtual {v6, v2, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v0, v6, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    :cond_0
    invoke-virtual {v0, v2, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :goto_0
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object v3, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->txts:[Landroid/widget/TextView;

    aput-object v2, v3, p1

    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setAllCaps(Z)V

    const/high16 v3, 0x41400000    # 12.0f

    const/4 v4, 0x1

    invoke-virtual {v2, v4, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    const v3, -0x333334

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v3, 0x31

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x11

    if-lt v3, v4, :ctr1

    const/4 v3, 0x4

    invoke-virtual {v2, v3}, Landroid/view/View;->setTextAlignment(I)V

    :ctr1
    const/high16 v3, 0x40c00000    # 6.0f

    invoke-direct {p0, v3}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->d(F)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4, v3, v4}, Landroid/view/View;->setPadding(IIII)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {v0}, Lcom/techno/technoui/themes/common/quicksettings/QsCenter;->tile(Landroid/view/View;)V

    return-object v0
.end method

.method private mkUser(Ljava/lang/String;)Landroid/view/View;
    .locals 6

    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->svc:Landroid/accessibilityservice/AccessibilityService;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const v3, 0x7f0200f2

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    sget-object v3, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setAllCaps(Z)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/high16 v3, 0x41400000    # 12.0f

    const/4 v4, 0x1

    invoke-virtual {v2, v4, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    const v3, -0x333334

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const v3, -0x34000000    # -3.3554432E7f

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundColor(I)V

    const/16 v3, 0x11

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v3, 0x40800000    # 4.0f

    invoke-direct {p0, v3}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->d(F)I

    move-result v3

    invoke-virtual {v2, v3, v3, v3, v3}, Landroid/view/View;->setPadding(IIII)V

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v4, 0x51

    iput v4, v3, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {v1, v0}, Lcom/techno/technoui/themes/common/quicksettings/QsUser;->apply(Landroid/content/Context;Landroid/view/View;)V

    return-object v0
.end method

.method private ovIcon(Landroid/telephony/TelephonyManager;)I
    .locals 4

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->svc:Landroid/accessibilityservice/AccessibilityService;

    const-string v2, "wifi"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/WifiManager;

    invoke-virtual {v2}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {p1}, Landroid/telephony/TelephonyManager;->getNetworkType()I

    move-result v2

    invoke-static {v1, v2}, Lcom/techno/technoui/themes/common/statusbar/MockSignal;->type(Landroid/content/Context;I)I

    move-result v2

    packed-switch v2, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const v0, 0x7f0203bc

    goto :goto_0

    :pswitch_1
    const v0, 0x7f0203bb

    goto :goto_0

    :pswitch_2
    const v0, 0x7f0203b9

    goto :goto_0

    :pswitch_3
    const v0, 0x7f0203b8

    goto :goto_0

    :pswitch_4
    const v0, 0x7f0203bd

    goto :goto_0

    :pswitch_5
    const v0, 0x7f0203ba
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    :goto_0
    :pswitch_6
    return v0

    :catch_0
    const/4 v0, 0x0

    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_2
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_6
        :pswitch_2
        :pswitch_5
        :pswitch_2
        :pswitch_4
    .end packed-switch
.end method

.method private perm()Landroid/content/Intent;
    .locals 3

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.action.MANAGE_WRITE_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "package:com.techno.technoui"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    move-result-object v0

    return-object v0
.end method

.method private postRefresh()V
    .locals 4

    new-instance v0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings$Click;

    const/4 v1, -0x1

    invoke-direct {v0, p0, v1}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings$Click;-><init>(Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;I)V

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->h:Landroid/os/Handler;

    const-wide/16 v2, 0x258

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private rAir()V
    .locals 4

    :try_start_0
    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->cr()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "airplane_mode_on"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    const v3, 0x7f0200fd

    if-eqz v1, :cond_0

    const v3, 0x7f0200fe

    :cond_0
    const/4 v1, 0x7

    const-string v2, "Airplane mode"

    invoke-direct {p0, v1, v3, v2}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->setTile(IILjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method private rAlarm()V
    .locals 6

    :try_start_0
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->svc:Landroid/accessibilityservice/AccessibilityService;

    const-string v1, "alarm"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    invoke-virtual {v0}, Landroid/app/AlarmManager;->getNextAlarmClock()Landroid/app/AlarmManager$AlarmClockInfo;

    move-result-object v1

    const/16 v5, 0x9

    if-nez v1, :cond_0

    const/4 v2, 0x0

    invoke-direct {p0, v5, v2}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->vis(IZ)V

    return-void

    :cond_0
    invoke-virtual {v1}, Landroid/app/AlarmManager$AlarmClockInfo;->getTriggerTime()J

    move-result-wide v2

    new-instance v4, Ljava/util/Date;

    invoke-direct {v4, v2, v3}, Ljava/util/Date;-><init>(J)V

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->svc:Landroid/accessibilityservice/AccessibilityService;

    invoke-static {v0}, Landroid/text/format/DateFormat;->getTimeFormat(Landroid/content/Context;)Ljava/text/DateFormat;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v4

    const v2, 0x7f020101

    invoke-direct {p0, v5, v2, v4}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->setTile(IILjava/lang/String;)V

    const/4 v2, 0x1

    invoke-direct {p0, v5, v2}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->vis(IZ)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method private rBatt()V
    .locals 9

    :try_start_0
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->svc:Landroid/accessibilityservice/AccessibilityService;

    const/4 v1, 0x0

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_3

    const-string v1, "level"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    const-string v3, "status"

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    mul-int/lit8 v4, v1, 0x7

    add-int/lit8 v4, v4, 0x32

    const/16 v5, 0x64

    div-int/2addr v4, v5

    const v5, 0x7f020102

    const/4 v6, 0x2

    if-ne v3, v6, :cond_0

    const v5, 0x7f02010a

    :cond_0
    add-int/2addr v5, v4

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    if-ne v3, v6, :cond_1

    const-string v8, "Charging, "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, "%"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/16 v8, 0x64

    if-lt v1, v8, :cond_2

    const-string v7, "Charged"

    :cond_2
    const/4 v8, 0x6

    invoke-direct {p0, v8, v5, v7}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->setTile(IILjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_3
    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method private rBright()V
    .locals 4

    :try_start_0
    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->cr()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "screen_brightness_mode"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    :cond_0
    invoke-direct {p0, v1}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->applyAuto(Z)V

    const v3, 0x7f0200f3

    if-eqz v1, :cond_1

    const v3, 0x7f0200f4

    :cond_1
    const/4 v1, 0x1

    const-string v2, "Brightness"

    invoke-direct {p0, v1, v3, v2}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->setTile(IILjava/lang/String;)V

    const-string v1, "screen_brightness"

    const/16 v2, 0x80

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    add-int/lit8 v1, v1, -0xa

    if-gez v1, :cond_2

    const/4 v1, 0x0

    :cond_2
    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->seek:Landroid/widget/SeekBar;

    invoke-virtual {v2, v1}, Landroid/widget/ProgressBar;->setProgress(I)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method private rBt()V
    .locals 6

    const/4 v1, 0x0

    const/4 v5, 0x0

    :try_start_0
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    const/16 v2, 0x8

    if-nez v0, :cond_0

    const/4 v3, 0x0

    invoke-direct {p0, v2, v3}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->vis(IZ)V

    return-void

    :cond_0
    const/4 v3, 0x1

    invoke-direct {p0, v2, v3}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->vis(IZ)V

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->getConnectionState()I

    move-result v5
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    :try_start_2
    goto :goto_0

    :catch_0
    move-exception v3

    const/4 v5, 0x0
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1

    :cond_1
    :goto_0
    const/16 v2, 0x8

    if-eqz v1, :cond_3

    const v3, 0x7f020382

    const/4 v4, 0x2

    if-ne v5, v4, :cond_2

    const v3, 0x7f0200ff

    :cond_2
    const-string v4, "Bluetooth"

    invoke-direct {p0, v2, v3, v4}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->setTile(IILjava/lang/String;)V

    return-void

    :cond_3
    const v3, 0x7f020100

    const-string v4, "Bluetooth Off"

    invoke-direct {p0, v2, v3, v4}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->setTile(IILjava/lang/String;)V

    return-void

    :catch_1
    move-exception v0

    const/4 v1, 0x0

    goto :goto_0
.end method

.method private rExtra()V
    .locals 5

    const/16 v0, 0xb

    :goto_0
    const/16 v1, 0x1a

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->svc:Landroid/accessibilityservice/AccessibilityService;

    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->imgs:[Landroid/widget/ImageView;

    aget-object v2, v2, v0

    iget-object v3, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->txts:[Landroid/widget/TextView;

    aget-object v3, v3, v0

    invoke-static {v1, v0, v2, v3}, Lcom/techno/technoui/themes/common/quicksettings/QsExtra;->apply(Landroid/content/Context;ILandroid/widget/ImageView;Landroid/widget/TextView;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private rLoc()V
    .locals 5

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->cr()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "location_mode"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    const/16 v4, 0xa

    const v2, 0x7f02039f

    const-string v3, "Location Off"

    if-eqz v1, :cond_0

    const v2, 0x7f02039e

    const-string v3, "Location"

    :cond_0
    invoke-direct {p0, v4, v2, v3}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->setTile(IILjava/lang/String;)V

    return-void
.end method

.method private rRot()V
    .locals 4

    :try_start_0
    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->cr()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "accelerometer_rotation"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    const/4 v2, 0x5

    if-eqz v1, :cond_0

    const v3, 0x7f0200fb

    const-string v0, "Auto Rotate"

    invoke-direct {p0, v2, v3, v0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->setTile(IILjava/lang/String;)V

    return-void

    :cond_0
    const v3, 0x7f0200fc

    const-string v0, "Rotation Locked"

    invoke-direct {p0, v2, v3, v0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->setTile(IILjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method private rSignal()V
    .locals 7

    :try_start_0
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->svc:Landroid/accessibilityservice/AccessibilityService;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const-string v2, "android.hardware.telephony"

    invoke-virtual {v1, v2}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x4

    if-nez v1, :cond_0

    const/4 v3, 0x0

    invoke-direct {p0, v2, v3}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->vis(IZ)V

    return-void

    :cond_0
    const/4 v3, 0x1

    invoke-direct {p0, v2, v3}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->vis(IZ)V

    const-string v1, "phone"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getNetworkOperatorName()Ljava/lang/String;

    move-result-object v1

    const/4 v5, 0x4
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getSignalStrength()Landroid/telephony/SignalStrength;

    move-result-object v6

    if-eqz v6, :cond_1

    invoke-virtual {v6}, Landroid/telephony/SignalStrength;->getLevel()I

    move-result v5
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    :try_start_2
    goto :goto_0

    :catch_0
    move-exception v6

    :cond_1
    :goto_0
    if-eqz v1, :cond_4

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-eqz v3, :cond_4

    const v3, 0x7f020383

    add-int/2addr v3, v5

    invoke-direct {p0, v2, v3, v1}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->setTile(IILjava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->ovIcon(Landroid/telephony/TelephonyManager;)I

    move-result v3

    iget-object v4, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->ov:Landroid/widget/ImageView;

    if-eqz v4, :cond_3

    if-eqz v3, :cond_2

    invoke-virtual {v4, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_1

    :cond_2
    const/4 v6, 0x0

    invoke-virtual {v4, v6}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_3
    :goto_1
    return-void

    :cond_4
    const v3, 0x7f0200fa

    const-string v4, "Emergency Calls Only"

    invoke-direct {p0, v2, v3, v4}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->setTile(IILjava/lang/String;)V

    iget-object v3, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->ov:Landroid/widget/ImageView;

    if-eqz v3, :cond_5

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1

    :cond_5
    :goto_2
    return-void

    :catch_1
    move-exception v0

    goto :goto_2
.end method

.method private rWifi()V
    .locals 7

    :try_start_0
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->svc:Landroid/accessibilityservice/AccessibilityService;

    const-string v1, "wifi"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    const/4 v5, 0x3

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z

    move-result v1

    if-nez v1, :cond_0

    const v2, 0x7f0200f8

    const-string v3, "Wi-Fi Off"

    invoke-direct {p0, v5, v2, v3}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->setTile(IILjava/lang/String;)V

    return-void

    :cond_0
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->svc:Landroid/accessibilityservice/AccessibilityService;

    const-string v2, "connectivity"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/ConnectivityManager;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/net/ConnectivityManager;->getNetworkInfo(I)Landroid/net/NetworkInfo;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v2, "Wi-Fi"

    const v6, 0x7f02037d

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v3

    const/4 v4, 0x4

    invoke-static {v3, v4}, Landroid/net/wifi/WifiManager;->calculateSignalLevel(II)I

    move-result v3

    add-int/2addr v6, v3

    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    const-string v3, "unknown"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x2

    if-le v3, v4, :cond_1

    add-int/lit8 v3, v3, -0x1

    const/4 v4, 0x1

    invoke-virtual {v1, v4, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    :cond_1
    move v3, v6

    invoke-direct {p0, v5, v3, v2}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->setTile(IILjava/lang/String;)V

    return-void

    :cond_2
    const v2, 0x7f020381

    const-string v3, "Wi-Fi"

    invoke-direct {p0, v5, v2, v3}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->setTile(IILjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method private resetDismiss()V
    .locals 4

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->dis:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->h:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const-wide/16 v2, 0x7d0

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

.method private setTile(IILjava/lang/String;)V
    .locals 3

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->imgs:[Landroid/widget/ImageView;

    aget-object v0, v0, p1

    if-eqz v0, :cond_1

    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->svc:Landroid/accessibilityservice/AccessibilityService;

    invoke-static {v2, p1}, Lcom/techno/technoui/themes/common/quicksettings/QsCfg;->icon(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    :cond_0
    invoke-virtual {v0, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->txts:[Landroid/widget/TextView;

    aget-object v0, v0, p1

    if-eqz v0, :cond_2

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-static {v0}, Lcom/techno/technoui/themes/common/quicksettings/QsCenter;->text(Landroid/widget/TextView;)V

    const/16 v1, 0x31

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x11

    if-lt v1, v2, :ctr2

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/view/View;->setTextAlignment(I)V

    :ctr2
    :cond_2
    return-void
.end method

.method private showBright()V
    .locals 9

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->dismissBright()V

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->closer:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->svc:Landroid/accessibilityservice/AccessibilityService;

    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v2, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings$Click;

    const/16 v3, 0x65

    invoke-direct {v2, p0, v3}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings$Click;-><init>(Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;I)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/view/View;->setSoundEffectsEnabled(Z)V

    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->brightBar:Landroid/widget/LinearLayout;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    const v3, 0x7f020388

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundResource(I)V

    const/high16 v3, 0x41800000    # 16.0f

    invoke-direct {p0, v3}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->d(F)I

    move-result v3

    new-instance v8, Landroid/graphics/Rect;

    invoke-direct {v8}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {v2}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v4

    if-eqz v4, :cond_nobg

    invoke-virtual {v4, v8}, Landroid/graphics/drawable/Drawable;->getPadding(Landroid/graphics/Rect;)Z

    :cond_nobg
    iget v4, v8, Landroid/graphics/Rect;->left:I

    add-int/2addr v4, v3

    iget v5, v8, Landroid/graphics/Rect;->top:I

    add-int/2addr v5, v3

    iget v6, v8, Landroid/graphics/Rect;->right:I

    add-int/2addr v6, v3

    iget v7, v8, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v7, v3

    invoke-virtual {v2, v4, v5, v6, v7}, Landroid/view/View;->setPadding(IIII)V

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/view/View;->setClickable(Z)V

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v6, -0x2

    invoke-direct {v4, v5, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v5, 0x11

    iput v5, v4, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    const/high16 v5, 0x41000000    # 8.0f

    invoke-direct {p0, v5}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->d(F)I

    move-result v5

    invoke-virtual {v4, v5, v5, v5, v5}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    invoke-virtual {v1, v2, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/view/WindowManager$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x1

    const/16 v6, 0x7f0

    const/16 v7, 0x108

    const/4 v8, -0x3

    invoke-direct/range {v3 .. v8}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    :try_start_0
    const-string v2, "window"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    invoke-interface {v0, v1, v3}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iput-object v1, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->dlg:Landroid/widget/FrameLayout;

    new-instance v2, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings$Click;

    const/16 v3, 0x65

    invoke-direct {v2, p0, v3}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings$Click;-><init>(Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;I)V

    iput-object v2, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->dis:Ljava/lang/Runnable;

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->h:Landroid/os/Handler;

    const-wide/16 v4, 0xfa0

    invoke-virtual {v0, v2, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private toggleAir()V
    .locals 5

    const/4 v0, 0x0

    :try_start_0
    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->cr()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "airplane_mode_on"

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    :goto_0
    if-nez v0, :cond_0

    const-string v1, "settings put global airplane_mode_on 0; am broadcast -a android.intent.action.AIRPLANE_MODE --ez state false"

    goto :goto_1

    :cond_0
    const-string v1, "settings put global airplane_mode_on 1; am broadcast -a android.intent.action.AIRPLANE_MODE --ez state true"

    :goto_1
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.settings.AIRPLANE_MODE_SETTINGS"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->svc:Landroid/accessibilityservice/AccessibilityService;

    iget-object v4, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->closer:Ljava/lang/Runnable;

    invoke-static {v3, v1, v2, v4}, Lcom/techno/technoui/themes/common/quicksettings/QsRoot;->act(Landroid/content/Context;Ljava/lang/String;Landroid/content/Intent;Ljava/lang/Runnable;)V

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->postRefresh()V

    return-void
.end method

.method private toggleBt()V
    .locals 5

    const/4 v0, 0x0

    :try_start_0
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {v1}, Landroid/bluetooth/BluetoothAdapter;->enable()Z

    move-result v2

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Landroid/bluetooth/BluetoothAdapter;->disable()Z

    move-result v2

    :goto_0
    if-eqz v2, :cond_1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :cond_1
    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->postRefresh()V

    return-void

    :catch_0
    move-exception v1

    :cond_2
    :goto_1
    if-eqz v0, :cond_3

    const-string v1, "svc bluetooth disable"

    goto :goto_2

    :cond_3
    const-string v1, "svc bluetooth enable"

    :goto_2
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.settings.BLUETOOTH_SETTINGS"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->svc:Landroid/accessibilityservice/AccessibilityService;

    iget-object v4, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->closer:Ljava/lang/Runnable;

    invoke-static {v3, v1, v2, v4}, Lcom/techno/technoui/themes/common/quicksettings/QsRoot;->act(Landroid/content/Context;Ljava/lang/String;Landroid/content/Intent;Ljava/lang/Runnable;)V

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->postRefresh()V

    return-void
.end method

.method private toggleData()V
    .locals 5

    const/4 v0, 0x1

    :try_start_0
    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->cr()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "mobile_data"

    const/4 v3, 0x1

    invoke-static {v1, v2, v3}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    :goto_0
    if-nez v0, :cond_0

    const-string v1, "svc data disable"

    goto :goto_1

    :cond_0
    const-string v1, "svc data enable"

    :goto_1
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.settings.DATA_USAGE_SETTINGS"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->svc:Landroid/accessibilityservice/AccessibilityService;

    iget-object v4, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->closer:Ljava/lang/Runnable;

    invoke-static {v3, v1, v2, v4}, Lcom/techno/technoui/themes/common/quicksettings/QsRoot;->act(Landroid/content/Context;Ljava/lang/String;Landroid/content/Intent;Ljava/lang/Runnable;)V

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->postRefresh()V

    return-void
.end method

.method private toggleLoc()V
    .locals 5

    const/4 v0, 0x0

    :try_start_0
    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->cr()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "location_mode"

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    :goto_0
    if-lez v0, :cond_0

    const-string v1, "settings put secure location_mode 0"

    goto :goto_1

    :cond_0
    const-string v1, "settings put secure location_mode 3"

    :goto_1
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.settings.LOCATION_SOURCE_SETTINGS"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->svc:Landroid/accessibilityservice/AccessibilityService;

    iget-object v4, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->closer:Ljava/lang/Runnable;

    invoke-static {v3, v1, v2, v4}, Lcom/techno/technoui/themes/common/quicksettings/QsRoot;->act(Landroid/content/Context;Ljava/lang/String;Landroid/content/Intent;Ljava/lang/Runnable;)V

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->postRefresh()V

    return-void
.end method

.method private toggleWifi()V
    .locals 5

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->svc:Landroid/accessibilityservice/AccessibilityService;

    const-string v2, "wifi"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiManager;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z

    move-result v0

    xor-int/lit8 v2, v0, 0x1

    invoke-virtual {v1, v2}, Landroid/net/wifi/WifiManager;->setWifiEnabled(Z)Z

    move-result v2

    if-eqz v2, :cond_0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->postRefresh()V

    return-void

    :catch_0
    move-exception v1

    :cond_1
    :goto_0
    if-eqz v0, :cond_2

    const-string v1, "svc wifi disable"

    goto :goto_1

    :cond_2
    const-string v1, "svc wifi enable"

    :goto_1
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.settings.WIFI_SETTINGS"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->svc:Landroid/accessibilityservice/AccessibilityService;

    iget-object v4, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->closer:Ljava/lang/Runnable;

    invoke-static {v3, v1, v2, v4}, Lcom/techno/technoui/themes/common/quicksettings/QsRoot;->act(Landroid/content/Context;Ljava/lang/String;Landroid/content/Intent;Ljava/lang/Runnable;)V

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->postRefresh()V

    return-void
.end method

.method private vis(IZ)V
    .locals 2

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->imgs:[Landroid/widget/ImageView;

    aget-object v0, v0, p1

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    const/4 v1, 0x4

    if-eqz p2, :cond_0

    const/4 v1, 0x0

    :cond_0
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_1
    return-void
.end method


# virtual methods
.method public onTile(I)V
    .locals 3

    const/16 v0, 0xb

    if-lt p1, v0, :cond_0

    const/16 v0, 0x1a

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->svc:Landroid/accessibilityservice/AccessibilityService;

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->closer:Ljava/lang/Runnable;

    invoke-static {v0, p1, v1}, Lcom/techno/technoui/themes/common/quicksettings/QsExtra;->click(Landroid/accessibilityservice/AccessibilityService;ILjava/lang/Runnable;)V

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->postRefresh()V

    return-void

    :cond_0
    const/16 v0, 0xa

    if-ne p1, v0, :cond_1

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->toggleLoc()V

    return-void

    :cond_1
    const/16 v0, 0x65

    if-ne p1, v0, :cond_2

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->dismissBright()V

    return-void

    :cond_2
    const/16 v0, 0x64

    if-ne p1, v0, :cond_3

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->resetDismiss()V

    const-string v0, "screen_brightness_mode"

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->flip(Ljava/lang/String;)V

    return-void

    :cond_3
    packed-switch p1, :pswitch_data_0

    return-void

    :pswitch_0
    const-string v0, "android.settings.USER_SETTINGS"

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->launch(Ljava/lang/String;)V

    return-void

    :pswitch_1
    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->showBright()V

    return-void

    :pswitch_2
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->svc:Landroid/accessibilityservice/AccessibilityService;

    invoke-static {v0}, Lcom/techno/technoui/themes/common/util/SettingsButtonApp;->intent(Landroid/content/Context;)Landroid/content/Intent;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->fire(Landroid/content/Intent;)V

    return-void

    :pswitch_3
    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->toggleWifi()V

    return-void

    :pswitch_4
    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->toggleData()V

    return-void

    :pswitch_5
    const-string v0, "accelerometer_rotation"

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->flip(Ljava/lang/String;)V

    return-void

    :pswitch_6
    const-string v0, "android.intent.action.POWER_USAGE_SUMMARY"

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->launch(Ljava/lang/String;)V

    return-void

    :pswitch_7
    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->toggleAir()V

    return-void

    :pswitch_8
    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->toggleBt()V

    return-void

    :pswitch_9
    const-string v0, "android.intent.action.SHOW_ALARMS"

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->launch(Ljava/lang/String;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
        :pswitch_6
        :pswitch_7
        :pswitch_8
        :pswitch_9
    .end packed-switch
.end method

.method public onTileLong(I)V
    .locals 1

    const/4 v0, 0x3

    if-ne p1, v0, :cond_0

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->toggleWifi()V

    return-void

    :cond_0
    const/16 v0, 0x8

    if-ne p1, v0, :cond_1

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->toggleBt()V

    :cond_1
    return-void
.end method

.method public rebuild()V
    .locals 3

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    const/4 v2, 0x0

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->imgs:[Landroid/widget/ImageView;

    invoke-static {v1, v2}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->txts:[Landroid/widget/TextView;

    invoke-static {v1, v2}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->addRows(Landroid/widget/LinearLayout;)V

    invoke-virtual {p0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->refresh()V

    invoke-static {p0}, Lcom/techno/technoui/settings/customfont/Fonts;->apply(Landroid/view/View;)V

    return-void
.end method

.method public refresh()V
    .locals 3

    const/4 v0, 0x2

    const v1, 0x7f0200f5

    const-string v2, "Settings"

    invoke-direct {p0, v0, v1, v2}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->setTile(IILjava/lang/String;)V

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->rExtra()V

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->rRot()V

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->rBright()V

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->rWifi()V

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->rSignal()V

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->rAlarm()V

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->rLoc()V

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->rBatt()V

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->rAir()V

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->rBt()V

    return-void
.end method

.method public setBrightness(I)V
    .locals 6

    add-int/lit8 p1, p1, 0xa

    const/16 v0, 0xa

    if-ge p1, v0, :cond_0

    move p1, v0

    :cond_0
    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->resetDismiss()V

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->canWrite()Z

    move-result v0

    if-eqz v0, :cond_1

    :try_start_0
    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->cr()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "screen_brightness_mode"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    const-string v1, "screen_brightness"

    invoke-static {v0, v1, p1}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :cond_1

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "settings put system screen_brightness_mode 0; settings put system screen_brightness "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->svc:Landroid/accessibilityservice/AccessibilityService;

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->perm()Landroid/content/Intent;

    move-result-object v2

    iget-object v3, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->closer:Ljava/lang/Runnable;

    invoke-static {v1, v0, v2, v3}, Lcom/techno/technoui/themes/common/quicksettings/QsRoot;->act(Landroid/content/Context;Ljava/lang/String;Landroid/content/Intent;Ljava/lang/Runnable;)V

    return-void
.end method
