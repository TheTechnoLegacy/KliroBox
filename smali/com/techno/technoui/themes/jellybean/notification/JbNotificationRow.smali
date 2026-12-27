.class public Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;
.super Landroid/widget/RelativeLayout;
.source "JbNotificationRow.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow$Host;
    }
.end annotation


# static fields
.field private static final COLOR_DIVIDER:I = -0xf6f6f7

.field private static final COLOR_PRIMARY:I = -0x1

.field private static final COLOR_ROW:I = -0xeeeeef

.field private static final COLOR_ROW_PRESSED:I = -0xbababb

.field private static final COLOR_SECONDARY:I = -0x666667


# instance fields
.field private anim:Landroid/animation/ObjectAnimator;

.field private animTarget:I

.field private bigH:I

.field private bigView:Landroid/view/View;

.field private bodyStyled:Z

.field private final content:Landroid/widget/LinearLayout;

.field private curH:I

.field private final density:F

.field private expanded:Z

.field private final host:Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow$Host;

.field private maxH:I

.field private sbn:Landroid/service/notification/StatusBarNotification;

.field private final service:Landroid/accessibilityservice/AccessibilityService;

.field private smallH:I

.field private final tile:Landroid/widget/ImageView;

.field private userExpanded:Z

.field private userLocked:Z


# direct methods
.method public constructor <init>(Landroid/accessibilityservice/AccessibilityService;Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow$Host;)V
    .locals 9

    .prologue
    const/16 v8, 0xa

    const/4 v7, 0x0

    const/4 v6, -0x1

    const/4 v5, 0x1

    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->service:Landroid/accessibilityservice/AccessibilityService;

    iput-object p2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->host:Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow$Host;

    invoke-virtual {p1}, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->density:F

    const/high16 v0, 0x42800000    # 64.0f

    iget v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->density:F

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->smallH:I

    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->curH:I

    const/high16 v2, 0x43800000    # 256.0f

    iget v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->density:F

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    iput v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->maxH:I

    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v6, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v1}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v2, 0x428c0000    # 70.0f

    iget v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->density:F

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->setMinimumHeight(I)V

    new-instance v1, Landroid/widget/ImageView;

    invoke-direct {v1, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->tile:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->tile:Landroid/widget/ImageView;

    const/16 v2, 0x3e9

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setId(I)V

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->tile:Landroid/widget/ImageView;

    sget-object v2, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->tile:Landroid/widget/ImageView;

    invoke-virtual {v1, v5}, Landroid/widget/ImageView;->setClickable(Z)V

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->tile:Landroid/widget/ImageView;

    const v2, 0x3333b5e5

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v1, v0, v0}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v8}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/16 v2, 0x9

    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/high16 v2, 0x40400000    # 3.0f

    invoke-direct {p0, v2}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->px(F)I

    move-result v2

    iput v2, v1, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->tile:Landroid/widget/ImageView;

    invoke-virtual {p0, v2, v1}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->content:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->content:Landroid/widget/LinearLayout;

    const/16 v2, 0x3ea

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setId(I)V

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->content:Landroid/widget/LinearLayout;

    const/16 v2, 0x30

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setClickable(Z)V

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->content:Landroid/widget/LinearLayout;

    const/high16 v2, 0x60000

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setDescendantFocusability(I)V

    new-instance v1, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    new-array v2, v5, [I

    const v3, 0x10100a7

    aput v3, v2, v7

    new-instance v3, Landroid/graphics/drawable/ColorDrawable;

    const v4, -0xbababb

    invoke-direct {v3, v4}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v1, v2, v3}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    new-array v2, v7, [I

    new-instance v3, Landroid/graphics/drawable/ColorDrawable;

    const v4, -0xeeeeef

    invoke-direct {v3, v4}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v1, v2, v3}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    invoke-virtual {p1}, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x10e0001

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/StateListDrawable;->setExitFadeDuration(I)V

    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v1, v6, v0}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v8}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->tile:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getId()I

    move-result v0

    invoke-virtual {v1, v5, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    const/16 v0, 0xb

    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/high16 v0, 0x40400000    # 3.0f

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->px(F)I

    move-result v0

    iput v0, v1, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    iput v0, v1, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->content:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0, v1}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;)Landroid/service/notification/StatusBarNotification;
    .locals 1

    .prologue
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->sbn:Landroid/service/notification/StatusBarNotification;

    return-object v0
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;)Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow$Host;
    .locals 1

    .prologue
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->host:Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow$Host;

    return-object v0
