.class public Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;
.super Landroid/widget/LinearLayout;
.source "FyNotificationRow.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow$Host;
    }
.end annotation


# instance fields
.field private content:Landroid/widget/FrameLayout;

.field private final density:F

.field private final host:Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow$Host;

.field private sbn:Landroid/service/notification/StatusBarNotification;

.field private final service:Landroid/accessibilityservice/AccessibilityService;


# direct methods
.method public constructor <init>(Landroid/accessibilityservice/AccessibilityService;Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow$Host;)V
    .locals 6

    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;->service:Landroid/accessibilityservice/AccessibilityService;

    iput-object p2, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;->host:Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow$Host;

    invoke-virtual {p1}, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    iput v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;->density:F

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v1, 0x42820000    # 65.0f

    invoke-direct {p0, v1}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;->sp(F)I

    move-result v1

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v2}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;->content:Landroid/widget/FrameLayout;

    const v2, 0x7f020371

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundResource(I)V

    invoke-virtual {v1}, Landroid/view/View;->getPaddingLeft()I

    move-result v2

    invoke-virtual {v1}, Landroid/view/View;->getPaddingTop()I

    move-result v4

    invoke-virtual {v1}, Landroid/view/View;->getPaddingBottom()I

    move-result v5

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-direct {p0, v3}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;->sp(F)I

    move-result v3

    invoke-virtual {v1, v2, v4, v3, v5}, Landroid/view/View;->setPadding(IIII)V

    invoke-virtual {v1, v0}, Landroid/view/View;->setFocusable(Z)V

    invoke-virtual {v1, v0}, Landroid/view/View;->setClickable(Z)V

    const/high16 v2, 0x42800000    # 64.0f

    invoke-direct {p0, v2}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;->sp(F)I

    move-result v2

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v1, v3}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/view/View;

    invoke-direct {v1, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v2, 0x7f020372

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundResource(I)V

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p0, v2}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;->sp(F)I

    move-result v2

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v1, v3}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;)Landroid/service/notification/StatusBarNotification;
    .locals 1

    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;->sbn:Landroid/service/notification/StatusBarNotification;

    return-object v0
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;)Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow$Host;
    .locals 1

    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;->host:Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow$Host;

    return-object v0
.end method

