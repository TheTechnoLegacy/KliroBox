.class public Lcom/techno/technoui/settings/interfaces/ColorIndPreference;
.super Landroid/preference/DialogPreference;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    invoke-direct {p0, p1, p2}, Landroid/preference/DialogPreference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/preference/DialogPreference;->setPositiveButtonText(Ljava/lang/CharSequence;)V

    const-string v0, "Cancel"

    invoke-virtual {p0, v0}, Landroid/preference/DialogPreference;->setNegativeButtonText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private dp(F)I
    .locals 2

    invoke-virtual {p0}, Landroid/preference/Preference;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method


# virtual methods
.method protected onCreateDialogView()Landroid/view/View;
    .locals 12

    invoke-virtual {p0}, Landroid/preference/Preference;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v10, 0x41800000    # 16.0f

    invoke-direct {p0, v10}, Lcom/techno/technoui/settings/interfaces/ColorIndPreference;->dp(F)I

    move-result v2

    invoke-virtual {v1, v2, v2, v2, v2}, Landroid/view/View;->setPadding(IIII)V

    const v2, -0xcc4500

    invoke-virtual {p0, v2}, Landroid/preference/Preference;->getPersistedInt(I)I

    move-result v2

    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const v4, -0xff6623

    const/4 v5, 0x0

    const v6, -0xff6623

    if-ne v2, v6, :cond_0

    const v5, -0xee906a

    :cond_0
    invoke-virtual {v3, v5}, Landroid/view/View;->setBackgroundColor(I)V

    const/high16 v10, 0x40e00000    # 7.0f

    invoke-direct {p0, v10}, Lcom/techno/technoui/settings/interfaces/ColorIndPreference;->dp(F)I

    move-result v5

    invoke-virtual {v3, v5, v5, v5, v5}, Landroid/view/View;->setPadding(IIII)V

    new-instance v6, Landroid/view/View;

    invoke-direct {v6, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    invoke-virtual {v6, v4}, Landroid/view/View;->setBackgroundColor(I)V

    const/high16 v10, 0x42180000    # 38.0f

    invoke-direct {p0, v10}, Lcom/techno/technoui/settings/interfaces/ColorIndPreference;->dp(F)I

    move-result v7

    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v8, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v6, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v6, Lcom/techno/technoui/settings/interfaces/ColorIndPreference$Sw;

    invoke-direct {v6, p0, v4}, Lcom/techno/technoui/settings/interfaces/ColorIndPreference$Sw;-><init>(Lcom/techno/technoui/settings/interfaces/ColorIndPreference;I)V

    invoke-virtual {v3, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/4 v8, 0x0

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v6, v8, v7, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v3, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const v4, -0x8ced

    const/4 v5, 0x0

    const v6, -0x8ced

    if-ne v2, v6, :cond_1

    const v5, -0xee906a

    :cond_1
    invoke-virtual {v3, v5}, Landroid/view/View;->setBackgroundColor(I)V

    const/high16 v10, 0x40e00000    # 7.0f

    invoke-direct {p0, v10}, Lcom/techno/technoui/settings/interfaces/ColorIndPreference;->dp(F)I

    move-result v5

    invoke-virtual {v3, v5, v5, v5, v5}, Landroid/view/View;->setPadding(IIII)V

    new-instance v6, Landroid/view/View;

    invoke-direct {v6, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    invoke-virtual {v6, v4}, Landroid/view/View;->setBackgroundColor(I)V

    const/high16 v10, 0x42180000    # 38.0f

    invoke-direct {p0, v10}, Lcom/techno/technoui/settings/interfaces/ColorIndPreference;->dp(F)I

    move-result v7

    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v8, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v6, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v6, Lcom/techno/technoui/settings/interfaces/ColorIndPreference$Sw;

    invoke-direct {v6, p0, v4}, Lcom/techno/technoui/settings/interfaces/ColorIndPreference$Sw;-><init>(Lcom/techno/technoui/settings/interfaces/ColorIndPreference;I)V

    invoke-virtual {v3, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/4 v8, 0x0

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v6, v8, v7, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v3, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const v4, -0xcc4500

    const/4 v5, 0x0

    const v6, -0xcc4500

    if-ne v2, v6, :cond_2

    const v5, -0xee906a

    :cond_2
    invoke-virtual {v3, v5}, Landroid/view/View;->setBackgroundColor(I)V

    const/high16 v10, 0x40e00000    # 7.0f

    invoke-direct {p0, v10}, Lcom/techno/technoui/settings/interfaces/ColorIndPreference;->dp(F)I

    move-result v5

    invoke-virtual {v3, v5, v5, v5, v5}, Landroid/view/View;->setPadding(IIII)V

    new-instance v6, Landroid/view/View;

    invoke-direct {v6, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    invoke-virtual {v6, v4}, Landroid/view/View;->setBackgroundColor(I)V

    const/high16 v10, 0x42180000    # 38.0f

    invoke-direct {p0, v10}, Lcom/techno/technoui/settings/interfaces/ColorIndPreference;->dp(F)I

    move-result v7

    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v8, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v6, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v6, Lcom/techno/technoui/settings/interfaces/ColorIndPreference$Sw;

    invoke-direct {v6, p0, v4}, Lcom/techno/technoui/settings/interfaces/ColorIndPreference$Sw;-><init>(Lcom/techno/technoui/settings/interfaces/ColorIndPreference;I)V

    invoke-virtual {v3, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/4 v8, 0x0

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v6, v8, v7, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v3, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const v4, -0x8ea301

    const/4 v5, 0x0

    const v6, -0x8ea301

    if-ne v2, v6, :cond_3

    const v5, -0xee906a

    :cond_3
    invoke-virtual {v3, v5}, Landroid/view/View;->setBackgroundColor(I)V

    const/high16 v10, 0x40e00000    # 7.0f

    invoke-direct {p0, v10}, Lcom/techno/technoui/settings/interfaces/ColorIndPreference;->dp(F)I

    move-result v5

    invoke-virtual {v3, v5, v5, v5, v5}, Landroid/view/View;->setPadding(IIII)V

    new-instance v6, Landroid/view/View;

    invoke-direct {v6, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    invoke-virtual {v6, v4}, Landroid/view/View;->setBackgroundColor(I)V

    const/high16 v10, 0x42180000    # 38.0f

    invoke-direct {p0, v10}, Lcom/techno/technoui/settings/interfaces/ColorIndPreference;->dp(F)I

    move-result v7

    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v8, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v6, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v6, Lcom/techno/technoui/settings/interfaces/ColorIndPreference$Sw;

    invoke-direct {v6, p0, v4}, Lcom/techno/technoui/settings/interfaces/ColorIndPreference$Sw;-><init>(Lcom/techno/technoui/settings/interfaces/ColorIndPreference;I)V

    invoke-virtual {v3, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/4 v8, 0x0

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v6, v8, v7, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v3, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v1
.end method

.method public pick(I)V
    .locals 2

    invoke-virtual {p0, p1}, Landroid/preference/Preference;->persistInt(I)Z

    invoke-virtual {p0}, Landroid/preference/DialogPreference;->getDialog()Landroid/app/Dialog;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_0
    return-void
.end method