.end method

.method private actionIcon(I)Landroid/graphics/drawable/Drawable;
    .locals 2

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->sbn:Landroid/service/notification/StatusBarNotification;

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->packageContext(Landroid/service/notification/StatusBarNotification;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    return-object v0
.end method

.method private applyHeight()V
    .locals 6

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    iget v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->curH:I

    iput v2, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->smallH:I

    const/4 v4, 0x0

    if-le v2, v3, :cond_0

    const/4 v4, 0x1

    :cond_0
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v3

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v3, :cond_4

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->bigView:Landroid/view/View;

    if-ne v2, v1, :cond_2

    if-eqz v4, :cond_1

    const/4 v1, 0x0

    goto :goto_1

    :cond_1
    const/16 v1, 0x8

    goto :goto_1

    :cond_2
    if-eqz v4, :cond_3

    const/16 v1, 0x8

    goto :goto_1

    :cond_3
    const/4 v1, 0x0

    :goto_1
    invoke-virtual {v2, v1}, Landroid/view/View;->setVisibility(I)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_4
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->bigView:Landroid/view/View;

    if-eqz v1, :cond_done

    iget v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->curH:I

    iget v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->smallH:I

    sub-int/2addr v2, v3

    iget v4, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->bigH:I

    sub-int/2addr v4, v3

    const/high16 v5, 0x3f800000

    if-lez v2, :cond_set

    if-lez v4, :cond_set

    int-to-float v2, v2

    int-to-float v4, v4

    div-float/2addr v2, v4

    const/high16 v3, 0x40200000

    mul-float/2addr v2, v3

    const/high16 v3, 0x3f000000

    add-float/2addr v2, v3

    invoke-static {v2, v5}, Ljava/lang/Math;->min(FF)F

    move-result v5

    :cond_set
    invoke-virtual {v1, v5}, Landroid/view/View;->setAlpha(F)V

    :cond_done
    return-void
.end method

.method private buildActions(Landroid/widget/LinearLayout;Landroid/app/Notification;)V
    .locals 12

    iget-object v0, p2, Landroid/app/Notification;->actions:[Landroid/app/Notification$Action;

    if-eqz v0, :cond_1

    array-length v1, v0

    if-lez v1, :cond_1

    const/high16 v2, -0x3f000000    # -8.0f

    invoke-direct {p0, v2}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->px(F)I

    move-result v2

    new-instance v3, Landroid/view/View;

    iget-object v4, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->service:Landroid/accessibilityservice/AccessibilityService;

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

    iget-object v4, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->service:Landroid/accessibilityservice/AccessibilityService;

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

    if-eqz v4, :nodiv

    new-instance v6, Landroid/view/View;

    iget-object v7, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-direct {v6, v7}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v7, 0x33ffffff

    invoke-virtual {v6, v7}, Landroid/view/View;->setBackgroundColor(I)V

    const/high16 v8, 0x3f800000

    invoke-direct {p0, v8}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->px(F)I

    move-result v8

    const/4 v9, -0x1

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v8, 0x41000000

    invoke-direct {p0, v8}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->px(F)I

    move-result v8

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v3, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :nodiv

    new-instance v6, Landroid/widget/TextView;

    iget-object v7, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->service:Landroid/accessibilityservice/AccessibilityService;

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

    invoke-direct {p0, v7}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->px(F)I

    move-result v7

    const/4 v8, 0x0

    invoke-virtual {v6, v7, v8, v7, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    const/high16 v7, 0x42400000    # 48.0f

    invoke-direct {p0, v7}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->px(F)I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setMinHeight(I)V

    iget v7, v5, Landroid/app/Notification$Action;->icon:I

    if-eqz v7, :cond_0

    :try_start_0
    invoke-direct {p0, v7}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->actionIcon(I)Landroid/graphics/drawable/Drawable;

    move-result-object v7
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_1
    if-eqz v7, :cond_0

    const/4 v8, 0x0

    invoke-virtual {v6, v7, v8, v8, v8}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    const/high16 v7, 0x40800000    # 4.0f

    invoke-direct {p0, v7}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->px(F)I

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

    new-instance v7, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow$2;

    iget-object v8, v5, Landroid/app/Notification$Action;->actionIntent:Landroid/app/PendingIntent;

    invoke-direct {v7, p0, v8}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow$2;-><init>(Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;Landroid/app/PendingIntent;)V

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

.method private buildBig(Landroid/os/Bundle;Landroid/app/Notification;Landroid/graphics/drawable/Drawable;)V
    .locals 4

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->bigView:Landroid/view/View;

    iput-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->bodyStyled:Z

    const-string v1, "android.bigText"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "android.textLines"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getCharSequenceArray(Ljava/lang/String;)[Ljava/lang/CharSequence;

    move-result-object v1

    if-eqz v1, :cond_0

    array-length v1, v1

    if-gtz v1, :cond_1

    :cond_0
    const-string v1, "android.picture"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    instance-of v1, v1, Landroid/graphics/Bitmap;

    if-nez v1, :cond_1

    iget-object v1, p2, Landroid/app/Notification;->actions:[Landroid/app/Notification$Action;

    if-eqz v1, :cond_2

    array-length v1, v1

    if-lez v1, :cond_2

    :cond_1
    const/4 v1, 0x1

    invoke-direct {p0, p1, p2, p3, v1}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->buildDefaultContent(Landroid/os/Bundle;Landroid/app/Notification;Landroid/graphics/drawable/Drawable;Z)V

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    iput-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->bigView:Landroid/view/View;

    :cond_2
    return-void
.end method

.method private buildBody(Landroid/widget/LinearLayout;Landroid/os/Bundle;Landroid/app/Notification;)V
    .locals 9

    const/4 v8, 0x1

    const-string v0, "android.bigText"

    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    iput-boolean v8, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->bodyStyled:Z

    const/16 v1, 0xe

    const v2, -0x666667

    const/4 v3, 0x0

    invoke-direct {p0, v1, v2, v3}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->text(IIZ)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setMaxLines(I)V

    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x41200000    # 10.0f

    invoke-direct {p0, v3}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->px(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {p1, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_1

    :cond_0
    const-string v0, "android.textLines"

    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getCharSequenceArray(Ljava/lang/String;)[Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_3

    array-length v1, v0

    if-lez v1, :cond_3

    iput-boolean v8, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->bodyStyled:Z

    const/4 v2, 0x0

    const/4 v3, 0x5

    if-le v1, v3, :cond_1

    move v1, v3

    :cond_1
    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v4, v0, v2

    const/16 v5, 0xe

    const v6, -0x666667

    const/4 v7, 0x0

    invoke-direct {p0, v5, v6, v7}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->text(IIZ)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    const/4 v7, -0x2

    invoke-direct {v4, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    new-instance v4, Landroid/view/View;

    iget-object v5, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-direct {v4, v5}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    const/high16 v7, 0x41000000    # 8.0f

    invoke-direct {p0, v7}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->px(F)I

    move-result v7

    invoke-direct {v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_3
    :goto_1
    const-string v0, "android.picture"

    invoke-virtual {p2, v0}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Landroid/graphics/Bitmap;

    if-eqz v1, :cond_4

    iput-boolean v8, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->bodyStyled:Z

    check-cast v0, Landroid/graphics/Bitmap;

    new-instance v1, Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-direct {v1, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    sget-object v2, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/high16 v4, 0x43000000    # 128.0f

    invoke-direct {p0, v4}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->px(F)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x41000000    # 8.0f

    invoke-direct {p0, v3}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->px(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {p1, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_4
    return-void
.end method

.method private buildDefaultContent(Landroid/os/Bundle;Landroid/app/Notification;Landroid/graphics/drawable/Drawable;Z)V
    .locals 8

    .prologue
    const/high16 v0, 0x41000000    # 8.0f

    iget v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->density:F

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/high16 v1, 0x41000000    # 8.0f

    iget v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->density:F

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v2, v0, v1, v0, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->content:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v0, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v0, "android.title"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_0

    iget-object v0, p2, Landroid/app/Notification;->tickerText:Ljava/lang/CharSequence;

    :cond_0
    if-eqz p4, :cond_1

    const-string v4, "android.title.big"

    invoke-virtual {p1, v4}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_1

    move-object v0, v4

    :cond_1
    const/16 v4, 0x12

    const/4 v5, -0x1

    const/4 v6, 0x1

    invoke-direct {p0, v4, v5, v6}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->text(IIZ)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, 0x0

    const/4 v6, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v0, v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-wide v4, p2, Landroid/app/Notification;->when:J

    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    if-lez v0, :cond_2

    const-string v0, "android.showWhen"

    const/4 v4, 0x1

    invoke-virtual {p1, v0, v4}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_2

    const/16 v0, 0xc

    const v4, -0x666667

    const/4 v5, 0x0

    invoke-direct {p0, v0, v4, v5}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->text(IIZ)Landroid/widget/TextView;

    move-result-object v0

    const/16 v4, 0x11

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual {v0, v1, v4, v5, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-wide v4, p2, Landroid/app/Notification;->when:J

    invoke-direct {p0, v4, v5}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->timeText(J)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/4 v6, -0x2

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v5, 0x11

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    invoke-virtual {v3, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_2
    if-eqz p4, :cond_3

    invoke-direct {p0, v2, p1, p2}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->buildBody(Landroid/widget/LinearLayout;Landroid/os/Bundle;Landroid/app/Notification;)V

    :cond_3
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v0, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v0, 0xe

    const v4, -0x666667

    const/4 v5, 0x0

    invoke-direct {p0, v0, v4, v5}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->text(IIZ)Landroid/widget/TextView;

    move-result-object v0

    const-string v4, "android.text"

    invoke-virtual {p1, v4}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v4

    if-eqz p4, :cond_4

    iget-boolean v5, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->bodyStyled:Z

    if-eqz v5, :cond_4

    const-string v4, "android.summaryText"

    invoke-virtual {p1, v4}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v4

    :cond_4
    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz p4, :cond_5

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_5

    iget-boolean v5, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->bodyStyled:Z

    if-eqz v5, :cond_5

    const/16 v5, 0x8

    invoke-virtual {v0, v5}, Landroid/view/View;->setVisibility(I)V

    :cond_5
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, 0x0

    const/4 v6, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v4, v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v5, 0x11

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    invoke-virtual {v3, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v0, "android.infoText"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_6

    iget v4, p2, Landroid/app/Notification;->number:I

    if-lez v4, :cond_6

    iget v0, p2, Landroid/app/Notification;->number:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    :cond_6
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_7

    const/16 v4, 0xc

    const v5, -0x666667

    const/4 v6, 0x0

    invoke-direct {p0, v4, v5, v6}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->text(IIZ)Landroid/widget/TextView;

    move-result-object v4

    const/16 v5, 0x11

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual {v4, v1, v5, v6, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/4 v6, -0x2

    invoke-direct {v0, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_7
    if-eqz p3, :cond_8

    new-instance v0, Landroid/widget/ImageView;

    iget-object v4, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-direct {v0, v4}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    sget-object v4, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual {v0, v1, v4, v5, v6}, Landroid/widget/ImageView;->setPadding(IIII)V

    invoke-virtual {v0, p3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    const v1, 0x3f19999a    # 0.6f

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setAlpha(F)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x41c00000    # 24.0f

    invoke-direct {p0, v4}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->px(F)I

    move-result v4

    const/high16 v5, 0x41800000    # 16.0f

    invoke-direct {p0, v5}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->px(F)I

    move-result v5

    invoke-direct {v1, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v4, 0x10

    iput v4, v1, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    invoke-virtual {v3, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_8
    const-string v0, "android.progressMax"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    const-string v1, "android.progressIndeterminate"

    const/4 v3, 0x0

    invoke-virtual {p1, v1, v3}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-gtz v0, :cond_9

    if-eqz v1, :cond_b

    :cond_9
    new-instance v3, Landroid/widget/ProgressBar;

    iget-object v4, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->service:Landroid/accessibilityservice/AccessibilityService;

    const/4 v5, 0x0

    const v6, 0x1010078

    invoke-direct {v3, v4, v5, v6}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    invoke-virtual {v3, v1}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    if-nez v1, :cond_a

    invoke-virtual {v3, v0}, Landroid/widget/ProgressBar;->setMax(I)V

    const-string v0, "android.progress"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {v3, v0}, Landroid/widget/ProgressBar;->setProgress(I)V

    :cond_a
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v4, -0x2

    invoke-direct {v0, v1, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_b
    if-eqz p4, :cond_c

    invoke-direct {p0, v2, p2}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->buildActions(Landroid/widget/LinearLayout;Landroid/app/Notification;)V

    :cond_c
    return-void
.end method

.method private measureBig(I)V
    .locals 4

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->bigView:Landroid/view/View;

    if-eqz v0, :cond_2

    iget v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->smallH:I

    sub-int v1, p1, v1

    if-lez v1, :cond_2

    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {v1, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    const/4 v2, 0x0

    invoke-static {v2, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/view/View;->measure(II)V

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    iget v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->smallH:I

    if-ge v1, v2, :cond_0

    move v1, v2

    :cond_0
    iget v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->maxH:I

    if-le v1, v2, :cond_1

    move v1, v2

    :cond_1
    iput v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->bigH:I

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    if-eqz v2, :cond_2

    iput v1, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    :cond_2
    return-void
.end method

.method private packageContext(Landroid/service/notification/StatusBarNotification;)Landroid/content/Context;
    .locals 3

    .prologue
    :try_start_0
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->service:Landroid/accessibilityservice/AccessibilityService;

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

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->service:Landroid/accessibilityservice/AccessibilityService;

    goto :goto_0
.end method

.method private px(F)I
    .locals 1

    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->density:F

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

.method private text(IIZ)Landroid/widget/TextView;
    .locals 5

    .prologue
    const/4 v3, 0x1

    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    int-to-float v2, p1

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v1, Landroid/text/TextUtils$TruncateAt;->MARQUEE:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setHorizontalFadingEdgeEnabled(Z)V

    if-eqz p3, :cond_0

    const-string v1, "sans-serif-light"

    const/4 v4, 0x0

    invoke-static {v1, v4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    :cond_0
    invoke-static {v0}, Lcom/techno/technoui/settings/customfont/Fonts;->apply(Landroid/view/View;)V

    return-object v0
.end method

.method private timeText(J)Ljava/lang/CharSequence;
    .locals 3

    .prologue
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0, p1, p2}, Ljava/util/Date;-><init>(J)V

    invoke-static {p1, p2}, Landroid/text/format/DateUtils;->isToday(J)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-static {v1}, Landroid/text/format/DateFormat;->getTimeFormat(Landroid/content/Context;)Ljava/text/DateFormat;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-static {v1}, Landroid/text/format/DateFormat;->getDateFormat(Landroid/content/Context;)Ljava/text/DateFormat;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method


# virtual methods
.method public animateTo(I)V
    .locals 5

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->anim:Landroid/animation/ObjectAnimator;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/Animator;->cancel()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->anim:Landroid/animation/ObjectAnimator;

    :cond_0
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->curH:I

    if-eq v0, p1, :cond_1

    iput p1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->animTarget:I

    const-string v1, "contentHeight"

    const/4 v2, 0x1

    new-array v2, v2, [I

    const/4 v3, 0x0

    aput p1, v2, v3

    invoke-static {p0, v1, v2}, Landroid/animation/ObjectAnimator;->ofInt(Ljava/lang/Object;Ljava/lang/String;[I)Landroid/animation/ObjectAnimator;

    move-result-object v0

    const-wide/16 v3, 0xfa

    invoke-virtual {v0, v3, v4}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->anim:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    :cond_1
    return-void
.end method

.method public beginPinch()V
    .locals 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->userLocked:Z

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->anim:Landroid/animation/ObjectAnimator;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/Animator;->cancel()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->anim:Landroid/animation/ObjectAnimator;

    :cond_0
    return-void
.end method

.method public bind(Landroid/service/notification/StatusBarNotification;)V
    .locals 9

    .prologue
    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v2, 0x1

    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->sbn:Landroid/service/notification/StatusBarNotification;

    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v8

    iget-object v0, v8, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    if-eqz v0, :cond_1

    iget-object v0, v8, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    move-object v1, v0

    :goto_0
    invoke-direct {p0, p1}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->packageContext(Landroid/service/notification/StatusBarNotification;)Landroid/content/Context;

    move-result-object v7

    const-string v0, "android.largeIcon"

    invoke-virtual {v1, v0}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    iget-object v0, v8, Landroid/app/Notification;->largeIcon:Landroid/graphics/Bitmap;

    :cond_0
    instance-of v4, v0, Landroid/graphics/Bitmap;

    if-eqz v4, :cond_2

    check-cast v0, Landroid/graphics/Bitmap;

    move-object v4, v0

    move-object v6, v5

    move v3, v2

    :goto_1
    invoke-direct {p0, v7, v8}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->smallIcon(Landroid/content/Context;Landroid/app/Notification;)Landroid/graphics/drawable/Drawable;

    move-result-object v7

    if-eqz v3, :cond_5

    if-eqz v4, :cond_4

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->tile:Landroid/widget/ImageView;

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :goto_2
    iget-object v0, v8, Landroid/app/Notification;->contentIntent:Landroid/app/PendingIntent;

    if-eqz v0, :cond_9

    new-instance v0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow$1;

    invoke-direct {v0, p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow$1;-><init>(Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;)V

    :goto_3
    iget-object v4, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->tile:Landroid/widget/ImageView;

    invoke-virtual {v4, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v4, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->tile:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setClickable(Z)V

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setClickable(Z)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->bigView:Landroid/view/View;

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    iget-object v0, v8, Landroid/app/Notification;->contentView:Landroid/widget/RemoteViews;

    if-eqz v0, :cond_6

    :try_start_0
    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->service:Landroid/accessibilityservice/AccessibilityService;

    iget-object v4, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2, v4}, Landroid/widget/RemoteViews;->apply(Landroid/content/Context;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_6

    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1

    :goto_4
    return-void

    :cond_1
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    move-object v1, v0

    goto :goto_0

    :cond_2
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x17

    if-lt v4, v6, :cond_a

    instance-of v4, v0, Landroid/graphics/drawable/Icon;

    if-eqz v4, :cond_a

    :try_start_1
    check-cast v0, Landroid/graphics/drawable/Icon;

    invoke-virtual {v0, v7}, Landroid/graphics/drawable/Icon;->loadDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    move-result-object v6

    if-eqz v6, :cond_3

    move v0, v2

    :goto_5
    move-object v4, v5

    move v3, v0

    goto :goto_1

    :cond_3
    move v0, v3

    goto :goto_5

    :catch_0
    move-exception v0

    move-object v4, v5

    move-object v6, v5

    goto :goto_1

    :cond_4
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->tile:Landroid/widget/ImageView;

    invoke-virtual {v0, v6}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_2

    :cond_5
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->tile:Landroid/widget/ImageView;

    invoke-virtual {v0, v7}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_2

    :catch_1
    move-exception v0

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    :cond_6
    if-eqz v3, :cond_7

    move-object v5, v7

    :cond_7
    const/4 v0, 0x0

    invoke-direct {p0, v1, v8, v5, v0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->buildDefaultContent(Landroid/os/Bundle;Landroid/app/Notification;Landroid/graphics/drawable/Drawable;Z)V

    invoke-direct {p0, v1, v8, v5}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->buildBig(Landroid/os/Bundle;Landroid/app/Notification;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v2, v0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;

    if-eqz v2, :cond_8

    check-cast v0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;

    invoke-virtual {v0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->updateExpansion()V

    :cond_8
    goto :goto_4

    :cond_9
    move-object v0, v5

    goto :goto_3

    :cond_a
    move-object v4, v5

    move-object v6, v5

    goto/16 :goto_1
.end method

.method public endPinch(ZZ)V
    .locals 2

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->userLocked:Z

    iput-boolean p1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->expanded:Z

    iput-boolean p2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->userExpanded:Z

    if-eqz p1, :cond_0

    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->bigH:I

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->smallH:I

    :goto_0
    invoke-virtual {p0, v0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->animateTo(I)V

    invoke-virtual {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->requestLayout()V

    return-void
.end method

.method public getBigHeight()I
    .locals 1

    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->bigH:I

    return v0
.end method

.method public getContentHeight()I
    .locals 1

    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->curH:I

    return v0
.end method

.method public getNotification()Landroid/service/notification/StatusBarNotification;
    .locals 1

    .prologue
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->sbn:Landroid/service/notification/StatusBarNotification;

    return-object v0
.end method

.method public getSmallHeight()I
    .locals 1

    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->smallH:I

    return v0
.end method

.method public isBusy()Z
    .locals 1

    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->userLocked:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->anim:Landroid/animation/ObjectAnimator;

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public isClearable()Z
    .locals 1

    .prologue
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->sbn:Landroid/service/notification/StatusBarNotification;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->sbn:Landroid/service/notification/StatusBarNotification;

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

.method public isExpandable()Z
    .locals 1

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->bigView:Landroid/view/View;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isUserExpanded()Z
    .locals 1

    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->userExpanded:Z

    return v0
.end method

.method public isUserLocked()Z
    .locals 1

    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->userLocked:Z

    return v0
.end method

.method protected onMeasure(II)V
    .locals 3

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->bigView:Landroid/view/View;

    if-eqz v0, :cond_2

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v1

    invoke-direct {p0, v1}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->measureBig(I)V

    iget-boolean v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->userLocked:Z

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->anim:Landroid/animation/ObjectAnimator;

    if-nez v1, :cond_1

    iget-boolean v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->expanded:Z

    if-eqz v1, :cond_0

    iget v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->bigH:I

    iput v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->curH:I

    goto :goto_0

    :cond_0
    iget v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->smallH:I

    iput v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->curH:I

    :cond_1
    :goto_0
    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->applyHeight()V

    :cond_2
    invoke-super {p0, p1, p2}, Landroid/widget/RelativeLayout;->onMeasure(II)V

    return-void
.end method

.method public setContentHeight(I)V
    .locals 1

    iput p1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->curH:I

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->anim:Landroid/animation/ObjectAnimator;

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->animTarget:I

    if-ne v0, p1, :cond_0

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->anim:Landroid/animation/ObjectAnimator;

    :cond_0
    invoke-virtual {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->requestLayout()V

    return-void
.end method

.method public setExpanded(Z)V
    .locals 2

    iput-boolean p1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->expanded:Z

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->bigView:Landroid/view/View;

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->userLocked:Z

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->isShown()Z

    move-result v0

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->bigH:I

    if-lez v0, :cond_1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->smallH:I

    :goto_0
    invoke-virtual {p0, v0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->animateTo(I)V

    :cond_1
    return-void
.end method