.method private build(Landroid/os/Bundle;Landroid/app/Notification;)V
    .locals 12

    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v2, 0x40a00000    # 5.0f

    invoke-direct {p0, v2}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;->px(F)I

    move-result v2

    const/high16 v3, 0x40e00000    # 7.0f

    invoke-direct {p0, v3}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;->px(F)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v0, v2, v3, v4, v4}, Landroid/view/View;->setPadding(IIII)V

    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/high16 v3, 0x40400000    # 3.0f

    invoke-direct {p0, v3}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;->px(F)I

    move-result v3

    invoke-virtual {v2, v4, v3, v4, v4}, Landroid/view/View;->setPadding(IIII)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v6, -0x2

    invoke-direct {v3, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v3, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;->sbn:Landroid/service/notification/StatusBarNotification;

    invoke-direct {p0, v3}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;->packageContext(Landroid/service/notification/StatusBarNotification;)Landroid/content/Context;

    move-result-object v3

    invoke-direct {p0, v3, p2}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;->smallIcon(Landroid/content/Context;Landroid/app/Notification;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    if-eqz v3, :cond_0

    new-instance v7, Landroid/widget/ImageView;

    iget-object v8, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-direct {v7, v8}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v7, v3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    sget-object v3, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v7, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    const v3, -0xbbbbbc

    sget-object v8, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v7, v3, v8}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    const/high16 v3, 0x41c80000    # 25.0f

    invoke-direct {p0, v3}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;->px(F)I

    move-result v3

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_0
    const-string v3, "android.title"

    invoke-virtual {p1, v3}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_1

    iget-object v3, p2, Landroid/app/Notification;->tickerText:Ljava/lang/CharSequence;

    :cond_1
    const/4 v7, 0x0

    const/4 v8, 0x0

    const/high16 v9, 0x41900000    # 18.0f

    const/4 v10, 0x1

    invoke-direct {p0, v7, v8, v9, v10}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;->tv(IIFZ)Landroid/widget/TextView;

    move-result-object v7

    invoke-virtual {v7, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v3, 0x40800000    # 4.0f

    invoke-direct {p0, v3}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;->px(F)I

    move-result v3

    invoke-virtual {v7, v3, v4, v4, v4}, Landroid/view/View;->setPadding(IIII)V

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v8, v4, v6, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v7, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-direct {v2, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v9, 0x41600000    # 14.0f

    const/4 v10, 0x0

    invoke-direct {p0, v4, v4, v9, v10}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;->tv(IIFZ)Landroid/widget/TextView;

    move-result-object v7

    const-string v8, "android.text"

    invoke-virtual {p1, v8}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v7, v3, v4, v4, v4}, Landroid/view/View;->setPadding(IIII)V

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v8, v4, v6, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-wide v7, p2, Landroid/app/Notification;->when:J

    const-wide/16 v10, 0x0

    cmp-long v3, v7, v10

    if-lez v3, :cond_2

    const-string v3, "android.showWhen"

    invoke-virtual {p1, v3, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_2

    const/high16 v9, 0x41600000    # 14.0f

    const/4 v3, 0x0

    invoke-direct {p0, v3, v3, v9, v3}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;->tv(IIFZ)Landroid/widget/TextView;

    move-result-object v3

    const/4 v9, 0x0

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/4 v9, 0x1

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setSingleLine(Z)V

    invoke-direct {p0, v7, v8}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;->timeText(J)Ljava/lang/CharSequence;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v7, 0x40800000    # 4.0f

    invoke-direct {p0, v7}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;->px(F)I

    move-result v8

    const/high16 v7, 0x40a00000    # 5.0f

    invoke-direct {p0, v7}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;->px(F)I

    move-result v7

    invoke-virtual {v3, v4, v4, v7, v4}, Landroid/view/View;->setPadding(IIII)V

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v2, v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_2
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;->content:Landroid/widget/FrameLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v0, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private packageContext(Landroid/service/notification/StatusBarNotification;)Landroid/content/Context;
    .locals 3

    .prologue
    :try_start_0
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/accessibilityservice/AccessibilityService;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    :goto_0
    return-object v0

    :catch_0
    move-exception v0

    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;->service:Landroid/accessibilityservice/AccessibilityService;

    goto :goto_0
.end method

.method private px(F)I
    .locals 1

    iget v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;->density:F

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method private smallIcon(Landroid/content/Context;Landroid/app/Notification;)Landroid/graphics/drawable/Drawable;
    .locals 3

    .prologue
    const/4 v1, 0x0

    iget v0, p2, Landroid/app/Notification;->icon:I

    if-nez v0, :cond_1

    move-object v0, v1

    :cond_0
    :goto_0
    return-object v0

    :cond_1
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget v2, p2, Landroid/app/Notification;->icon:I

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iget v2, p2, Landroid/app/Notification;->iconLevel:I

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/Drawable;->setLevel(I)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    move-object v0, v1

    goto :goto_0
.end method

.method private sp(F)I
    .locals 3

    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-virtual {v0}, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x2

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method private timeText(J)Ljava/lang/CharSequence;
    .locals 3

    .prologue
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0, p1, p2}, Ljava/util/Date;-><init>(J)V

    invoke-static {p1, p2}, Landroid/text/format/DateUtils;->isToday(J)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-static {v1}, Landroid/text/format/DateFormat;->getTimeFormat(Landroid/content/Context;)Ljava/text/DateFormat;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-static {v1}, Landroid/text/format/DateFormat;->getDateFormat(Landroid/content/Context;)Ljava/text/DateFormat;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method private tv(IIFZ)Landroid/widget/TextView;
    .locals 4

    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x2

    invoke-virtual {v0, v1, p3}, Landroid/widget/TextView;->setTextSize(IF)V

    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v2, Landroid/text/TextUtils$TruncateAt;->MARQUEE:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setHorizontalFadingEdgeEnabled(Z)V

    if-eqz p4, :cond_0

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    :cond_0
    invoke-static {v0}, Lcom/techno/technoui/settings/customfont/Fonts;->apply(Landroid/view/View;)V

    return-object v0
.end method


# virtual methods
.method public bind(Landroid/service/notification/StatusBarNotification;)V
    .locals 6

    iput-object p1, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;->sbn:Landroid/service/notification/StatusBarNotification;

    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v0

    iget-object v1, v0, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    if-nez v1, :cond_0

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    :cond_0
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;->content:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->removeAllViews()V

    new-instance v3, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow$1;

    invoke-direct {v3, p0}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow$1;-><init>(Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v3, v0, Landroid/app/Notification;->contentView:Landroid/widget/RemoteViews;

    if-eqz v3, :cond_1

    :try_start_0
    iget-object v4, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-virtual {v3, v4, v2}, Landroid/widget/RemoteViews;->apply(Landroid/content/Context;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_1

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v3

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->removeAllViews()V

    :cond_1
    invoke-direct {p0, v1, v0}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;->build(Landroid/os/Bundle;Landroid/app/Notification;)V

    return-void
.end method

.method public getNotification()Landroid/service/notification/StatusBarNotification;
    .locals 1

    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;->sbn:Landroid/service/notification/StatusBarNotification;

    return-object v0
.end method

.method public isClearable()Z
    .locals 1

    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;->sbn:Landroid/service/notification/StatusBarNotification;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/service/notification/StatusBarNotification;->isClearable()Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
