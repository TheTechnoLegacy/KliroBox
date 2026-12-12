.class public Lcom/techno/technoui/kk/KkNotificationRow;
.super Landroid/widget/RelativeLayout;
.source "JbNotificationRow.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/techno/technoui/kk/KkNotificationRow$Host;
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

.field private final host:Lcom/techno/technoui/kk/KkNotificationRow$Host;

.field private sbn:Landroid/service/notification/StatusBarNotification;

.field private final service:Landroid/accessibilityservice/AccessibilityService;

.field private final tile:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>(Landroid/accessibilityservice/AccessibilityService;Lcom/techno/technoui/kk/KkNotificationRow$Host;)V
    .locals 9

    .prologue
    const/16 v8, 0xa

    const/4 v7, 0x0

    const/4 v6, -0x1

    const/4 v5, 0x1

    .line 55
    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    .line 56
    iput-object p1, p0, Lcom/techno/technoui/kk/KkNotificationRow;->service:Landroid/accessibilityservice/AccessibilityService;

    .line 57
    iput-object p2, p0, Lcom/techno/technoui/kk/KkNotificationRow;->host:Lcom/techno/technoui/kk/KkNotificationRow$Host;

    .line 58
    invoke-virtual {p1}, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    iput v0, p0, Lcom/techno/technoui/kk/KkNotificationRow;->density:F

    .line 59
    const/high16 v0, 0x42800000    # 64.0f

    iget v1, p0, Lcom/techno/technoui/kk/KkNotificationRow;->density:F

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 61
    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/high16 v2, 0x428c0000    # 70.0f

    iget v3, p0, Lcom/techno/technoui/kk/KkNotificationRow;->density:F

    mul-float/2addr v2, v3

    .line 62
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-direct {v1, v6, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 61
    invoke-virtual {p0, v1}, Lcom/techno/technoui/kk/KkNotificationRow;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 64
    new-instance v1, Landroid/widget/ImageView;

    invoke-direct {v1, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/techno/technoui/kk/KkNotificationRow;->tile:Landroid/widget/ImageView;

    .line 65
    iget-object v1, p0, Lcom/techno/technoui/kk/KkNotificationRow;->tile:Landroid/widget/ImageView;

    const/16 v2, 0x3e9

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setId(I)V

    .line 66
    iget-object v1, p0, Lcom/techno/technoui/kk/KkNotificationRow;->tile:Landroid/widget/ImageView;

    sget-object v2, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 67
    iget-object v1, p0, Lcom/techno/technoui/kk/KkNotificationRow;->tile:Landroid/widget/ImageView;

    invoke-virtual {v1, v7}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 68
    iget-object v1, p0, Lcom/techno/technoui/kk/KkNotificationRow;->tile:Landroid/widget/ImageView;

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

    invoke-direct {p0, v2}, Lcom/techno/technoui/kk/KkNotificationRow;->px(F)I

    move-result v2

    iput v2, v1, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 72
    iget-object v2, p0, Lcom/techno/technoui/kk/KkNotificationRow;->tile:Landroid/widget/ImageView;

    invoke-virtual {p0, v2, v1}, Lcom/techno/technoui/kk/KkNotificationRow;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 74
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/techno/technoui/kk/KkNotificationRow;->content:Landroid/widget/LinearLayout;

    .line 75
    iget-object v1, p0, Lcom/techno/technoui/kk/KkNotificationRow;->content:Landroid/widget/LinearLayout;

    const/16 v2, 0x3ea

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setId(I)V

    .line 76
    iget-object v1, p0, Lcom/techno/technoui/kk/KkNotificationRow;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 77
    iget-object v1, p0, Lcom/techno/technoui/kk/KkNotificationRow;->content:Landroid/widget/LinearLayout;

    const/16 v2, 0x30

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 78
    iget-object v1, p0, Lcom/techno/technoui/kk/KkNotificationRow;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 79
    iget-object v1, p0, Lcom/techno/technoui/kk/KkNotificationRow;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 80
    iget-object v1, p0, Lcom/techno/technoui/kk/KkNotificationRow;->content:Landroid/widget/LinearLayout;

    const/high16 v2, 0x60000

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setDescendantFocusability(I)V

    .line 81
    new-instance v1, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    .line 82
    new-array v2, v5, [I

    const v3, 0x10100a7

    aput v3, v2, v7

    invoke-virtual {p1}, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0203a3

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 83
    new-array v2, v7, [I

    invoke-virtual {p1}, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0203a2

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 84
    invoke-virtual {p1}, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x10e0001

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/StateListDrawable;->setExitFadeDuration(I)V

    .line 85
    iget-object v2, p0, Lcom/techno/technoui/kk/KkNotificationRow;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 86
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v1, v6, v0}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 88
    invoke-virtual {v1, v8}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 89
    .line 90
    const/16 v0, 0xb

    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/high16 v0, 0x40400000    # 3.0f

    invoke-direct {p0, v0}, Lcom/techno/technoui/kk/KkNotificationRow;->px(F)I

    move-result v0

    iput v0, v1, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 91
    iget-object v0, p0, Lcom/techno/technoui/kk/KkNotificationRow;->content:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0, v1}, Lcom/techno/technoui/kk/KkNotificationRow;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 99
    const/high16 v0, 0x42800000    # 64.0f

    invoke-direct {p0, v0}, Lcom/techno/technoui/kk/KkNotificationRow;->px(F)I

    move-result v0

    iget-object v1, p0, Lcom/techno/technoui/kk/KkNotificationRow;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0, v7, v7, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v1, p0, Lcom/techno/technoui/kk/KkNotificationRow;->tile:Landroid/widget/ImageView;

    invoke-virtual {p0, v1}, Lcom/techno/technoui/kk/KkNotificationRow;->bringChildToFront(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/kk/KkNotificationRow;)Landroid/service/notification/StatusBarNotification;
    .locals 1

    .prologue
    .line 35
    iget-object v0, p0, Lcom/techno/technoui/kk/KkNotificationRow;->sbn:Landroid/service/notification/StatusBarNotification;

    return-object v0
.end method

.method static synthetic access$100(Lcom/techno/technoui/kk/KkNotificationRow;)Lcom/techno/technoui/kk/KkNotificationRow$Host;
    .locals 1

    .prologue
    .line 35
    iget-object v0, p0, Lcom/techno/technoui/kk/KkNotificationRow;->host:Lcom/techno/technoui/kk/KkNotificationRow$Host;

    return-object v0
.end method

.method private actionIcon(I)Landroid/graphics/drawable/Drawable;
    .locals 2

    iget-object v0, p0, Lcom/techno/technoui/kk/KkNotificationRow;->sbn:Landroid/service/notification/StatusBarNotification;

    invoke-direct {p0, v0}, Lcom/techno/technoui/kk/KkNotificationRow;->packageContext(Landroid/service/notification/StatusBarNotification;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    return-object v0
.end method

.method private buildActions(Landroid/widget/LinearLayout;Landroid/app/Notification;)V
    .locals 12

    iget-object v0, p2, Landroid/app/Notification;->actions:[Landroid/app/Notification$Action;

    if-eqz v0, :cond_1

    array-length v1, v0

    if-lez v1, :cond_1

    const/high16 v2, -0x3f000000    # -8.0f

    invoke-direct {p0, v2}, Lcom/techno/technoui/kk/KkNotificationRow;->px(F)I

    move-result v2

    new-instance v3, Landroid/view/View;

    iget-object v4, p0, Lcom/techno/technoui/kk/KkNotificationRow;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-direct {v3, v4}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v4, 0x33ffffff

    invoke-virtual {v3, v4}, Landroid/view/View;->setBackgroundColor(I)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v6, 0x1

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput v2, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    iput v2, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {p1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/techno/technoui/kk/KkNotificationRow;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v6, -0x2

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput v2, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    iput v2, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {p1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v1, :cond_1

    aget-object v5, v0, v4

    new-instance v6, Landroid/widget/TextView;

    iget-object v7, p0, Lcom/techno/technoui/kk/KkNotificationRow;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-direct {v6, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object v7, v5, Landroid/app/Notification$Action;->title:Ljava/lang/CharSequence;

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v7, 0x1

    const/high16 v8, 0x41500000    # 13.0f

    invoke-virtual {v6, v7, v8}, Landroid/widget/TextView;->setTextSize(IF)V

    const v7, -0x666667

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v7, 0x1

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v7, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/16 v7, 0x11

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v7, 0x41000000    # 8.0f

    invoke-direct {p0, v7}, Lcom/techno/technoui/kk/KkNotificationRow;->px(F)I

    move-result v7

    const/4 v8, 0x0

    invoke-virtual {v6, v7, v8, v7, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    const/high16 v7, 0x42400000    # 48.0f

    invoke-direct {p0, v7}, Lcom/techno/technoui/kk/KkNotificationRow;->px(F)I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setMinHeight(I)V

    iget v7, v5, Landroid/app/Notification$Action;->icon:I

    if-eqz v7, :cond_0

    :try_start_0
    invoke-direct {p0, v7}, Lcom/techno/technoui/kk/KkNotificationRow;->actionIcon(I)Landroid/graphics/drawable/Drawable;

    move-result-object v7
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_1
    if-eqz v7, :cond_0

    const/4 v8, 0x0

    invoke-virtual {v6, v7, v8, v8, v8}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    const/high16 v7, 0x40800000    # 4.0f

    invoke-direct {p0, v7}, Lcom/techno/technoui/kk/KkNotificationRow;->px(F)I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    :cond_0
    new-instance v7, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v7}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    const/4 v8, 0x1

    new-array v8, v8, [I

    const/4 v9, 0x0

    const v10, 0x10100a7

    aput v10, v8, v9

    new-instance v9, Landroid/graphics/drawable/ColorDrawable;

    const v10, 0x33ffffff

    invoke-direct {v9, v10}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v7, v8, v9}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance v7, Lcom/techno/technoui/kk/KkNotificationRow$2;

    iget-object v8, v5, Landroid/app/Notification$Action;->actionIntent:Landroid/app/PendingIntent;

    invoke-direct {v7, p0, v8}, Lcom/techno/technoui/kk/KkNotificationRow$2;-><init>(Lcom/techno/technoui/kk/KkNotificationRow;Landroid/app/PendingIntent;)V

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, 0x0

    const/4 v9, -0x2

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v7, v8, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    :catch_0
    move-exception v7

    const/4 v7, 0x0

    goto :goto_1

    :cond_1
    return-void
.end method

.method private buildDefaultContent(Landroid/os/Bundle;Landroid/app/Notification;Landroid/graphics/drawable/Drawable;)V
    .locals 8

    .prologue
    .line 172
    const/high16 v0, 0x41000000    # 8.0f

    iget v1, p0, Lcom/techno/technoui/kk/KkNotificationRow;->density:F

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 173
    const/high16 v1, 0x41000000    # 8.0f

    iget v2, p0, Lcom/techno/technoui/kk/KkNotificationRow;->density:F

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 175
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/techno/technoui/kk/KkNotificationRow;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 176
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 177
    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v2, v0, v1, v0, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 178
    iget-object v0, p0, Lcom/techno/technoui/kk/KkNotificationRow;->content:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 182
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/techno/technoui/kk/KkNotificationRow;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 183
    const/4 v0, 0x0

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 184
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v0, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 187
    const-string v0, "android.title"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v0

    .line 188
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_0

    iget-object v0, p2, Landroid/app/Notification;->tickerText:Ljava/lang/CharSequence;

    .line 189
    :cond_0
    const/16 v4, 0x12

    const/4 v5, -0x1

    const/4 v6, 0x1

    invoke-direct {p0, v4, v5, v6}, Lcom/techno/technoui/kk/KkNotificationRow;->text(IIZ)Landroid/widget/TextView;

    move-result-object v4

    .line 190
    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 191
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, 0x0

    const/4 v6, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v0, v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 194
    iget-wide v4, p2, Landroid/app/Notification;->when:J

    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    if-lez v0, :cond_1

    const-string v0, "android.showWhen"

    const/4 v4, 0x1

    invoke-virtual {p1, v0, v4}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 195
    const/16 v0, 0xc

    const v4, -0x666667

    const/4 v5, 0x0

    invoke-direct {p0, v0, v4, v5}, Lcom/techno/technoui/kk/KkNotificationRow;->text(IIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 196
    const/16 v4, 0x11

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 197
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual {v0, v1, v4, v5, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 198
    iget-wide v4, p2, Landroid/app/Notification;->when:J

    invoke-direct {p0, v4, v5}, Lcom/techno/technoui/kk/KkNotificationRow;->timeText(J)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 199
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/4 v6, -0x2

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 201
    const/16 v5, 0x11

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 202
    invoke-virtual {v3, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 206
    :cond_1
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/techno/technoui/kk/KkNotificationRow;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 207
    const/4 v0, 0x0

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 208
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v0, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 211
    const/16 v0, 0xe

    const v4, -0x666667

    const/4 v5, 0x0

    invoke-direct {p0, v0, v4, v5}, Lcom/techno/technoui/kk/KkNotificationRow;->text(IIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 212
    const-string v4, "android.text"

    invoke-virtual {p1, v4}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 213
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, 0x0

    const/4 v6, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v4, v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 215
    const/16 v5, 0x11

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 216
    invoke-virtual {v3, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 218
    const-string v0, "android.infoText"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v0

    .line 219
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_2

    iget v4, p2, Landroid/app/Notification;->number:I

    if-lez v4, :cond_2

    iget v0, p2, Landroid/app/Notification;->number:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    .line 220
    :cond_2
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_3

    .line 221
    const/16 v4, 0xc

    const v5, -0x666667

    const/4 v6, 0x0

    invoke-direct {p0, v4, v5, v6}, Lcom/techno/technoui/kk/KkNotificationRow;->text(IIZ)Landroid/widget/TextView;

    move-result-object v4

    .line 222
    const/16 v5, 0x11

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 223
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual {v4, v1, v5, v6, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 224
    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 225
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/4 v6, -0x2

    invoke-direct {v0, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 229
    :cond_3
    if-eqz p3, :cond_4

    .line 230
    new-instance v0, Landroid/widget/ImageView;

    iget-object v4, p0, Lcom/techno/technoui/kk/KkNotificationRow;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-direct {v0, v4}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 231
    sget-object v4, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 232
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual {v0, v1, v4, v5, v6}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 233
    invoke-virtual {v0, p3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 234
    const v1, 0x3f19999a    # 0.6f

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 235
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x41c00000    # 24.0f

    invoke-direct {p0, v4}, Lcom/techno/technoui/kk/KkNotificationRow;->px(F)I

    move-result v4

    const/high16 v5, 0x41800000    # 16.0f

    invoke-direct {p0, v5}, Lcom/techno/technoui/kk/KkNotificationRow;->px(F)I

    move-result v5

    invoke-direct {v1, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v4, 0x10

    iput v4, v1, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    invoke-virtual {v3, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 240
    :cond_4
    const-string v0, "android.progressMax"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 241
    const-string v1, "android.progressIndeterminate"

    const/4 v3, 0x0

    invoke-virtual {p1, v1, v3}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    .line 242
    if-gtz v0, :cond_5

    if-eqz v1, :cond_7

    .line 243
    :cond_5
    new-instance v3, Landroid/widget/ProgressBar;

    iget-object v4, p0, Lcom/techno/technoui/kk/KkNotificationRow;->service:Landroid/accessibilityservice/AccessibilityService;

    const/4 v5, 0x0

    const v6, 0x1010078

    invoke-direct {v3, v4, v5, v6}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 244
    invoke-virtual {v3, v1}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 245
    if-nez v1, :cond_6

    .line 246
    invoke-virtual {v3, v0}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 247
    const-string v0, "android.progress"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {v3, v0}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 249
    :cond_6
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v4, -0x2

    invoke-direct {v0, v1, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 252
    :cond_7
    invoke-direct {p0, v2, p2}, Lcom/techno/technoui/kk/KkNotificationRow;->buildActions(Landroid/widget/LinearLayout;Landroid/app/Notification;)V

    return-void
.end method

.method private packageContext(Landroid/service/notification/StatusBarNotification;)Landroid/content/Context;
    .locals 3

    .prologue
    .line 273
    :try_start_0
    iget-object v0, p0, Lcom/techno/technoui/kk/KkNotificationRow;->service:Landroid/accessibilityservice/AccessibilityService;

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
    iget-object v0, p0, Lcom/techno/technoui/kk/KkNotificationRow;->service:Landroid/accessibilityservice/AccessibilityService;

    goto :goto_0
.end method

.method private px(F)I
    .locals 1

    iget v0, p0, Lcom/techno/technoui/kk/KkNotificationRow;->density:F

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
    .locals 5

    .prologue
    const/4 v3, 0x1

    .line 255
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/techno/technoui/kk/KkNotificationRow;->service:Landroid/accessibilityservice/AccessibilityService;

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

    const-string v1, "sans-serif-light"

    const/4 v4, 0x0

    invoke-static {v1, v4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 262
    :cond_0
    invoke-static {v0}, Lcom/techno/technoui/Fonts;->apply(Landroid/view/View;)V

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

    iget-object v1, p0, Lcom/techno/technoui/kk/KkNotificationRow;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-static {v1}, Landroid/text/format/DateFormat;->getTimeFormat(Landroid/content/Context;)Ljava/text/DateFormat;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    .line 268
    :goto_0
    return-object v0

    :cond_0
    iget-object v1, p0, Lcom/techno/technoui/kk/KkNotificationRow;->service:Landroid/accessibilityservice/AccessibilityService;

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
    iput-object p1, p0, Lcom/techno/technoui/kk/KkNotificationRow;->sbn:Landroid/service/notification/StatusBarNotification;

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
    invoke-direct {p0, p1}, Lcom/techno/technoui/kk/KkNotificationRow;->packageContext(Landroid/service/notification/StatusBarNotification;)Landroid/content/Context;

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
    invoke-direct {p0, v7, v8}, Lcom/techno/technoui/kk/KkNotificationRow;->smallIcon(Landroid/content/Context;Landroid/app/Notification;)Landroid/graphics/drawable/Drawable;

    move-result-object v7

    .line 132
    if-eqz v3, :cond_5

    .line 133
    if-eqz v4, :cond_4

    iget-object v0, p0, Lcom/techno/technoui/kk/KkNotificationRow;->tile:Landroid/widget/ImageView;

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 141
    :goto_2
    iget-object v0, v8, Landroid/app/Notification;->contentIntent:Landroid/app/PendingIntent;

    if-eqz v0, :cond_8

    .line 142
    new-instance v0, Lcom/techno/technoui/kk/KkNotificationRow$1;

    invoke-direct {v0, p0}, Lcom/techno/technoui/kk/KkNotificationRow$1;-><init>(Lcom/techno/technoui/kk/KkNotificationRow;)V

    .line 148
    :goto_3
    iget-object v4, p0, Lcom/techno/technoui/kk/KkNotificationRow;->tile:Landroid/widget/ImageView;

    .line 149
    iget-object v4, p0, Lcom/techno/technoui/kk/KkNotificationRow;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 150
    .line 151
    iget-object v0, p0, Lcom/techno/technoui/kk/KkNotificationRow;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 154
    iget-object v0, p0, Lcom/techno/technoui/kk/KkNotificationRow;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 155
    iget-object v0, v8, Landroid/app/Notification;->contentView:Landroid/widget/RemoteViews;

    .line 156
    if-eqz v0, :cond_6

    .line 158
    :try_start_0
    iget-object v2, p0, Lcom/techno/technoui/kk/KkNotificationRow;->service:Landroid/accessibilityservice/AccessibilityService;

    iget-object v4, p0, Lcom/techno/technoui/kk/KkNotificationRow;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2, v4}, Landroid/widget/RemoteViews;->apply(Landroid/content/Context;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 159
    if-eqz v0, :cond_6

    .line 160
    iget-object v2, p0, Lcom/techno/technoui/kk/KkNotificationRow;->content:Landroid/widget/LinearLayout;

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
    iget-object v0, p0, Lcom/techno/technoui/kk/KkNotificationRow;->tile:Landroid/widget/ImageView;

    invoke-virtual {v0, v6}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_2

    .line 136
    :cond_5
    iget-object v0, p0, Lcom/techno/technoui/kk/KkNotificationRow;->tile:Landroid/widget/ImageView;

    invoke-virtual {v0, v7}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_2

    .line 163
    :catch_1
    move-exception v0

    .line 164
    iget-object v0, p0, Lcom/techno/technoui/kk/KkNotificationRow;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 167
    :cond_6
    if-eqz v3, :cond_7

    move-object v5, v7

    :cond_7
    invoke-direct {p0, v1, v8, v5}, Lcom/techno/technoui/kk/KkNotificationRow;->buildDefaultContent(Landroid/os/Bundle;Landroid/app/Notification;Landroid/graphics/drawable/Drawable;)V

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
    iget-object v0, p0, Lcom/techno/technoui/kk/KkNotificationRow;->sbn:Landroid/service/notification/StatusBarNotification;

    return-object v0
.end method

.method public isClearable()Z
    .locals 1

    .prologue
    .line 102
    iget-object v0, p0, Lcom/techno/technoui/kk/KkNotificationRow;->sbn:Landroid/service/notification/StatusBarNotification;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/techno/technoui/kk/KkNotificationRow;->sbn:Landroid/service/notification/StatusBarNotification;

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
