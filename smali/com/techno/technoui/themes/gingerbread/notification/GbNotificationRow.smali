.class public Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;
.super Landroid/widget/RelativeLayout;
.source "JbNotificationRow.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow$Host;
    }
.end annotation


# static fields
.field private static final COLOR_DIVIDER:I = -0xf6f6f7

.field private static final COLOR_PRIMARY:I = -0x1

.field private static final COLOR_ROW:I = -0xeeeeef

.field private static final COLOR_ROW_PRESSED:I = -0xda8c70

.field private static final COLOR_SECONDARY:I = -0x666667


# instance fields
.field private final content:Landroid/widget/LinearLayout;

.field private final density:F

.field private final host:Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow$Host;

.field private sbn:Landroid/service/notification/StatusBarNotification;

.field private final service:Landroid/accessibilityservice/AccessibilityService;

.field private final tile:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>(Landroid/accessibilityservice/AccessibilityService;Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow$Host;)V
    .locals 9

    .prologue
    const/16 v8, 0xa

    const/4 v7, 0x0

    const/4 v6, -0x1

    const/4 v5, 0x1

    .line 55
    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    .line 56
    iput-object p1, p0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->service:Landroid/accessibilityservice/AccessibilityService;

    .line 57
    iput-object p2, p0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->host:Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow$Host;

    .line 58
    invoke-virtual {p1}, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->density:F

    .line 59
    const/high16 v0, 0x42800000    # 64.0f

    iget v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->density:F

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 61
    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/high16 v2, 0x42820000    # 65.0f

    iget v3, p0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->density:F

    mul-float/2addr v2, v3

    .line 62
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-direct {v1, v6, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 61
    invoke-virtual {p0, v1}, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 64
    new-instance v1, Landroid/widget/ImageView;

    invoke-direct {v1, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->tile:Landroid/widget/ImageView;

    .line 65
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->tile:Landroid/widget/ImageView;

    const/16 v2, 0x3e9

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setId(I)V

    .line 66
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->tile:Landroid/widget/ImageView;

    sget-object v2, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 67
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->tile:Landroid/widget/ImageView;

    invoke-virtual {v1, v5}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 68
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->tile:Landroid/widget/ImageView;

    const v2, 0x3333b5e5

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    .line 69
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v1, v0, v0}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 70
    invoke-virtual {v1, v8}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 71
    const/16 v2, 0x9

    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/high16 v2, 0x40400000    # 3.0f

    invoke-direct {p0, v2}, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->px(F)I

    move-result v2

    iput v2, v1, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 72
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->tile:Landroid/widget/ImageView;

    invoke-virtual {p0, v2, v1}, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->tile:Landroid/widget/ImageView;

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 74
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->content:Landroid/widget/LinearLayout;

    .line 75
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->content:Landroid/widget/LinearLayout;

    const/16 v2, 0x3ea

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setId(I)V

    .line 76
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 77
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->content:Landroid/widget/LinearLayout;

    const/16 v2, 0x30

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 78
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 79
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 80
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->content:Landroid/widget/LinearLayout;

    const/high16 v2, 0x60000

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setDescendantFocusability(I)V

    .line 81
    const/high16 v1, 0x40a00000    # 5.0f

    invoke-direct {p0, v1}, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->px(F)I

    move-result v1

    const/high16 v2, 0x40e00000    # 7.0f

    invoke-direct {p0, v2}, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->px(F)I

    move-result v2

    iget-object v3, p0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->content:Landroid/widget/LinearLayout;

    const/4 v4, 0x0

    invoke-virtual {v3, v1, v2, v4, v4}, Landroid/view/View;->setPadding(IIII)V

    new-instance v1, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    .line 82
    new-array v2, v5, [I

    const v3, 0x10100a7

    aput v3, v2, v7

    new-instance v3, Landroid/graphics/drawable/ColorDrawable;

    const v4, -0xda8c70

    invoke-direct {v3, v4}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v1, v2, v3}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 83
    new-array v2, v7, [I

    new-instance v3, Landroid/graphics/drawable/ColorDrawable;

    const v4, -0xeeeeef

    invoke-direct {v3, v4}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v1, v2, v3}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 84
    invoke-virtual {p1}, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x10e0001

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/StateListDrawable;->setExitFadeDuration(I)V

    .line 85
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->content:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x7f0201a1

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 86
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v1, v6, v0}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 88
    invoke-virtual {v1, v8}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 89
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->tile:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getId()I

    move-result v0

    invoke-virtual {v1, v5, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 90
    const/16 v0, 0xb

    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/high16 v0, 0x0

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->px(F)I

    move-result v0

    iput v0, v1, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 91
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->content:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0, v1}, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 99
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v2, -0x303031

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundColor(I)V

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {p0, v3}, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->px(F)I

    move-result v3

    const/4 v4, -0x1

    new-instance v2, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v2, v4, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v4, 0xc

    invoke-virtual {v2, v4}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    invoke-virtual {p0, v1, v2}, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;)Landroid/service/notification/StatusBarNotification;
    .locals 1

    .prologue
    .line 35
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->sbn:Landroid/service/notification/StatusBarNotification;

    return-object v0
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;)Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow$Host;
    .locals 1

    .prologue
    .line 35
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->host:Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow$Host;

    return-object v0
