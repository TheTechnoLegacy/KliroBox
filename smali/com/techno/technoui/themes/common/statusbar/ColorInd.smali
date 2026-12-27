.class public Lcom/techno/technoui/themes/common/statusbar/ColorInd;
.super Ljava/lang/Object;


# direct methods
.method public static apply(Landroid/content/Context;Landroid/widget/ImageView;Landroid/widget/ImageView;)V
    .locals 9

    invoke-static {p0}, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "color_ind"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p1}, Landroid/widget/ImageView;->clearColorFilter()V

    invoke-virtual {p2}, Landroid/widget/ImageView;->clearColorFilter()V

    return-void

    :cond_0
    const-string v1, "color_ind_color"

    const v2, -0xcc4500

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    const/high16 v8, 0x437f0000    # 255.0f

    ushr-int/lit8 v2, v1, 0x10

    and-int/lit16 v2, v2, 0xff

    int-to-float v2, v2

    div-float/2addr v2, v8

    ushr-int/lit8 v3, v1, 0x8

    and-int/lit16 v3, v3, 0xff

    int-to-float v3, v3

    div-float/2addr v3, v8

    and-int/lit16 v4, v1, 0xff

    int-to-float v4, v4

    div-float/2addr v4, v8

    const/16 v6, 0x14

    new-array v5, v6, [F

    const v8, 0x0

    mul-float v7, v2, v8

    const/16 v6, 0x0

    aput v7, v5, v6

    const v8, 0x3e8ccccd    # 0.275f

    mul-float v7, v2, v8

    const/16 v6, 0x1

    aput v7, v5, v6

    const v8, 0x3f533333    # 0.825f

    mul-float v7, v2, v8

    const/16 v6, 0x2

    aput v7, v5, v6

    const v8, 0x0

    mul-float v7, v3, v8

    const/16 v6, 0x5

    aput v7, v5, v6

    const v8, 0x3e8ccccd    # 0.275f

    mul-float v7, v3, v8

    const/16 v6, 0x6

    aput v7, v5, v6

    const v8, 0x3f533333    # 0.825f

    mul-float v7, v3, v8

    const/16 v6, 0x7

    aput v7, v5, v6

    const v8, 0x0

    mul-float v7, v4, v8

    const/16 v6, 0xa

    aput v7, v5, v6

    const v8, 0x3e8ccccd    # 0.275f

    mul-float v7, v4, v8

    const/16 v6, 0xb

    aput v7, v5, v6

    const v8, 0x3f533333    # 0.825f

    mul-float v7, v4, v8

    const/16 v6, 0xc

    aput v7, v5, v6

    const/high16 v7, 0x3f800000    # 1.0f

    const/16 v6, 0x12

    aput v7, v5, v6

    new-instance v6, Landroid/graphics/ColorMatrix;

    invoke-direct {v6, v5}, Landroid/graphics/ColorMatrix;-><init>([F)V

    new-instance v7, Landroid/graphics/ColorMatrixColorFilter;

    invoke-direct {v7, v6}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    invoke-virtual {p1, v7}, Landroid/widget/ImageView;->setColorFilter(Landroid/graphics/ColorFilter;)V

    invoke-virtual {p2, v7}, Landroid/widget/ImageView;->setColorFilter(Landroid/graphics/ColorFilter;)V

    return-void
.end method
