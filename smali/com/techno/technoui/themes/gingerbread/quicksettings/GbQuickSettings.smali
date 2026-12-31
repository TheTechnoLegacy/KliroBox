.class public Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;
.super Landroid/widget/ScrollView;


# instance fields
.field private autoTv:Landroid/widget/TextView;

.field private brightBar:Landroid/widget/LinearLayout;

.field private final closer:Ljava/lang/Runnable;

.field private final density:F

.field private final h:Landroid/os/Handler;

.field private final imgs:[Landroid/widget/ImageView;

.field private seek:Landroid/widget/SeekBar;

.field private final svc:Landroid/accessibilityservice/AccessibilityService;

.field private final txts:[Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/accessibilityservice/AccessibilityService;Ljava/lang/Runnable;)V
    .locals 9

    invoke-direct {p0, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->svc:Landroid/accessibilityservice/AccessibilityService;

    iput-object p2, p0, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->closer:Ljava/lang/Runnable;

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->h:Landroid/os/Handler;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->density:F

    const/16 v0, 0x9

    new-array v1, v0, [Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->imgs:[Landroid/widget/ImageView;

    new-array v1, v0, [Landroid/widget/TextView;

    iput-object v1, p0, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->txts:[Landroid/widget/TextView;

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Landroid/view/View;->setOverScrollMode(I)V

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v1, 0x40000000    # 2.0f

    invoke-direct {p0, v1}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->d(F)I

    move-result v1

    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/view/View;->setPadding(IIII)V

    invoke-direct {p0}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->buildBright()Landroid/widget/LinearLayout;

    move-result-object v2

    iput-object v2, p0, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->brightBar:Landroid/widget/LinearLayout;

    const/4 v3, -0x1

    const/4 v4, -0x2

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->addRow(Landroid/widget/LinearLayout;I)V

    const/4 v1, 0x3

    invoke-direct {p0, v0, v1}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->addRow(Landroid/widget/LinearLayout;I)V

    const/4 v1, 0x6

    invoke-direct {p0, v0, v1}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->addRow(Landroid/widget/LinearLayout;I)V

    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->refresh()V

    invoke-static {p0}, Lcom/techno/technoui/settings/customfont/Fonts;->apply(Landroid/view/View;)V

    return-void
.end method

.method private addRow(Landroid/widget/LinearLayout;I)V
    .locals 5

    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->svc:Landroid/accessibilityservice/AccessibilityService;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-direct {p0, v0, p2}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->addTile(Landroid/widget/LinearLayout;I)V

    add-int/lit8 v1, p2, 0x1

    invoke-direct {p0, v0, v1}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->addTile(Landroid/widget/LinearLayout;I)V

    add-int/lit8 v1, p2, 0x2

    invoke-direct {p0, v0, v1}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->addTile(Landroid/widget/LinearLayout;I)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private addTile(Landroid/widget/LinearLayout;I)V
    .locals 6

    invoke-direct {p0, p2}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->label(I)Ljava/lang/String;

    move-result-object v5

    if-nez p2, :cond_0

    invoke-direct {p0, v5}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->mkUser(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-direct {p0, p2, v5}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->mkBasic(ILjava/lang/String;)Landroid/view/View;

    move-result-object v0

    :goto_0
    invoke-direct {p0}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->bg()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v1, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings$Click;

    invoke-direct {v1, p0, p2}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings$Click;-><init>(Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/high16 v1, 0x42dc0000    # 110.0f

    invoke-direct {p0, v1}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->d(F)I

    move-result v1

    const/4 v2, 0x0

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v3, v2, v1, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v4, 0x40000000    # 2.0f

    invoke-direct {p0, v4}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->d(F)I

    move-result v4

    invoke-virtual {v3, v4, v4, v4, v4}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    invoke-virtual {p1, v0, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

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
    .locals 7

    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->svc:Landroid/accessibilityservice/AccessibilityService;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const v2, -0xe9e9ea

    invoke-virtual {v0, v2}, Landroid/view/View;->setBackgroundColor(I)V

    const/high16 v2, 0x41400000    # 12.0f

    invoke-direct {p0, v2}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->d(F)I

    move-result v2

    const/high16 v3, 0x41000000    # 8.0f

    invoke-direct {p0, v3}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->d(F)I

    move-result v3

    invoke-virtual {v0, v2, v3, v2, v3}, Landroid/view/View;->setPadding(IIII)V

    const/16 v4, 0x8

    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    new-instance v4, Landroid/widget/SeekBar;

    invoke-direct {v4, v1}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    const/16 v5, 0xff

    invoke-virtual {v4, v5}, Landroid/widget/ProgressBar;->setMax(I)V

    iput-object v4, p0, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->seek:Landroid/widget/SeekBar;

    new-instance v5, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings$Seek;

    invoke-direct {v5, p0}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings$Seek;-><init>(Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;)V

    invoke-virtual {v4, v5}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, 0x0

    const/4 v3, -0x2

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v5, v6, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v4, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->autoTv:Landroid/widget/TextView;

    const-string v5, "AUTO"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v5, 0x41400000    # 12.0f

    const/4 v6, 0x1

    invoke-virtual {v4, v6, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    const v5, -0x333334

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v5, 0x41400000    # 12.0f

    invoke-direct {p0, v5}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->d(F)I

    move-result v5

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v6, v5, v6}, Landroid/view/View;->setPadding(IIII)V

    new-instance v5, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings$Click;

    const/16 v6, 0x64

    invoke-direct {v5, p0, v6}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings$Click;-><init>(Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;I)V

    invoke-virtual {v4, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v5, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v4, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private canWrite()Z
    .locals 4

    const/4 v1, 0x1

    :try_start_0
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->svc:Landroid/accessibilityservice/AccessibilityService;

    invoke-static {v0}, Landroid/provider/Settings$System;->canWrite(Landroid/content/Context;)Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    if-eqz v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.settings.action.MANAGE_WRITE_SETTINGS"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v3, "package:com.techno.technoui"

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    invoke-direct {p0, v2}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->fire(Landroid/content/Intent;)V

    const/4 v0, 0x0

    return v0

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method private cr()Landroid/content/ContentResolver;
    .locals 1

    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->svc:Landroid/accessibilityservice/AccessibilityService;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    return-object v0
.end method

.method private d(F)I
    .locals 1

    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->density:F

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method private fire(Landroid/content/Intent;)V
    .locals 2

    const/high16 v0, 0x10000000

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    :try_start_0
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->svc:Landroid/accessibilityservice/AccessibilityService;

    invoke-virtual {v0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->closer:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method private flip(Ljava/lang/String;)V
    .locals 4

    invoke-direct {p0}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->canWrite()Z

    move-result v0

    if-eqz v0, :cond_0

    :try_start_0
    invoke-direct {p0}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->cr()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-static {v0, p1, v1}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    invoke-virtual {p0}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->refresh()V

    :cond_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method private label(I)Ljava/lang/String;
    .locals 1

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

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->fire(Landroid/content/Intent;)V

    return-void
.end method

.method private mkBasic(ILjava/lang/String;)Landroid/view/View;
    .locals 8

    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->svc:Landroid/accessibilityservice/AccessibilityService;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    sget-object v3, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    iget-object v3, p0, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->imgs:[Landroid/widget/ImageView;

    aput-object v2, v3, p1

    const/high16 v3, 0x42000000    # 32.0f

    invoke-direct {p0, v3}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->d(F)I

    move-result v3

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v5, 0x31

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    const/high16 v5, 0x41d80000    # 27.0f

    invoke-direct {p0, v5}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->d(F)I

    move-result v5

    iput v5, v4, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    const/high16 v5, 0x41880000    # 17.0f

    invoke-direct {p0, v5}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->d(F)I

    move-result v5

    iput v5, v4, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    invoke-virtual {v0, v2, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object v3, p0, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->txts:[Landroid/widget/TextView;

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

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-direct {p0, v3}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->d(F)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4, v3, v4}, Landroid/view/View;->setPadding(IIII)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private mkUser(Ljava/lang/String;)Landroid/view/View;
    .locals 6

    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->svc:Landroid/accessibilityservice/AccessibilityService;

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

    invoke-direct {p0, v3}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->d(F)I

    move-result v3

    invoke-virtual {v2, v3, v3, v3, v3}, Landroid/view/View;->setPadding(IIII)V

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v4, 0x51

    iput v4, v3, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private postRefresh()V
    .locals 4

    new-instance v0, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings$Click;

    const/4 v1, -0x1

    invoke-direct {v0, p0, v1}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings$Click;-><init>(Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;I)V

    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->h:Landroid/os/Handler;

    const-wide/16 v2, 0x258

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private rAir()V
    .locals 4

    :try_start_0
    invoke-direct {p0}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->cr()Landroid/content/ContentResolver;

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

    invoke-direct {p0, v1, v3, v2}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->setTile(IILjava/lang/String;)V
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
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->svc:Landroid/accessibilityservice/AccessibilityService;

    const/4 v1, 0x0

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_2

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

    const/4 v8, 0x6

    invoke-direct {p0, v8, v5, v7}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->setTile(IILjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method private rBright()V
    .locals 4

    :try_start_0
    invoke-direct {p0}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->cr()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "screen_brightness_mode"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    const v3, 0x7f0200f3

    if-eqz v1, :cond_0

    const v3, 0x7f0200f4

    :cond_0
    const/4 v1, 0x1

    const-string v2, "Brightness"

    invoke-direct {p0, v1, v3, v2}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->setTile(IILjava/lang/String;)V

    const-string v1, "screen_brightness"

    const/16 v2, 0x80

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->seek:Landroid/widget/SeekBar;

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
    .locals 5

    const/4 v1, 0x0

    :try_start_0
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    :goto_0
    const/16 v2, 0x8

    if-eqz v1, :cond_1

    const v3, 0x7f0200ff

    const-string v4, "Bluetooth"

    invoke-direct {p0, v2, v3, v4}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->setTile(IILjava/lang/String;)V

    return-void

    :cond_1
    const v3, 0x7f020100

    const-string v4, "Bluetooth Off"

    invoke-direct {p0, v2, v3, v4}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->setTile(IILjava/lang/String;)V

    return-void

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    goto :goto_0
.end method

.method private rRot()V
    .locals 4

    :try_start_0
    invoke-direct {p0}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->cr()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "accelerometer_rotation"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    const/4 v2, 0x5

    if-eqz v1, :cond_0

    const v3, 0x7f0200fb

    const-string v0, "Auto Rotate"

    invoke-direct {p0, v2, v3, v0}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->setTile(IILjava/lang/String;)V

    return-void

    :cond_0
    const v3, 0x7f0200fc

    const-string v0, "Rotation Locked"

    invoke-direct {p0, v2, v3, v0}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->setTile(IILjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method private rSignal()V
    .locals 5

    :try_start_0
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->svc:Landroid/accessibilityservice/AccessibilityService;

    const-string v1, "phone"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getNetworkOperatorName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x4

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-eqz v3, :cond_0

    const v3, 0x7f0200f9

    invoke-direct {p0, v2, v3, v1}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->setTile(IILjava/lang/String;)V

    return-void

    :cond_0
    const v3, 0x7f0200fa

    const-string v4, "No service"

    invoke-direct {p0, v2, v3, v4}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->setTile(IILjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method private rWifi()V
    .locals 6

    :try_start_0
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->svc:Landroid/accessibilityservice/AccessibilityService;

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

    invoke-direct {p0, v5, v2, v3}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->setTile(IILjava/lang/String;)V

    return-void

    :cond_0
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->svc:Landroid/accessibilityservice/AccessibilityService;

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

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v1

    if-eqz v1, :cond_1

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
    const v3, 0x7f0200f6

    invoke-direct {p0, v5, v3, v2}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->setTile(IILjava/lang/String;)V

    return-void

    :cond_2
    const v2, 0x7f0200f7

    const-string v3, "Not connected"

    invoke-direct {p0, v5, v2, v3}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->setTile(IILjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method private setTile(IILjava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->imgs:[Landroid/widget/ImageView;

    aget-object v0, v0, p1

    if-eqz v0, :cond_0

    invoke-virtual {v0, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_0
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->txts:[Landroid/widget/TextView;

    aget-object v0, v0, p1

    if-eqz v0, :cond_1

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    return-void
.end method

.method private toggleBt()V
    .locals 3

    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    if-eqz v0, :cond_1

    :try_start_0
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->disable()Z

    move-result v1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->enable()Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    if-eqz v1, :cond_1

    invoke-direct {p0}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->postRefresh()V

    return-void

    :cond_1
    :goto_1
    const-string v1, "android.settings.BLUETOOTH_SETTINGS"

    invoke-direct {p0, v1}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->launch(Ljava/lang/String;)V

    return-void

    :catch_0
    move-exception v0

    goto :goto_1
.end method

.method private toggleWifi()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->svc:Landroid/accessibilityservice/AccessibilityService;

    const-string v1, "wifi"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiManager;->setWifiEnabled(Z)Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v1, :cond_0

    :goto_0
    const-string v1, "android.settings.WIFI_SETTINGS"

    invoke-direct {p0, v1}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->launch(Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->postRefresh()V

    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method


# virtual methods
.method public onTile(I)V
    .locals 3

    const/16 v0, 0x64

    if-ne p1, v0, :cond_0

    const-string v0, "screen_brightness_mode"

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->flip(Ljava/lang/String;)V

    return-void

    :cond_0
    packed-switch p1, :pswitch_data_0

    return-void

    :pswitch_0
    const-string v0, "android.settings.USER_SETTINGS"

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->launch(Ljava/lang/String;)V

    return-void

    :pswitch_1
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->brightBar:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_1

    const/16 v1, 0x8

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void

    :pswitch_2
    const-string v0, "android.settings.SETTINGS"

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->launch(Ljava/lang/String;)V

    return-void

    :pswitch_3
    invoke-direct {p0}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->toggleWifi()V

    return-void

    :pswitch_4
    const-string v0, "android.settings.WIRELESS_SETTINGS"

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->launch(Ljava/lang/String;)V

    return-void

    :pswitch_5
    const-string v0, "accelerometer_rotation"

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->flip(Ljava/lang/String;)V

    return-void

    :pswitch_6
    const-string v0, "android.intent.action.POWER_USAGE_SUMMARY"

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->launch(Ljava/lang/String;)V

    return-void

    :pswitch_7
    const-string v0, "android.settings.AIRPLANE_MODE_SETTINGS"

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->launch(Ljava/lang/String;)V

    return-void

    :pswitch_8
    invoke-direct {p0}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->toggleBt()V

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
    .end packed-switch
.end method

.method public refresh()V
    .locals 0

    invoke-direct {p0}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->rBright()V

    invoke-direct {p0}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->rWifi()V

    invoke-direct {p0}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->rSignal()V

    invoke-direct {p0}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->rRot()V

    invoke-direct {p0}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->rBatt()V

    invoke-direct {p0}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->rAir()V

    invoke-direct {p0}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->rBt()V

    return-void
.end method

.method public setBrightness(I)V
    .locals 4

    invoke-direct {p0}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->canWrite()Z

    move-result v0

    if-eqz v0, :cond_1

    :try_start_0
    invoke-direct {p0}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->cr()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "screen_brightness_mode"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    const/16 v2, 0xa

    if-ge p1, v2, :cond_0

    move p1, v2

    :cond_0
    const-string v1, "screen_brightness"

    invoke-static {v0, v1, p1}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method