.end method

.method private buildDefaultContent(Landroid/os/Bundle;Landroid/app/Notification;Landroid/graphics/drawable/Drawable;)V
    .locals 11

    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->content:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->service:Landroid/accessibilityservice/AccessibilityService;

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v4, 0x40400000    # 3.0f

    invoke-direct {p0, v4}, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->px(F)I

    move-result v4

    invoke-virtual {v2, v3, v4, v3, v3}, Landroid/view/View;->setPadding(IIII)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    const/4 v7, -0x2

    invoke-direct {v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz p3, :cond_0

    new-instance v5, Landroid/widget/ImageView;

    invoke-direct {v5, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    sget-object v6, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v5, v6}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    invoke-virtual {v5, p3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    const/high16 v6, 0x41c80000    # 25.0f

    invoke-direct {p0, v6}, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->px(F)I

    move-result v6

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v5, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_0
    const-string v5, "android.title"

    invoke-virtual {p1, v5}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_1

    iget-object v5, p2, Landroid/app/Notification;->tickerText:Ljava/lang/CharSequence;

    :cond_1
    const/16 v6, 0x10

    const v7, -0x1000000

    const/4 v8, 0x1

    invoke-direct {p0, v6, v7, v8}, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->text(IIZ)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v7, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/high16 v7, 0x40800000    # 4.0f

    invoke-direct {p0, v7}, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->px(F)I

    move-result v7

    invoke-virtual {v6, v7, v3, v3, v3}, Landroid/view/View;->setPadding(IIII)V

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v7, v3, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v6, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    const/4 v7, -0x2

    invoke-direct {v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v5, 0xe

    const v6, -0x949495

    const/4 v7, 0x0

    invoke-direct {p0, v5, v6, v7}, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->text(IIZ)Landroid/widget/TextView;

    move-result-object v5

    const-string v6, "android.text"

    invoke-virtual {p1, v6}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v6, 0x1

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v6, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/high16 v6, 0x40800000    # 4.0f

    invoke-direct {p0, v6}, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->px(F)I

    move-result v6

    invoke-virtual {v5, v6, v3, v3, v3}, Landroid/view/View;->setPadding(IIII)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v6, v3, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v5, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-wide v5, p2, Landroid/app/Notification;->when:J

    const-wide/16 v7, 0x0

    cmp-long v9, v5, v7

    if-lez v9, :cond_2

    const-string v9, "android.showWhen"

    const/4 v10, 0x1

    invoke-virtual {p1, v9, v10}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v9

    if-eqz v9, :cond_2

    const/16 v9, 0xe

    const v10, -0x949495

    invoke-direct {p0, v9, v10, v3}, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->text(IIZ)Landroid/widget/TextView;

    move-result-object v9

    invoke-direct {p0, v5, v6}, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->timeText(J)Ljava/lang/CharSequence;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v10, 0x1

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/high16 v10, 0x40800000    # 4.0f

    invoke-direct {p0, v10}, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->px(F)I

    move-result v10

    const/high16 v6, 0x40a00000    # 5.0f

    invoke-direct {p0, v6}, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->px(F)I

    move-result v6

    invoke-virtual {v9, v10, v3, v6, v3}, Landroid/view/View;->setPadding(IIII)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    invoke-direct {v6, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v9, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_2
    const-string v5, "android.progressMax"

    invoke-virtual {p1, v5, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v5

    const-string v6, "android.progressIndeterminate"

    invoke-virtual {p1, v6, v3}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    if-gtz v5, :cond_3

    if-eqz v6, :cond_5

    :cond_3
    new-instance v7, Landroid/widget/ProgressBar;

    const/4 v8, 0x0

    const v9, 0x1010078

    invoke-direct {v7, v1, v8, v9}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    invoke-virtual {v7, v6}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    if-nez v6, :cond_4

    invoke-virtual {v7, v5}, Landroid/widget/ProgressBar;->setMax(I)V

    const-string v5, "android.progress"

    invoke-virtual {p1, v5, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v5

    invoke-virtual {v7, v5}, Landroid/widget/ProgressBar;->setProgress(I)V

    :cond_4
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    const/4 v8, -0x2

    invoke-direct {v5, v6, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v7, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_5
    return-void
.end method

.method private packageContext(Landroid/service/notification/StatusBarNotification;)Landroid/content/Context;
    .locals 3

    .prologue
    .line 273
    :try_start_0
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/accessibilityservice/AccessibilityService;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    .line 275
    :goto_0
    return-object v0

    .line 274
    :catch_0
    move-exception v0

    .line 275
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->service:Landroid/accessibilityservice/AccessibilityService;

    goto :goto_0
.end method

.method private px(F)I
    .locals 1

    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->density:F

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method private smallIcon(Landroid/content/Context;Landroid/app/Notification;)Landroid/graphics/drawable/Drawable;
    .locals 3

    .prologue
    const/4 v1, 0x0

    .line 280
    iget v0, p2, Landroid/app/Notification;->icon:I

    if-nez v0, :cond_1

    move-object v0, v1

    .line 289
    :cond_0
    :goto_0
    return-object v0

    .line 282
    :cond_1
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget v2, p2, Landroid/app/Notification;->icon:I

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 283
    if-eqz v0, :cond_0

    .line 284
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 285
    iget v2, p2, Landroid/app/Notification;->iconLevel:I

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/Drawable;->setLevel(I)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 288
    :catch_0
    move-exception v0

    move-object v0, v1

    .line 289
    goto :goto_0
.end method

.method private text(IIZ)Landroid/widget/TextView;
    .locals 4

    .prologue
    const/4 v3, 0x1

    .line 255
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 256
    const/4 v1, 0x1

    int-to-float v2, p1

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 257
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 258
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 259
    sget-object v1, Landroid/text/TextUtils$TruncateAt;->MARQUEE:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 260
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setHorizontalFadingEdgeEnabled(Z)V

    .line 261
    if-eqz p3, :cond_0

    const-string v1, "sans-serif"

    invoke-static {v1, v3}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 262
    :cond_0
    invoke-static {v0}, Lcom/techno/technoui/settings/customfont/Fonts;->apply(Landroid/view/View;)V

    return-object v0
.end method

.method private timeText(J)Ljava/lang/CharSequence;
    .locals 3

    .prologue
    .line 266
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0, p1, p2}, Ljava/util/Date;-><init>(J)V

    .line 267
    invoke-static {p1, p2}, Landroid/text/format/DateUtils;->isToday(J)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-static {v1}, Landroid/text/format/DateFormat;->getTimeFormat(Landroid/content/Context;)Ljava/text/DateFormat;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    .line 268
    :goto_0
    return-object v0

    :cond_0
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-static {v1}, Landroid/text/format/DateFormat;->getDateFormat(Landroid/content/Context;)Ljava/text/DateFormat;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method


# virtual methods
.method public bind(Landroid/service/notification/StatusBarNotification;)V
    .locals 9

    .prologue
    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v2, 0x1

    .line 110
    iput-object p1, p0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->sbn:Landroid/service/notification/StatusBarNotification;

    .line 112
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v8

    .line 113
    iget-object v0, v8, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    if-eqz v0, :cond_1

    iget-object v0, v8, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    move-object v1, v0

    .line 114
    :goto_0
    invoke-direct {p0, p1}, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->packageContext(Landroid/service/notification/StatusBarNotification;)Landroid/content/Context;

    move-result-object v7

    .line 120
    const-string v0, "android.largeIcon"

    invoke-virtual {v1, v0}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 121
    if-nez v0, :cond_0

    iget-object v0, v8, Landroid/app/Notification;->largeIcon:Landroid/graphics/Bitmap;

    .line 122
    :cond_0
    instance-of v4, v0, Landroid/graphics/Bitmap;

    if-eqz v4, :cond_2

    .line 123
    check-cast v0, Landroid/graphics/Bitmap;

    move-object v4, v0

    move-object v6, v5

    move v3, v2

    .line 131
    :goto_1
    invoke-direct {p0, v7, v8}, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->smallIcon(Landroid/content/Context;Landroid/app/Notification;)Landroid/graphics/drawable/Drawable;

    move-result-object v7

    .line 132
    if-eqz v3, :cond_5

    .line 133
    if-eqz v4, :cond_4

    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->tile:Landroid/widget/ImageView;

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 141
    :goto_2
    iget-object v0, v8, Landroid/app/Notification;->contentIntent:Landroid/app/PendingIntent;

    if-eqz v0, :cond_8

    .line 142
    new-instance v0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow$1;

    invoke-direct {v0, p0}, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow$1;-><init>(Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;)V

    .line 148
    :goto_3
    iget-object v4, p0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->tile:Landroid/widget/ImageView;

    invoke-virtual {v4, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 149
    iget-object v4, p0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 150
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->tile:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 151
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 154
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 155
    iget-object v0, v8, Landroid/app/Notification;->contentView:Landroid/widget/RemoteViews;

    .line 156
    if-eqz v0, :cond_6

    .line 158
    :try_start_0
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->service:Landroid/accessibilityservice/AccessibilityService;

    iget-object v4, p0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2, v4}, Landroid/widget/RemoteViews;->apply(Landroid/content/Context;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 159
    if-eqz v0, :cond_6

    .line 160
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1

    .line 168
    :goto_4
    return-void

    .line 113
    :cond_1
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    move-object v1, v0

    goto :goto_0

    .line 125
    :cond_2
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x17

    if-lt v4, v6, :cond_9

    instance-of v4, v0, Landroid/graphics/drawable/Icon;

    if-eqz v4, :cond_9

    .line 127
    :try_start_1
    check-cast v0, Landroid/graphics/drawable/Icon;

    invoke-virtual {v0, v7}, Landroid/graphics/drawable/Icon;->loadDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    move-result-object v6

    .line 128
    if-eqz v6, :cond_3

    move v0, v2

    :goto_5
    move-object v4, v5

    move v3, v0

    .line 129
    goto :goto_1

    :cond_3
    move v0, v3

    .line 128
    goto :goto_5

    .line 129
    :catch_0
    move-exception v0

    move-object v4, v5

    move-object v6, v5

    goto :goto_1

    .line 134
    :cond_4
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->tile:Landroid/widget/ImageView;

    invoke-virtual {v0, v6}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_2

    .line 136
    :cond_5
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->tile:Landroid/widget/ImageView;

    invoke-virtual {v0, v7}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_2

    .line 163
    :catch_1
    move-exception v0

    .line 164
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 167
    :cond_6
    if-eqz v3, :cond_7

    move-object v5, v7

    :cond_7
    invoke-direct {p0, v1, v8, v5}, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->buildDefaultContent(Landroid/os/Bundle;Landroid/app/Notification;Landroid/graphics/drawable/Drawable;)V

    goto :goto_4

    :cond_8
    move-object v0, v5

    goto :goto_3

    :cond_9
    move-object v4, v5

    move-object v6, v5

    goto/16 :goto_1
.end method

.method public getNotification()Landroid/service/notification/StatusBarNotification;
    .locals 1

    .prologue
    .line 106
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->sbn:Landroid/service/notification/StatusBarNotification;

    return-object v0
.end method

.method public isClearable()Z
    .locals 1

    .prologue
    .line 102
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->sbn:Landroid/service/notification/StatusBarNotification;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->sbn:Landroid/service/notification/StatusBarNotification;

    invoke-virtual {v0}, Landroid/service/notification/StatusBarNotification;->isClearable()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
