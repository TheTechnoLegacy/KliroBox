.class public final Lcom/techno/technoui/themes/common/lowbattery/LowBattery;
.super Landroid/content/BroadcastReceiver;


# static fields
.field static inst:Lcom/techno/technoui/themes/common/lowbattery/LowBattery;


# instance fields
.field final d:F

.field level:I

.field lvl:Landroid/widget/TextView;

.field phoneL:Landroid/telephony/PhoneStateListener;

.field plug:I

.field root:Landroid/widget/FrameLayout;

.field showOnEnd:Z

.field status:I

.field final svc:Landroid/accessibilityservice/AccessibilityService;

.field final wm:Landroid/view/WindowManager;


# direct methods
.method constructor <init>(Landroid/accessibilityservice/AccessibilityService;)V
    .locals 2

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    iput-object p1, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->svc:Landroid/accessibilityservice/AccessibilityService;

    const-string v0, "window"

    invoke-virtual {p1, v0}, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->wm:Landroid/view/WindowManager;

    invoke-virtual {p1}, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    iput v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->d:F

    const/16 v0, 0x64

    iput v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->level:I

    const/4 v0, 0x1

    iput v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->status:I

    const/4 v0, 0x0

    iput v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->plug:I

    return-void
.end method

.method public static start(Landroid/accessibilityservice/AccessibilityService;)V
    .locals 3

    invoke-static {}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->stop()V

    :try_start_0
    new-instance v0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;

    invoke-direct {v0, p0}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;-><init>(Landroid/accessibilityservice/AccessibilityService;)V

    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const-string v2, "android.intent.action.BATTERY_LOW"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v2, "android.intent.action.BATTERY_OKAY"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    sput-object v0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->inst:Lcom/techno/technoui/themes/common/lowbattery/LowBattery;

    invoke-virtual {p0, v0, v1}, Landroid/accessibilityservice/AccessibilityService;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    const-string v1, "phone"

    invoke-virtual {p0, v1}, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/TelephonyManager;

    new-instance v2, Lcom/techno/technoui/themes/common/lowbattery/LowBattery$P;

    invoke-direct {v2, v0}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery$P;-><init>(Lcom/techno/technoui/themes/common/lowbattery/LowBattery;)V

    iput-object v2, v0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->phoneL:Landroid/telephony/PhoneStateListener;

    const/16 v0, 0x20

    invoke-virtual {v1, v2, v0}, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v0

    goto :goto_0
.end method

.method public static stop()V
    .locals 4

    sget-object v0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->inst:Lcom/techno/technoui/themes/common/lowbattery/LowBattery;

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    sput-object v1, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->inst:Lcom/techno/technoui/themes/common/lowbattery/LowBattery;

    :try_start_0
    iget-object v1, v0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->svc:Landroid/accessibilityservice/AccessibilityService;

    invoke-virtual {v1, v0}, Landroid/accessibilityservice/AccessibilityService;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    :try_start_1
    iget-object v1, v0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->phoneL:Landroid/telephony/PhoneStateListener;

    if-eqz v1, :cond_0

    iget-object v2, v0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->svc:Landroid/accessibilityservice/AccessibilityService;

    const-string v3, "phone"

    invoke-virtual {v2, v3}, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/telephony/TelephonyManager;

    const/4 v3, 0x0

    invoke-virtual {v2, v1, v3}, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    :cond_0
    :goto_1
    invoke-virtual {v0}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->dismiss()V

    :cond_1
    return-void

    :catch_0
    move-exception v1

    goto :goto_0

    :catch_1
    move-exception v1

    goto :goto_1
.end method

.method public static test()Z
    .locals 2

    sget-object v0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->inst:Lcom/techno/technoui/themes/common/lowbattery/LowBattery;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    const/16 v1, 0xe

    iput v1, v0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->level:I

    invoke-virtual {v0}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->show()V

    const/4 v1, 0x1

    sput-boolean v1, Lcom/techno/technoui/themes/common/lowbattery/LbSound;->force:Z

    invoke-virtual {v0}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->sound()V

    const/4 v1, 0x0

    sput-boolean v1, Lcom/techno/technoui/themes/common/lowbattery/LbSound;->force:Z

    const/4 v0, 0x1

    return v0
