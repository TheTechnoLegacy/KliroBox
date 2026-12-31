.class public Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;
.super Landroid/widget/LinearLayout;
.source "IcsSettingsView.java"


# instance fields
.field private auto:Landroid/widget/CheckBox;

.field private final d:F

.field private final panel:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;

.field private seek:Landroid/widget/SeekBar;

.field private final svc:Landroid/accessibilityservice/AccessibilityService;

.field private sw1:Landroid/widget/Switch;

.field private sw2:Landroid/widget/Switch;

.field private sw3:Landroid/widget/Switch;

.field private wifiTv:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/accessibilityservice/AccessibilityService;Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;)V
    .locals 4

    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->svc:Landroid/accessibilityservice/AccessibilityService;

    iput-object p2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->panel:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->d:F

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v0, 0x7f020007

    const-string v1, "Airplane mode"

    const/4 v2, 0x0

    invoke-direct {p0, v0, v1, v2}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->mk(ILjava/lang/String;I)Landroid/widget/LinearLayout;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->sw(Landroid/widget/LinearLayout;)Landroid/widget/Switch;

    move-result-object v3

    iput-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->sw1:Landroid/widget/Switch;

    const v0, 0x7f02001b

    const-string v1, "Wi-Fi"

    const/4 v2, 0x1

    invoke-direct {p0, v0, v1, v2}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->mk(ILjava/lang/String;I)Landroid/widget/LinearLayout;

    move-result-object v3

    const/4 v2, 0x1

    invoke-virtual {v3, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    iput-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->wifiTv:Landroid/widget/TextView;

    const v0, 0x7f02001a

    const-string v1, "Auto-rotate screen"

    const/4 v2, 0x2

    invoke-direct {p0, v0, v1, v2}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->mk(ILjava/lang/String;I)Landroid/widget/LinearLayout;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->sw(Landroid/widget/LinearLayout;)Landroid/widget/Switch;

    move-result-object v3

    iput-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->sw2:Landroid/widget/Switch;

    invoke-direct {p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->brightRow()V

    const v0, 0x7f0203c5

    const-string v1, "Notifications"

    const/4 v2, 0x3

    invoke-direct {p0, v0, v1, v2}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->mk(ILjava/lang/String;I)Landroid/widget/LinearLayout;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->sw(Landroid/widget/LinearLayout;)Landroid/widget/Switch;

    move-result-object v3

    iput-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->sw3:Landroid/widget/Switch;

    const v0, 0x7f020017

    const-string v1, "Settings"

    const/4 v2, 0x4

    invoke-direct {p0, v0, v1, v2}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->mk(ILjava/lang/String;I)Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->refresh()V

    return-void
.end method

.method private brightRow()V
    .locals 8

    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->svc:Landroid/accessibilityservice/AccessibilityService;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v2, 0x41800000    # 16.0f

    invoke-direct {p0, v2}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->dp(F)I

    move-result v2

    invoke-virtual {v0, v1, v1, v2, v1}, Landroid/view/View;->setPadding(IIII)V

    new-instance v2, Landroid/widget/ImageView;

    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->svc:Landroid/accessibilityservice/AccessibilityService;

    invoke-direct {v2, v3}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const v3, 0x7f02000d

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    sget-object v3, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    const/high16 v3, 0x42800000    # 64.0f

    invoke-direct {p0, v3}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->dp(F)I

    move-result v3

    const/4 v4, -0x1

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/FrameLayout;

    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->svc:Landroid/accessibilityservice/AccessibilityService;

    invoke-direct {v2, v3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v3, Landroid/widget/CheckBox;

    invoke-direct {p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->holo()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v3, v5}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->auto:Landroid/widget/CheckBox;

    const/4 v5, 0x0

    invoke-virtual {v3, v5}, Landroid/widget/CompoundButton;->setButtonDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-direct {p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->toggleBg()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/TextView;

    iget-object v5, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->svc:Landroid/accessibilityservice/AccessibilityService;

    invoke-direct {v3, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v5, "AUTO"

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v5, -0x999a9a

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v5, 0x2

    const/high16 v6, 0x41400000    # 12.0f

    invoke-virtual {v3, v5, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    const/16 v5, 0x11

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v5, 0x41d00000    # 26.0f

    invoke-direct {p0, v5}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->dp(F)I

    move-result v5

    const/4 v6, 0x0

    invoke-virtual {v3, v6, v5, v6, v6}, Landroid/view/View;->setPadding(IIII)V

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v3, 0x42400000    # 48.0f

    invoke-direct {p0, v3}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->dp(F)I

    move-result v3

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/SeekBar;

    invoke-direct {p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->holo()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->seek:Landroid/widget/SeekBar;

    const/16 v3, 0xf5

    invoke-virtual {v2, v3}, Landroid/widget/ProgressBar;->setMax(I)V

    const/high16 v3, 0x41a00000    # 20.0f

    invoke-direct {p0, v3}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->dp(F)I

    move-result v3

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v5, v3, v5}, Landroid/view/View;->setPadding(IIII)V

    new-instance v3, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView$Seek;

    invoke-direct {v3, p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView$Seek;-><init>(Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;)V

    invoke-virtual {v2, v3}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, -0x2

    invoke-direct {v3, v1, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v5, 0x10

    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->put(Landroid/view/View;)V

    return-void
.end method

.method private cr()Landroid/content/ContentResolver;
    .locals 1

    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->svc:Landroid/accessibilityservice/AccessibilityService;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    return-object v0
.end method

.method private dp(F)I
    .locals 1

    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->d:F

    mul-float/2addr v0, p1

    const/high16 v0, 0x3f000000    # 0.5f

    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->d:F

    mul-float/2addr v0, p1

    const/high16 p1, 0x3f000000    # 0.5f

    add-float/2addr v0, p1

    float-to-int v0, v0

    return v0
.end method

.method private fire(Landroid/content/Intent;)V
    .locals 2

    const/high16 v0, 0x10000000

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    :try_start_0
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->svc:Landroid/accessibilityservice/AccessibilityService;

    invoke-virtual {v0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->panel:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;

    invoke-virtual {v0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->tabCloseNow()V

    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method private flipDnd()V
    .locals 5

    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->svc:Landroid/accessibilityservice/AccessibilityService;

    const-string v1, "ics_tab"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "dnd"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    xor-int/lit8 v3, v3, 0x1

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-virtual {p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->refresh()V

    return-void
.end method

.method private flipRot()V
    .locals 5

    invoke-direct {p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->writable()Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.action.MANAGE_WRITE_SETTINGS"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "package:com.techno.technoui"

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    invoke-direct {p0, v1}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->fire(Landroid/content/Intent;)V

    return-void

    :cond_0
    :try_start_0
    invoke-direct {p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->cr()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "accelerometer_rotation"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    invoke-virtual {p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->refresh()V

    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method private holo()Landroid/content/Context;
    .locals 3

    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->svc:Landroid/accessibilityservice/AccessibilityService;

    :try_start_0
    new-instance v1, Landroid/view/ContextThemeWrapper;

    const v2, 0x103006b

    invoke-direct {v1, v0, v2}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    move-exception v1

    return-object v0
.end method

.method private launch(Ljava/lang/String;)V
    .locals 2

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->fire(Landroid/content/Intent;)V

    return-void
.end method

.method private mk(ILjava/lang/String;I)Landroid/widget/LinearLayout;
    .locals 8

    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->svc:Landroid/accessibilityservice/AccessibilityService;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v2, 0x41800000    # 16.0f

    invoke-direct {p0, v2}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->dp(F)I

    move-result v2

    invoke-virtual {v0, v1, v1, v2, v1}, Landroid/view/View;->setPadding(IIII)V

    invoke-direct {p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->pressBg()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance v2, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView$Act;

    invoke-direct {v2, p0, p3}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView$Act;-><init>(Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;I)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v2, Landroid/widget/ImageView;

    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->svc:Landroid/accessibilityservice/AccessibilityService;

    invoke-direct {v2, v3}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    sget-object v3, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    const/high16 v3, 0x42800000    # 64.0f

    invoke-direct {p0, v3}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->dp(F)I

    move-result v3

    const/4 v4, -0x1

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->svc:Landroid/accessibilityservice/AccessibilityService;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v3, 0x2

    const/high16 v5, 0x41900000    # 18.0f

    invoke-virtual {v2, v3, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    const/16 v3, 0x13

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v3, v1, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->put(Landroid/view/View;)V

    return-object v0
.end method

.method private pressBg()Landroid/graphics/drawable/Drawable;
    .locals 5

    new-instance v0, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    const v2, 0x33ffffff

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    const/4 v2, 0x1

    new-array v2, v2, [I

    const v3, 0x10100a7

    const/4 v4, 0x0

    aput v3, v2, v4

    invoke-virtual {v0, v2, v1}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method private put(Landroid/view/View;)V
    .locals 5

    const/high16 v0, 0x42800000    # 64.0f

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->dp(F)I

    move-result v0

    const/4 v1, -0x1

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v1, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/view/View;

    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->svc:Landroid/accessibilityservice/AccessibilityService;

    invoke-direct {v2, v3}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v3, 0x33ffffff

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundColor(I)V

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->dp(F)I

    move-result v0

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v1, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private ssid()Ljava/lang/String;
    .locals 5

    const-string v0, "Wi-Fi"

    :try_start_0
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->svc:Landroid/accessibilityservice/AccessibilityService;

    const-string v2, "wifi"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiManager;

    invoke-virtual {v1}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x2

    if-le v2, v3, :cond_0

    const-string v3, "\""

    invoke-virtual {v1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v3, 0x1

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-object v0

    :catch_0
    move-exception v1

    return-object v0
.end method

.method private sw(Landroid/widget/LinearLayout;)Landroid/widget/Switch;
    .locals 4

    new-instance v0, Landroid/widget/Switch;

    invoke-direct {p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->holo()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setClickable(Z)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0x10

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    const/high16 v2, 0x40a00000    # 5.0f

    invoke-direct {p0, v2}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private toggleBg()Landroid/graphics/drawable/Drawable;
    .locals 8

    :try_start_0
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->svc:Landroid/accessibilityservice/AccessibilityService;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "scrubber_primary_holo"

    const-string v2, "drawable"

    const-string v3, "android"

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    const-string v4, "scrubber_track_holo_dark"

    invoke-virtual {v0, v4, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    new-instance v5, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    const/4 v7, 0x0

    const/4 v6, 0x1

    new-array v6, v6, [I

    const v2, 0x10100a0

    aput v2, v6, v7

    invoke-virtual {v5, v6, v1}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    new-array v6, v7, [I

    invoke-virtual {v5, v6, v4}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-object v5

    :catch_0
    move-exception v0

    const/4 v0, 0x0

    return-object v0
.end method

.method private writable()Z
    .locals 2

    const/4 v1, 0x1

    :try_start_0
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->svc:Landroid/accessibilityservice/AccessibilityService;

    invoke-static {v0}, Landroid/provider/Settings$System;->canWrite(Landroid/content/Context;)Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return v1

    :catch_0
    move-exception v0

    const/4 v1, 0x1

    return v1
.end method


# virtual methods
.method public act(I)V
    .locals 4

    if-nez p1, :cond_0

    const-string v0, "android.settings.AIRPLANE_MODE_SETTINGS"

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->launch(Ljava/lang/String;)V

    return-void

    :cond_0
    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    const-string v0, "android.settings.WIFI_SETTINGS"

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->launch(Ljava/lang/String;)V

    return-void

    :cond_1
    const/4 v0, 0x2

    if-ne p1, v0, :cond_2

    invoke-direct {p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->flipRot()V

    return-void

    :cond_2
    const/4 v0, 0x3

    if-ne p1, v0, :cond_3

    invoke-direct {p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->flipDnd()V

    return-void

    :cond_3
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->svc:Landroid/accessibilityservice/AccessibilityService;

    invoke-static {v0}, Lcom/techno/technoui/themes/common/util/SettingsButtonApp;->intent(Landroid/content/Context;)Landroid/content/Intent;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->fire(Landroid/content/Intent;)V

    return-void
.end method

.method public refresh()V
    .locals 8

    :try_start_0
    invoke-direct {p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->cr()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "airplane_mode_on"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    const/4 v3, 0x1

    :cond_0
    iget-object v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->sw1:Landroid/widget/Switch;

    invoke-virtual {v4, v3}, Landroid/widget/CompoundButton;->setChecked(Z)V

    const-string v1, "accelerometer_rotation"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    const/4 v3, 0x1

    :cond_1
    iget-object v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->sw2:Landroid/widget/Switch;

    invoke-virtual {v4, v3}, Landroid/widget/CompoundButton;->setChecked(Z)V

    iget-object v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->svc:Landroid/accessibilityservice/AccessibilityService;

    const-string v5, "ics_tab"

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v6}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    const-string v5, "dnd"

    invoke-interface {v4, v5, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    xor-int/lit8 v4, v4, 0x1

    iget-object v5, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->sw3:Landroid/widget/Switch;

    invoke-virtual {v5, v4}, Landroid/widget/CompoundButton;->setChecked(Z)V

    const-string v1, "screen_brightness"

    const/16 v2, 0x80

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    add-int/lit8 v1, v1, -0xa

    iget-object v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->seek:Landroid/widget/SeekBar;

    invoke-virtual {v4, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    const-string v1, "screen_brightness_mode"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    iget-object v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->auto:Landroid/widget/CheckBox;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    const/4 v3, 0x0

    if-eqz v1, :cond_2

    const/4 v3, 0x1

    :cond_2
    invoke-virtual {v4, v3}, Landroid/widget/CompoundButton;->setChecked(Z)V

    new-instance v5, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView$Chk;

    invoke-direct {v5, p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView$Chk;-><init>(Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;)V

    invoke-virtual {v4, v5}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    invoke-direct {p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->ssid()Ljava/lang/String;

    move-result-object v1

    iget-object v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->wifiTv:Landroid/widget/TextView;

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    return-void
.end method

.method public setAuto(Z)V
    .locals 3

    invoke-direct {p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->writable()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->refresh()V

    return-void

    :cond_0
    :try_start_0
    invoke-direct {p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->cr()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "screen_brightness_mode"

    invoke-static {v0, v1, p1}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    return-void
.end method

.method public setBright(I)V
    .locals 4

    invoke-direct {p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->writable()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-direct {p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->cr()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "screen_brightness_mode"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    add-int/lit8 p1, p1, 0xa

    const-string v1, "screen_brightness"

    invoke-static {v0, v1, p1}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->auto:Landroid/widget/CheckBox;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    invoke-virtual {v0, v1}, Landroid/widget/CompoundButton;->setChecked(Z)V

    new-instance v1, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView$Chk;

    invoke-direct {v1, p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView$Chk;-><init>(Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;)V

    invoke-virtual {v0, v1}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    return-void

    :catch_0
    move-exception v0

    return-void
.end method
