.class public final Lcom/techno/technoui/themes/common/notification/NotifStyle$OptionView;
.super Ljava/lang/Object;
.source "NotifStyle.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/techno/technoui/themes/common/notification/NotifStyle;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "OptionView"
.end annotation


# instance fields
.field final desc:Landroid/widget/TextView;

.field final icon:Landroid/widget/ImageView;

.field final label:Landroid/widget/TextView;

.field final root:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)V
    .locals 10

    .prologue
    const/16 v9, 0x10

    const/4 v8, 0x1

    const/high16 v7, 0x41e00000    # 28.0f

    const/high16 v6, 0x41400000    # 12.0f

    const/4 v5, 0x0

    .line 268
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 269
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$OptionView;->root:Landroid/widget/LinearLayout;

    .line 270
    iget-object v0, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$OptionView;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 271
    iget-object v0, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$OptionView;->root:Landroid/widget/LinearLayout;

    invoke-static {v6}, Lcom/techno/technoui/themes/common/notification/NotifStyle;->dp(F)I

    move-result v1

    invoke-static {v6}, Lcom/techno/technoui/themes/common/notification/NotifStyle;->dp(F)I

    move-result v2

    invoke-static {v6}, Lcom/techno/technoui/themes/common/notification/NotifStyle;->dp(F)I

    move-result v3

    invoke-static {v6}, Lcom/techno/technoui/themes/common/notification/NotifStyle;->dp(F)I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 272
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 273
    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 274
    new-instance v1, Landroid/widget/ImageView;

    invoke-direct {v1, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$OptionView;->icon:Landroid/widget/ImageView;

    .line 275
    iget-object v1, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$OptionView;->icon:Landroid/widget/ImageView;

    invoke-virtual {v1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 276
    iget-object v1, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$OptionView;->icon:Landroid/widget/ImageView;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v7}, Lcom/techno/technoui/themes/common/notification/NotifStyle;->dp(F)I

    move-result v3

    invoke-static {v7}, Lcom/techno/technoui/themes/common/notification/NotifStyle;->dp(F)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 277
    const/4 v1, -0x1

    invoke-static {p1, p3, v9, v1}, Lcom/techno/technoui/themes/common/notification/NotifStyle;->text(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$OptionView;->label:Landroid/widget/TextView;

    .line 278
    iget-object v1, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$OptionView;->label:Landroid/widget/TextView;

    invoke-static {v6}, Lcom/techno/technoui/themes/common/notification/NotifStyle;->dp(F)I

    move-result v2

    invoke-virtual {v1, v2, v5, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 279
    iget-object v1, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$OptionView;->label:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 280
    iget-object v1, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$OptionView;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 281
    const/16 v0, 0xe

    const v1, -0x444445

    invoke-static {p1, p4, v0, v1}, Lcom/techno/technoui/themes/common/notification/NotifStyle;->text(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$OptionView;->desc:Landroid/widget/TextView;

    .line 282
    iget-object v0, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$OptionView;->desc:Landroid/widget/TextView;

    const/high16 v1, 0x40c00000    # 6.0f

    invoke-static {v1}, Lcom/techno/technoui/themes/common/notification/NotifStyle;->dp(F)I

    move-result v1

    invoke-virtual {v0, v5, v1, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 283
    iget-object v0, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$OptionView;->root:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$OptionView;->desc:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 284
    iget-object v0, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$OptionView;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 285
    return-void
.end method


# virtual methods
.method select(Z)V
    .locals 5

    .prologue
    const/4 v2, 0x0

    const/high16 v0, 0x40000000    # 2.0f

    const/high16 v1, 0x3f800000    # 1.0f

    .line 288
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 289
    invoke-static {v0}, Lcom/techno/technoui/themes/common/notification/NotifStyle;->dp(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 290
    if-eqz p1, :cond_0

    :goto_0
    invoke-static {v0}, Lcom/techno/technoui/themes/common/notification/NotifStyle;->dp(F)I

    move-result v4

    if-eqz p1, :cond_1

    const v0, -0xcc4a1b

    :goto_1
    invoke-virtual {v3, v4, v0}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 291
    if-eqz p1, :cond_2

    const v0, 0x3333b5e5

    :goto_2
    invoke-virtual {v3, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 292
    iget-object v0, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$OptionView;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 293
    iget-object v0, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$OptionView;->desc:Landroid/widget/TextView;

    if-eqz p1, :cond_3

    :goto_3
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 294
    iget-object v2, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$OptionView;->label:Landroid/widget/TextView;

    if-eqz p1, :cond_4

    const/4 v0, -0x1

    :goto_4
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 295
    iget-object v0, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$OptionView;->icon:Landroid/widget/ImageView;

    if-eqz p1, :cond_5

    :goto_5
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 296
    return-void

    :cond_0
    move v0, v1

    .line 290
    goto :goto_0

    :cond_1
    const v0, 0x55ffffff    # 3.518437E13f

    goto :goto_1

    :cond_2
    move v0, v2

    .line 291
    goto :goto_2

    .line 293
    :cond_3
    const/16 v2, 0x8

    goto :goto_3

    .line 294
    :cond_4
    const v0, -0x666667

    goto :goto_4

    .line 295
    :cond_5
    const/high16 v1, 0x3f000000    # 0.5f

    goto :goto_5
.end method