.end method


# virtual methods
.method btn(Ljava/lang/String;I)Landroid/widget/TextView;
    .locals 4

    const/high16 v0, 0x41600000    # 14.0f

    const/4 v1, -0x1

    invoke-virtual {p0, v0, v1}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->tv(FI)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMaxLines(I)V

    const/high16 v1, 0x42400000    # 48.0f

    invoke-virtual {p0, v1}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->dp(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMinHeight(I)V

    const/high16 v1, 0x40800000    # 4.0f

    invoke-virtual {p0, v1}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->dp(F)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    const v1, 0x7f020333

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setClickable(Z)V

    new-instance v1, Lcom/techno/technoui/themes/common/lowbattery/LowBattery$C;

    invoke-direct {v1, p0, p2}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery$C;-><init>(Lcom/techno/technoui/themes/common/lowbattery/LowBattery;I)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x0

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v2, 0x3f800000    # 1.0f

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method bucket(I)I
    .locals 2

    const/16 v0, 0x14

    if-lt p1, v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/16 v0, 0xf

    if-lt p1, v0, :cond_1

    const/4 v0, 0x0

    return v0

    :cond_1
    const/4 v0, 0x4

    if-gt p1, v0, :cond_2

    const/4 v0, -0x2

    return v0

    :cond_2
    const/4 v0, -0x1

    return v0
.end method

.method build()V
    .locals 1

    iget-object v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->svc:Landroid/accessibilityservice/AccessibilityService;

    invoke-static {p0}, Lcom/techno/technoui/themes/common/lowbattery/LbHeads;->custom(Lcom/techno/technoui/themes/common/lowbattery/LowBattery;)Z

    move-result v0

    if-eqz v0, :cond_n51

    return-void

    :cond_n51
    invoke-virtual {p0}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->isGb()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->buildGb()V

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->is3x()Z

    move-result v0

    if-eqz v0, :cond_h

    invoke-virtual {p0}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->build3()V

    return-void

    :cond_h
    invoke-virtual {p0}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->build4()V

    return-void
.end method

.method build4()V
    .locals 14

    iget-object v13, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->svc:Landroid/accessibilityservice/AccessibilityService;

    invoke-virtual {v13}, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;

    move-result-object v12

    new-instance v0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery$V;

    invoke-direct {v0, v13, p0}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery$V;-><init>(Landroid/content/Context;Lcom/techno/technoui/themes/common/lowbattery/LowBattery;)V

    const v1, -0x67000000

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    new-instance v1, Lcom/techno/technoui/themes/common/lowbattery/LowBattery$C;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery$C;-><init>(Lcom/techno/technoui/themes/common/lowbattery/LowBattery;I)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iput-object v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->root:Landroid/widget/FrameLayout;

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v13}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v2, 0x7f02031a

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setClickable(Z)V

    invoke-virtual {v12}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v4, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v5, v3, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v6, v4

    const v7, 0x3f733333    # 0.95f

    if-lt v4, v5, :cond_0

    const v7, 0x3f266666    # 0.65f

    :cond_0
    mul-float/2addr v6, v7

    float-to-int v6, v6

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x2

    const/16 v5, 0x11

    invoke-direct {v3, v6, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v13}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v6, 0x41000000    # 8.0f

    invoke-virtual {p0, v6}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->dp(F)I

    move-result v6

    const/4 v7, 0x0

    invoke-virtual {v3, v6, v7, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v13}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v6, 0x0

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v6, 0x13

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v6, 0x42800000    # 64.0f

    invoke-virtual {p0, v6}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->dp(F)I

    move-result v6

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v8, 0x41800000    # 16.0f

    invoke-virtual {p0, v8}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->dp(F)I

    move-result v8

    invoke-virtual {v6, v8, v7, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v2, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v6, Landroid/widget/ImageView;

    invoke-direct {v6, v13}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const v8, 0x7f020347

    invoke-virtual {v6, v8}, Landroid/widget/ImageView;->setImageResource(I)V

    const/high16 v8, 0x41000000    # 8.0f

    invoke-virtual {p0, v8}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->dp(F)I

    move-result v8

    invoke-virtual {v6, v7, v7, v8, v7}, Landroid/widget/ImageView;->setPadding(IIII)V

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v6, 0x41b00000    # 22.0f

    const v8, -0xcc4a1b

    invoke-virtual {p0, v6, v8}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->tv(FI)Landroid/widget/TextView;

    move-result-object v6

    const-string v8, "Connect charger"

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v8, 0x1

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setMaxLines(I)V

    sget-object v8, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/view/View;

    invoke-direct {v3, v13}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v6, -0xcc4a1b

    invoke-virtual {v3, v6}, Landroid/view/View;->setBackgroundColor(I)V

    const/high16 v6, 0x40000000    # 2.0f

    invoke-virtual {p0, v6}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->dp(F)I

    move-result v6

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, v13}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/high16 v6, 0x42800000    # 64.0f

    invoke-virtual {p0, v6}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->dp(F)I

    move-result v6

    invoke-virtual {v3, v6}, Landroid/widget/FrameLayout;->setMinimumHeight(I)V

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v13}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v8, 0x1

    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v8, 0x11

    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v8, 0x41800000    # 16.0f

    invoke-virtual {p0, v8}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->dp(F)I

    move-result v8

    invoke-virtual {v6, v8, v8, v8, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v9, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v9, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v6, v9}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v9, 0x41900000    # 18.0f

    invoke-virtual {p0, v9, v4}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->tv(FI)Landroid/widget/TextView;

    move-result-object v10

    const-string v11, "The battery is getting low."

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0, v9, v4}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->tv(FI)Landroid/widget/TextView;

    move-result-object v10

    invoke-virtual {p0}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->levelText()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v10, v7, v7, v7, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    iput-object v10, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->lvl:Landroid/widget/TextView;

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v10, Landroid/widget/ImageView;

    invoke-direct {v10, v13}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const v11, 0x7f020348

    invoke-virtual {v10, v11}, Landroid/widget/ImageView;->setImageResource(I)V

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const v6, 0x7f020349

    invoke-virtual {v12, v6}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v13}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v8, 0x1

    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setDividerDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setShowDividers(I)V

    const/high16 v9, 0x42400000    # 48.0f

    invoke-virtual {p0, v9}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->dp(F)I

    move-result v9

    invoke-virtual {v3, v9}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v13}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v9, 0x0

    invoke-virtual {v10, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v10, v6}, Landroid/widget/LinearLayout;->setDividerDrawable(Landroid/graphics/drawable/Drawable;)V

    const/4 v9, 0x2

    invoke-virtual {v10, v9}, Landroid/widget/LinearLayout;->setShowDividers(I)V

    invoke-virtual {v10, v8}, Landroid/widget/LinearLayout;->setMeasureWithLargestChildEnabled(Z)V

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v11, "Battery use"

    invoke-virtual {p0, v11, v8}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->btn(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v11, "OK"

    invoke-virtual {p0, v11, v7}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->btn(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method build3()V
    .locals 14

    iget-object v13, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->svc:Landroid/accessibilityservice/AccessibilityService;

    invoke-virtual {v13}, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;

    move-result-object v12

    new-instance v0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery$V;

    invoke-direct {v0, v13, p0}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery$V;-><init>(Landroid/content/Context;Lcom/techno/technoui/themes/common/lowbattery/LowBattery;)V

    const v1, -0x67000000

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    new-instance v1, Lcom/techno/technoui/themes/common/lowbattery/LowBattery$C;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery$C;-><init>(Lcom/techno/technoui/themes/common/lowbattery/LowBattery;I)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iput-object v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->root:Landroid/widget/FrameLayout;

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v13}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v2, 0x7f02031a

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setClickable(Z)V

    invoke-virtual {v12}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v4, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v5, v3, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v6, v4

    const v7, 0x3f733333    # 0.95f

    if-lt v4, v5, :cond_0

    const v7, 0x3f266666    # 0.65f

    :cond_0
    mul-float/2addr v6, v7

    float-to-int v6, v6

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x2

    const/16 v5, 0x11

    invoke-direct {v3, v6, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v13}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v6, 0x41000000    # 8.0f

    invoke-virtual {p0, v6}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->dp(F)I

    move-result v6

    const/4 v7, 0x0

    invoke-virtual {v3, v6, v7, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v13}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v6, 0x0

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v6, 0x13

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v6, 0x42800000    # 64.0f

    invoke-virtual {p0, v6}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->dp(F)I

    move-result v6

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v8, 0x41800000    # 16.0f

    invoke-virtual {p0, v8}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->dp(F)I

    move-result v8

    invoke-virtual {v6, v8, v7, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v2, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v6, Landroid/widget/ImageView;

    invoke-direct {v6, v13}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const v8, 0x7f020347

    invoke-virtual {v6, v8}, Landroid/widget/ImageView;->setImageResource(I)V

    const/high16 v8, 0x41000000    # 8.0f

    invoke-virtual {p0, v8}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->dp(F)I

    move-result v8

    invoke-virtual {v6, v7, v7, v8, v7}, Landroid/widget/ImageView;->setPadding(IIII)V

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v6, 0x41b00000    # 22.0f

    const v8, -0xcc4a1b

    invoke-virtual {p0, v6, v8}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->tv(FI)Landroid/widget/TextView;

    move-result-object v6

    const-string v8, "Please connect charger"

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v8, 0x1

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setMaxLines(I)V

    sget-object v8, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/view/View;

    invoke-direct {v3, v13}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v6, -0xcc4a1b

    invoke-virtual {v3, v6}, Landroid/view/View;->setBackgroundColor(I)V

    const/high16 v6, 0x40000000    # 2.0f

    invoke-virtual {p0, v6}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->dp(F)I

    move-result v6

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, v13}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/high16 v6, 0x42800000    # 64.0f

    invoke-virtual {p0, v6}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->dp(F)I

    move-result v6

    invoke-virtual {v3, v6}, Landroid/widget/FrameLayout;->setMinimumHeight(I)V

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v13}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v8, 0x1

    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v8, 0x11

    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v8, 0x41800000    # 16.0f

    invoke-virtual {p0, v8}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->dp(F)I

    move-result v8

    const/high16 v9, 0x42000000

    invoke-virtual {p0, v9}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->dp(F)I

    move-result v9

    const/high16 v10, 0x41000000

    invoke-virtual {p0, v10}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->dp(F)I

    move-result v10

    invoke-virtual {v6, v9, v10, v9, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v9, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v9, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v6, v9}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v9, 0x41900000    # 18.0f

    invoke-virtual {p0, v9, v4}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->tv(FI)Landroid/widget/TextView;

    move-result-object v10

    const-string v11, "The battery is getting low."

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v11, 0x41980000

    invoke-virtual {p0, v11}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->dp(F)I

    move-result v11

    invoke-virtual {v10, v11, v7, v7, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0, v9, v4}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->tv(FI)Landroid/widget/TextView;

    move-result-object v10

    invoke-virtual {p0}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->levelText()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v11, 0x41980000

    invoke-virtual {p0, v11}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->dp(F)I

    move-result v11

    const/high16 v8, 0x40a00000

    invoke-virtual {p0, v8}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->dp(F)I

    move-result v8

    invoke-virtual {v10, v11, v7, v7, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    iput-object v10, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->lvl:Landroid/widget/TextView;

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v10, Landroid/widget/ImageView;

    invoke-direct {v10, v13}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const v11, 0x7f020348

    invoke-virtual {v10, v11}, Landroid/widget/ImageView;->setImageResource(I)V

    const/high16 v11, 0x40a00000

    invoke-virtual {p0, v11}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->dp(F)I

    move-result v11

    const/high16 v8, 0x40e00000

    invoke-virtual {p0, v8}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->dp(F)I

    move-result v8

    invoke-virtual {v10, v7, v11, v7, v8}, Landroid/widget/ImageView;->setPadding(IIII)V

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const v6, 0x7f020349

    invoke-virtual {v12, v6}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v13}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v8, 0x1

    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setDividerDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setShowDividers(I)V

    const/high16 v9, 0x42400000    # 48.0f

    invoke-virtual {p0, v9}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->dp(F)I

    move-result v9

    invoke-virtual {v3, v9}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v13}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v9, 0x0

    invoke-virtual {v10, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v10, v6}, Landroid/widget/LinearLayout;->setDividerDrawable(Landroid/graphics/drawable/Drawable;)V

    const/4 v9, 0x2

    invoke-virtual {v10, v9}, Landroid/widget/LinearLayout;->setShowDividers(I)V

    invoke-virtual {v10, v8}, Landroid/widget/LinearLayout;->setMeasureWithLargestChildEnabled(Z)V

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v11, "OK"

    invoke-virtual {p0, v11, v7}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->btn(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v11, "Battery use"

    invoke-virtual {p0, v11, v8}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->btn(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method buildGb()V
    .locals 14

    iget-object v13, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->svc:Landroid/accessibilityservice/AccessibilityService;

    new-instance v0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery$V;

    invoke-direct {v0, v13, p0}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery$V;-><init>(Landroid/content/Context;Lcom/techno/technoui/themes/common/lowbattery/LowBattery;)V

    const v1, -0x80000000

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    iput-object v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->root:Landroid/widget/FrameLayout;

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v13}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setClickable(Z)V

    const/high16 v3, 0x41100000    # 9.0f

    invoke-virtual {p0, v3}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->dp(F)I

    move-result v3

    const/high16 v4, 0x40400000    # 3.0f

    invoke-virtual {p0, v4}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->dp(F)I

    move-result v4

    invoke-virtual {v1, v4, v3, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    invoke-virtual {v13}, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v4, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v5, v3, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v6, v4

    const/high16 v7, 0x3f800000    # 1.0f

    if-lt v4, v5, :cond_0

    const v7, 0x3f266666    # 0.65f

    :cond_0
    mul-float/2addr v6, v7

    float-to-int v6, v6

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x2

    const/16 v5, 0x11

    invoke-direct {v3, v6, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v4, -0x1

    const/4 v5, -0x2

    const/4 v7, 0x0

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v13}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v3, 0x7f02034a

    invoke-virtual {p0, v3}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->rid(I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    const/high16 v3, 0x42580000    # 54.0f

    invoke-virtual {p0, v3}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->dp(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v13}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v6, 0x10

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v8, 0x40c00000    # 6.0f

    invoke-virtual {p0, v8}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->dp(F)I

    move-result v8

    const/high16 v9, 0x41100000    # 9.0f

    invoke-virtual {p0, v9}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->dp(F)I

    move-result v9

    const/high16 v10, 0x41200000    # 10.0f

    invoke-virtual {p0, v10}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->dp(F)I

    move-result v10

    invoke-virtual {v6, v10, v8, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v2, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v6, Landroid/widget/ImageView;

    invoke-direct {v6, v13}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const v9, 0x7f020353

    invoke-virtual {v6, v9}, Landroid/widget/ImageView;->setImageResource(I)V

    invoke-virtual {v6, v7, v8, v10, v7}, Landroid/widget/ImageView;->setPadding(IIII)V

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v11, 0x30

    iput v11, v9, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    invoke-virtual {v3, v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v6, 0x41b00000    # 22.0f

    invoke-virtual {p0, v6, v4}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->tv(FI)Landroid/widget/TextView;

    move-result-object v6

    const-string v9, "Please connect charger"

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v9, 0x1

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setMaxLines(I)V

    sget-object v9, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/ImageView;

    invoke-direct {v3, v13}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const v6, 0x7f020354

    invoke-virtual {p0, v6}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->rid(I)I

    move-result v6

    invoke-virtual {v3, v6}, Landroid/widget/ImageView;->setImageResource(I)V

    sget-object v6, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v3, v6}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-virtual {p0, v6}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->dp(F)I

    move-result v6

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, v13}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const v6, 0x7f02034b

    invoke-virtual {p0, v6}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->rid(I)I

    move-result v6

    invoke-virtual {v3, v6}, Landroid/widget/FrameLayout;->setBackgroundResource(I)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v13}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v9, 0x1

    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v9, 0x11

    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v9, 0x40a00000    # 5.0f

    invoke-virtual {p0, v9}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->dp(F)I

    move-result v9

    invoke-virtual {v6, v7, v9, v7, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v11, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v11, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v6, v11}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v8, 0x41900000    # 18.0f

    const/high16 v11, 0x41980000    # 19.0f

    invoke-virtual {p0, v11}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->dp(F)I

    move-result v11

    invoke-virtual {p0, v8, v4}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->tv(FI)Landroid/widget/TextView;

    move-result-object v9

    const/4 v10, 0x1

    invoke-virtual {v9, v10, v8}, Landroid/widget/TextView;->setTextSize(IF)V

    const-string v10, "The battery is getting low:"

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v9, v11, v7, v7, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0, v8, v4}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->tv(FI)Landroid/widget/TextView;

    move-result-object v9

    const/4 v10, 0x1

    invoke-virtual {v9, v10, v8}, Landroid/widget/TextView;->setTextSize(IF)V

    invoke-virtual {p0}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->gbLevelText()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v10, 0xa

    invoke-virtual {v9, v11, v7, v7, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    iput-object v9, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->lvl:Landroid/widget/TextView;

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v9, Landroid/widget/ImageView;

    invoke-direct {v9, v13}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const v10, 0x7f020355

    invoke-virtual {p0, v10}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->rid(I)I

    move-result v10

    invoke-virtual {v9, v10}, Landroid/widget/ImageView;->setImageResource(I)V

    const/16 v10, 0xa

    const/16 v11, 0xf

    invoke-virtual {v9, v7, v10, v7, v11}, Landroid/widget/ImageView;->setPadding(IIII)V

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v13}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v6, 0x1

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v6, 0x7f02034c

    invoke-virtual {p0, v6}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->rid(I)I

    move-result v6

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    const/high16 v6, 0x42580000    # 54.0f

    invoke-virtual {p0, v6}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->dp(F)I

    move-result v6

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v13}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v9, 0x40800000    # 4.0f

    invoke-virtual {p0, v9}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->dp(F)I

    move-result v9

    const/high16 v10, 0x40000000    # 2.0f

    invoke-virtual {p0, v10}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->dp(F)I

    move-result v10

    invoke-virtual {v6, v10, v9, v10, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/4 v9, 0x1

    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->setMeasureWithLargestChildEnabled(Z)V

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v6, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v10, "OK"

    invoke-virtual {p0, v10, v7}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->gbBtn(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v10

    invoke-virtual {v6, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v10, "Battery use"

    invoke-virtual {p0, v10, v9}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->gbBtn(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v10

    invoke-virtual {v6, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method callState(I)V
    .locals 2

    invoke-virtual {p0}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->isGb()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-nez p1, :cond_3

    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->showOnEnd:Z

    if-eqz v0, :cond_2

    iget v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->plug:I

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->show()V

    invoke-virtual {p0}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->sound()V

    :cond_1
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->showOnEnd:Z

    :cond_2
    return-void

    :cond_3
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->root:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->dismiss()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->showOnEnd:Z

    return-void
.end method

.method dismiss()V
    .locals 3

    invoke-static {}, Lcom/techno/technoui/themes/common/lowbattery/LbHeads;->closeDialog()V

    iget-object v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->root:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->root:Landroid/widget/FrameLayout;

    iput-object v1, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->lvl:Landroid/widget/TextView;

    :try_start_0
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->wm:Landroid/view/WindowManager;

    invoke-interface {v1, v0}, Landroid/view/ViewManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    :goto_0
    return-void

    :catch_0
    move-exception v1

    goto :goto_0
.end method

.method dp(F)I
    .locals 1

    iget v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->d:F

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method gbBtn(Ljava/lang/String;I)Landroid/widget/TextView;
    .locals 4

    const/high16 v0, 0x41600000    # 14.0f

    const v1, -0x1000000

    invoke-virtual {p0, v0, v1}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->tv(FI)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMaxLines(I)V

    const v1, 0x7f020352

    invoke-virtual {p0, v1}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->rid(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setClickable(Z)V

    new-instance v1, Lcom/techno/technoui/themes/common/lowbattery/LowBattery$C;

    invoke-direct {v1, p0, p2}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery$C;-><init>(Lcom/techno/technoui/themes/common/lowbattery/LowBattery;I)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x0

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v2, 0x3f800000    # 1.0f

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method gbLevelText()Ljava/lang/String;
    .locals 4

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    iget v2, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->level:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v1

    const-string v1, "%d%% or less remaining."

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method gbReceive(Landroid/content/Intent;)V
    .locals 4

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.intent.action.BATTERY_CHANGED"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v1, "level"

    const/4 v2, -0x1

    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->level:I

    const-string v1, "plugged"

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->plug:I

    iget v1, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->level:I

    iget v2, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->plug:I

    invoke-static {v1, v2}, Lcom/techno/technoui/themes/common/lowbattery/LbSound;->step(II)I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_s1

    invoke-virtual {p0}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->show()V

    invoke-virtual {p0}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->sound()V

    return-void

    :cond_s1
    const/4 v2, 0x2

    if-ne v1, v2, :cond_s2

    invoke-virtual {p0}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->dismiss()V

    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->showOnEnd:Z

    :cond_s2
    return-void

    :cond_0
    const-string v1, "android.intent.action.BATTERY_LOW"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    return-void

    :cond_1
    const-string v1, "android.intent.action.BATTERY_OKAY"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {p0}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->dismiss()V

    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->showOnEnd:Z

    :cond_2
    return-void
.end method

.method isFy()Z
    .locals 3

    iget-object v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->svc:Landroid/accessibilityservice/AccessibilityService;

    invoke-static {v0}, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-static {v0}, Lcom/techno/technoui/themes/common/lowbattery/LbHeads;->style(Landroid/content/SharedPreferences;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "android_10_22"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method is3x()Z
    .locals 3

    iget-object v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->svc:Landroid/accessibilityservice/AccessibilityService;

    invoke-static {v0}, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-static {v0}, Lcom/techno/technoui/themes/common/lowbattery/LbHeads;->style(Landroid/content/SharedPreferences;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "android_3x"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method isGb()Z
    .locals 3

    iget-object v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->svc:Landroid/accessibilityservice/AccessibilityService;

    invoke-static {v0}, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-static {v0}, Lcom/techno/technoui/themes/common/lowbattery/LbHeads;->style(Landroid/content/SharedPreferences;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->styleGb(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method levelText()Ljava/lang/String;
    .locals 4

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    iget v2, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->level:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v1

    const-string v1, "%d%% remaining"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 9

    iget-object v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->svc:Landroid/accessibilityservice/AccessibilityService;

    invoke-static {v0}, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "use_low_battery"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p0}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->dismiss()V

    return-void

    :cond_0
    invoke-static {v0}, Lcom/techno/technoui/themes/common/lowbattery/LbHeads;->style(Landroid/content/SharedPreferences;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->styleGb(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p0, p2}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->gbReceive(Landroid/content/Intent;)V

    return-void

    :cond_1
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    const-string v2, "android.intent.action.BATTERY_CHANGED"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return-void

    :cond_2
    iget v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->level:I

    const-string v1, "level"

    const/16 v2, 0x64

    invoke-virtual {p2, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->level:I

    const-string v1, "status"

    const/4 v2, 0x1

    invoke-virtual {p2, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->status:I

    iget v3, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->plug:I

    const-string v1, "plugged"

    invoke-virtual {p2, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v4

    iput v4, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->plug:I

    invoke-virtual {p0, v0}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->bucket(I)I

    move-result v5

    iget v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->level:I

    invoke-virtual {p0, v0}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->bucket(I)I

    move-result v6

    if-nez v4, :cond_7

    if-lt v6, v5, :cond_3

    if-eqz v3, :cond_5

    :cond_3
    iget v7, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->status:I

    const/4 v8, 0x1

    if-eq v7, v8, :cond_5

    if-gez v6, :cond_5

    invoke-virtual {p0}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->show()V

    if-ne v6, v5, :cond_4

    if-eqz v3, :cond_8

    :cond_4
    invoke-virtual {p0}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->sound()V

    goto :goto_0

    :cond_5
    if-le v6, v5, :cond_6

    if-lez v6, :cond_6

    invoke-virtual {p0}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->dismiss()V

    goto :goto_0

    :cond_6
    iget-object v7, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->root:Landroid/widget/FrameLayout;

    if-eqz v7, :cond_8

    invoke-virtual {p0}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->show()V

    goto :goto_0

    :cond_7
    invoke-virtual {p0}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->dismiss()V

    :cond_8
    :goto_0
    return-void
.end method

.method params()Landroid/view/WindowManager$LayoutParams;
    .locals 7

    new-instance v1, Landroid/view/WindowManager$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x1

    const/16 v4, 0x7f0

    const/16 v5, 0x300

    const/4 v6, -0x3

    invoke-direct/range {v1 .. v6}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    const v0, 0x1030002

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->windowAnimations:I

    iget-object v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->svc:Landroid/accessibilityservice/AccessibilityService;

    invoke-static {v1, v0}, Lcom/techno/technoui/themes/common/lowbattery/LbHeads;->fix(Landroid/view/WindowManager$LayoutParams;Landroid/content/Context;)V
    return-object v1
.end method

.method rid(I)I
    .locals 2

    invoke-virtual {p0}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->isFy()Z

    move-result v0

    if-nez v0, :cond_0

    return p1

    :cond_0
    const v0, 0x7f02034a

    if-ne p1, v0, :cond_1

    const v0, 0x7f020356

    return v0

    :cond_1
    const v0, 0x7f02034b

    if-ne p1, v0, :cond_2

    const v0, 0x7f020357

    return v0

    :cond_2
    const v0, 0x7f02034c

    if-ne p1, v0, :cond_3

    const v0, 0x7f020358

    return v0

    :cond_3
    const v0, 0x7f020352

    if-ne p1, v0, :cond_4

    const v0, 0x7f02035e

    return v0

    :cond_4
    const v0, 0x7f020354

    if-ne p1, v0, :cond_5

    const v0, 0x7f02035f

    return v0

    :cond_5
    const v0, 0x7f020355

    if-ne p1, v0, :cond_6

    const v0, 0x7f020360

    return v0

    :cond_6
    return p1
.end method

.method show()V
    .locals 4

    iget-object v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->root:Landroid/widget/FrameLayout;

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->build()V

    :try_start_0
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->root:Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->params()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/view/ViewManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->root:Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->lvl:Landroid/widget/TextView;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->lvl:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->levelText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method sound()V
    .locals 5

    iget-object v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->svc:Landroid/accessibilityservice/AccessibilityService;

    invoke-static {v0}, Lcom/techno/technoui/themes/common/lowbattery/LbSound;->play(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :goto_0

    :try_start_0
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->svc:Landroid/accessibilityservice/AccessibilityService;

    invoke-virtual {v0}, Landroid/accessibilityservice/AccessibilityService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "power_sounds_enabled"

    const/4 v3, 0x1

    invoke-static {v1, v2, v3}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2

    if-ne v2, v3, :cond_0

    const-string v2, "low_battery_sound"

    invoke-static {v1, v2}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    const-string v3, "file://"

    invoke-virtual {v3, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/media/RingtoneManager;->getRingtone(Landroid/content/Context;Landroid/net/Uri;)Landroid/media/Ringtone;

    move-result-object v4

    if-eqz v4, :cond_0

    const/4 v3, 0x1

    invoke-virtual {v4, v3}, Landroid/media/Ringtone;->setStreamType(I)V

    invoke-virtual {v4}, Landroid/media/Ringtone;->play()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method styleGb(Ljava/lang/String;)Z
    .locals 2

    const-string v0, "android_23"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v0, "android_10_22"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    return v1

    :cond_0
    const/4 v1, 0x1

    return v1
.end method

.method tv(FI)Landroid/widget/TextView;
    .locals 3

    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->svc:Landroid/accessibilityservice/AccessibilityService;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x2

    invoke-virtual {v0, v2, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    return-object v0
.end method

.method usage()V
    .locals 3

    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.POWER_USAGE_SUMMARY"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const v1, 0x58800000    # 1.1258999E15f

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    iget-object v1, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->svc:Landroid/accessibilityservice/AccessibilityService;

    invoke-virtual {v1, v0}, Landroid/accessibilityservice/AccessibilityService;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    invoke-virtual {p0}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->dismiss()V

    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method
