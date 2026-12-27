.class public final Lcom/techno/technoui/themes/common/systembar/SysBar;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# static fields
.field static ctx:Landroid/content/Context; = null

.field static dim:Z = false

.field static forceOpaque:Z = false

.field static sBar:Landroid/view/View;

.field static sNav:Landroid/view/View;

.field static hidden:Z = true


# instance fields
.field final bar:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/techno/technoui/themes/common/systembar/SysBar;->bar:Landroid/view/View;

    return-void
.end method

.method public static bg(Landroid/view/View;Landroid/content/Context;Z)V
    .locals 4

    invoke-static {p1}, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "system_bar_transparent"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez p2, :cond_nv

    sput-object p0, Lcom/techno/technoui/themes/common/systembar/SysBar;->sBar:Landroid/view/View;

    goto :cond_chk

    :cond_nv
    sput-object p0, Lcom/techno/technoui/themes/common/systembar/SysBar;->sNav:Landroid/view/View;

    :cond_chk
    sget-boolean v1, Lcom/techno/technoui/themes/common/systembar/SysBar;->forceOpaque:Z

    if-eqz v1, :cond_fo

    const/4 v0, 0x0

    :cond_fo
    xor-int/lit8 v1, v0, 0x1

    sput-boolean v1, Lcom/techno/technoui/themes/common/systembar/SysBar;->dim:Z

    if-eqz v0, :cond_1

    const v0, 0x7f0203c6

    if-eqz p2, :cond_0

    const v0, 0x7f0203c7

    :cond_0
    invoke-virtual {p0, v0}, Landroid/view/View;->setBackgroundResource(I)V

    goto :goto_0

    :cond_1
    const/high16 v0, -0x1000000

    invoke-virtual {p0, v0}, Landroid/view/View;->setBackgroundColor(I)V

    :goto_0
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lcom/techno/technoui/themes/common/systembar/SysBar;->ctx:Landroid/content/Context;

    const/4 v3, 0x0

    invoke-static {p1}, Lcom/techno/technoui/themes/common/systembar/SysBar;->nonRoot(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {p1}, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "system_bar_transparent"

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    :cond_2
    invoke-static {v3}, Lcom/techno/technoui/themes/common/systembar/SysBar;->sys(Z)V

    new-instance v0, Lcom/techno/technoui/themes/common/systembar/SysBar;

    invoke-direct {v0, p0}, Lcom/techno/technoui/themes/common/systembar/SysBar;-><init>(Landroid/view/View;)V

    invoke-virtual {p0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    invoke-static {p0}, Lcom/techno/technoui/themes/common/systembar/SysBar;->walk(Landroid/view/View;)V

    return-void
.end method

.method static dimWalk(Landroid/view/View;)V
    .locals 6

    new-instance v0, Landroid/graphics/LightingColorFilter;

    const v1, -0x404041

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Landroid/graphics/LightingColorFilter;-><init>(II)V

    invoke-virtual {p0}, Landroid/view/View;->getAlpha()F

    move-result v1

    const v2, 0x3ecccccd    # 0.4f

    cmpl-float v3, v1, v2

    if-lez v3, :cond_0

    const/high16 v2, 0x3f800000    # 1.0f

    cmpg-float v3, v1, v2

    if-gez v3, :cond_0

    invoke-virtual {p0, v2}, Landroid/view/View;->setAlpha(F)V

    :cond_0
    instance-of v1, p0, Lcom/techno/technoui/themes/keylimepie/statusbar/KkBatteryView;

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getLayerType()I

    move-result v1

    const/4 v2, 0x2

    if-eq v1, v2, :cond_1

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    invoke-virtual {p0, v2, v1}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

    :cond_1
    instance-of v1, p0, Landroid/widget/ImageView;

    if-eqz v1, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    const-string v2, "noTint"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    instance-of v2, p0, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkKeyButton;

    if-nez v2, :cond_2

    move-object v1, p0

    check-cast v1, Landroid/widget/ImageView;

    # KkBatteryView is already dimmed by the layer paint set above (that covers
    # both the PNG and the custom-drawn text mode). Also giving it the ImageView
    # colour filter dimmed it twice (0.75 * 0.75 = ~56%), so it looked darker
    # than every other icon. Clear the filter instead (it may still hold the
    # transparent-mode matrix when toggling live).
    instance-of v2, p0, Lcom/techno/technoui/themes/keylimepie/statusbar/KkBatteryView;

    if-eqz v2, :cond_dim_img

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setColorFilter(Landroid/graphics/ColorFilter;)V

    goto :cond_2

    :cond_dim_img
    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setColorFilter(Landroid/graphics/ColorFilter;)V

    :cond_2
    instance-of v1, p0, Landroid/widget/TextView;

    if-eqz v1, :cond_3

    move-object v1, p0

    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    :cond_3
    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_4

    check-cast p0, Landroid/view/ViewGroup;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_4

    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-static {v3}, Lcom/techno/technoui/themes/common/systembar/SysBar;->dimWalk(Landroid/view/View;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    return-void
.end method

.method public static kkInd(Landroid/content/Context;Landroid/widget/ImageView;Landroid/widget/ImageView;)V
    .locals 3

    invoke-static {p0}, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "color_ind"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "noTint"

    invoke-virtual {p1, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    return-void

    :cond_0
    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {p2, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-static {p1}, Lcom/techno/technoui/themes/common/systembar/SysBar;->walk(Landroid/view/View;)V

    invoke-static {p2}, Lcom/techno/technoui/themes/common/systembar/SysBar;->walk(Landroid/view/View;)V

    return-void
.end method

.method static navTint(Landroid/view/View;)V
    .locals 5

    instance-of v0, p0, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkKeyButton;

    if-eqz v0, :cond_0

    move-object v0, p0

    check-cast v0, Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->clearColorFilter()V

    const/16 v1, 0xff

    sget-boolean v2, Lcom/techno/technoui/themes/common/systembar/SysBar;->dim:Z

    if-eqz v2, :cond_q

    const/16 v1, 0xb2

    :cond_q
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageAlpha(I)V

    :cond_0
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    check-cast p0, Landroid/view/ViewGroup;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2}, Lcom/techno/technoui/themes/common/systembar/SysBar;->navTint(Landroid/view/View;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public static noTint(Landroid/view/View;)V
    .locals 1

    const-string v0, "noTint"

    invoke-virtual {p0, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    return-void
.end method

.method public static nonRoot(Landroid/content/Context;)Z
    .locals 3

    :try_start_0
    invoke-static {p0}, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "system_bar_method"

    const-string v2, "root"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "non_root"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    const/4 v0, 0x0

    return v0
.end method

.method public static pressTint(Landroid/widget/ImageView;Z)V
    .locals 1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Landroid/widget/ImageView;->clearColorFilter()V

    const/16 v0, 0xff

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setImageAlpha(I)V

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-static {p0}, Lcom/techno/technoui/themes/common/systembar/SysBar;->navTint(Landroid/view/View;)V

    :cond_1
    return-void
.end method

.method public static sys(Z)V
    .locals 2

    invoke-static {}, Lcom/techno/technoui/themes/common/systembar/Flag;->watch()V

    invoke-static {}, Lcom/techno/technoui/themes/common/systembar/Flag;->refresh()V

    if-nez p0, :cond_0

    sget-boolean v0, Lcom/techno/technoui/themes/common/systembar/SysBar;->hidden:Z

    if-eqz v0, :cond_1

    :cond_0
    sput-boolean p0, Lcom/techno/technoui/themes/common/systembar/SysBar;->hidden:Z

    invoke-static {p0}, Lcom/techno/technoui/themes/common/systembar/Flag;->set(Z)V

    :cond_1
    return-void
.end method

.method static walk(Landroid/view/View;)V
    .locals 8

    sget-boolean v0, Lcom/techno/technoui/themes/common/systembar/SysBar;->dim:Z

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/techno/technoui/themes/common/systembar/SysBar;->dimWalk(Landroid/view/View;)V

    return-void

    :cond_0
    instance-of v0, p0, Lcom/techno/technoui/themes/keylimepie/statusbar/KkBatteryView;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getLayerType()I

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

    :cond_1
    instance-of v0, p0, Landroid/widget/ImageView;

    if-eqz v0, :cond_4

    move-object v0, p0

    check-cast v0, Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Ljava/lang/String;

    if-eqz v2, :cond_2

    const-string v2, "noTint"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setColorFilter(Landroid/graphics/ColorFilter;)V

    goto :goto_0

    :cond_2
    const/16 v1, 0x14

    new-array v1, v1, [F

    const/high16 v2, 0x437f0000    # 255.0f

    sget-boolean v3, Lcom/techno/technoui/themes/common/systembar/SysBar;->dim:Z

    if-eqz v3, :cond_3

    const/high16 v2, 0x433f0000    # 191.0f

    :cond_3
    const/4 v3, 0x4

    aput v2, v1, v3

    const/16 v3, 0x9

    aput v2, v1, v3

    const/16 v3, 0xe

    aput v2, v1, v3

    const v2, 0x3fb33333    # 1.4f

    const/16 v3, 0x12

    aput v2, v1, v3

    # 4.4 status-bar battery (PNG mode): the generic matrix above forces RGB to
    # white, which also whitens the charging bolt. The PNGs are already white
    # (frame/fill) with the AOSP bolt baked in (batterymeter_bolt_color #B2000000
    # = #4D4D4D over the white fill), so keep the RGB channels and only keep the
    # alpha boost for this view.
    instance-of v2, p0, Lcom/techno/technoui/themes/keylimepie/statusbar/KkBatteryView;

    if-eqz v2, :cond_bat_rgb_skip

    const/4 v2, 0x0

    const/4 v3, 0x4

    aput v2, v1, v3

    const/16 v3, 0x9

    aput v2, v1, v3

    const/16 v3, 0xe

    aput v2, v1, v3

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    aput v2, v1, v3

    const/4 v3, 0x6

    aput v2, v1, v3

    const/16 v3, 0xc

    aput v2, v1, v3

    :cond_bat_rgb_skip
    new-instance v2, Landroid/graphics/ColorMatrixColorFilter;

    invoke-direct {v2, v1}, Landroid/graphics/ColorMatrixColorFilter;-><init>([F)V

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setColorFilter(Landroid/graphics/ColorFilter;)V

    const/16 v1, 0xff

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageAlpha(I)V

    :cond_4
    :goto_0
    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_6

    move-object v0, p0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    invoke-virtual {v0}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v1

    const/4 v2, -0x1

    sget-boolean v3, Lcom/techno/technoui/themes/common/systembar/SysBar;->dim:Z

    if-eqz v3, :cond_5

    const v2, -0x404041

    :cond_5
    if-eq v1, v2, :cond_6

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_6
    invoke-virtual {p0}, Landroid/view/View;->getAlpha()F

    move-result v1

    const v2, 0x3ecccccd    # 0.4f

    cmpl-float v3, v1, v2

    if-lez v3, :cond_7

    const/high16 v2, 0x3f800000    # 1.0f

    cmpg-float v3, v1, v2

    if-gez v3, :cond_7

    invoke-virtual {p0, v2}, Landroid/view/View;->setAlpha(F)V

    :cond_7
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_8

    check-cast p0, Landroid/view/ViewGroup;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    :goto_1
    if-ge v2, v1, :cond_8

    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-static {v3}, Lcom/techno/technoui/themes/common/systembar/SysBar;->walk(Landroid/view/View;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_8
    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .locals 3

    :try_start_0
    sget-object v0, Lcom/techno/technoui/themes/common/systembar/SysBar;->ctx:Landroid/content/Context;

    if-eqz v0, :cond_0

    invoke-static {v0}, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "system_bar_transparent"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iget-object v1, p0, Lcom/techno/technoui/themes/common/systembar/SysBar;->bar:Landroid/view/View;

    sget-object v2, Lcom/techno/technoui/themes/common/systembar/SysBar;->sBar:Landroid/view/View;

    if-ne v1, v2, :cond_nf

    sget-boolean v2, Lcom/techno/technoui/themes/common/systembar/SysBar;->forceOpaque:Z

    if-eqz v2, :cond_nf

    const/4 v0, 0x0

    :cond_nf
    xor-int/lit8 v0, v0, 0x1

    sput-boolean v0, Lcom/techno/technoui/themes/common/systembar/SysBar;->dim:Z

    :cond_0
    iget-object v0, p0, Lcom/techno/technoui/themes/common/systembar/SysBar;->bar:Landroid/view/View;

    invoke-static {v0}, Lcom/techno/technoui/themes/common/systembar/SysBar;->walk(Landroid/view/View;)V

    invoke-virtual {v0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    const-string v2, "navTint"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {v0}, Lcom/techno/technoui/themes/common/systembar/SysBar;->navTint(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    return-void

    :catch_0
    move-exception v0

    return-void
.end method


.method public static jb(Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    const-string v1, "android_41_43"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "android_41"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "android_32"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    :cond_1
    const/4 v0, 0x1

    :cond_2
    return v0
.end method

.method public static v41(Landroid/content/Context;)Z
    .locals 3

    :try_start_0
    invoke-static {p0}, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "theme"

    const-string v2, "android_40"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "android_41"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    const/4 v0, 0x0

    return v0
.end method

.method public static v32(Landroid/content/Context;)Z
    .locals 3

    :try_start_0
    invoke-static {p0}, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "theme"

    const-string v2, "android_40"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "android_32"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    const/4 v0, 0x0

    return v0
.end method


.method public static jbq(Ljava/lang/String;)Z
    .locals 1

    const-string v0, "android_41_43"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static auto(Z)V
    .locals 4

    sget-boolean v0, Lcom/techno/technoui/themes/common/systembar/SysBar;->forceOpaque:Z

    if-ne v0, p0, :cond_0

    return-void

    :cond_0
    sput-boolean p0, Lcom/techno/technoui/themes/common/systembar/SysBar;->forceOpaque:Z

    sget-object v0, Lcom/techno/technoui/themes/common/systembar/SysBar;->sBar:Landroid/view/View;

    sget-object v1, Lcom/techno/technoui/themes/common/systembar/SysBar;->ctx:Landroid/content/Context;

    if-eqz v0, :cond_3

    if-nez v1, :cond_1

    return-void

    :cond_1
    invoke-static {v1}, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "system_bar_transparent"

    const/4 v1, 0x0

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz p0, :cond_2

    const/4 v2, 0x0

    :cond_2
    xor-int/lit8 v3, v2, 0x1

    sput-boolean v3, Lcom/techno/technoui/themes/common/systembar/SysBar;->dim:Z

    if-eqz v2, :cond_4

    const v1, 0x7f0203c6

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundResource(I)V

    goto :goto_0

    :cond_4
    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    :goto_0
    invoke-static {v0}, Lcom/techno/technoui/themes/common/systembar/SysBar;->walk(Landroid/view/View;)V

    invoke-static {v2}, Lcom/techno/technoui/themes/common/systembar/SysBar;->autoNav(Z)V

    :cond_3
    return-void
.end method

.method static autoNav(Z)V
    .locals 2

    sget-object v0, Lcom/techno/technoui/themes/common/systembar/SysBar;->sNav:Landroid/view/View;

    if-eqz v0, :cond_end

    if-eqz p0, :cond_opq

    const v1, 0x7f0203c7

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundResource(I)V

    goto :goto_done

    :cond_opq
    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    :goto_done
    invoke-static {v0}, Lcom/techno/technoui/themes/common/systembar/SysBar;->walk(Landroid/view/View;)V

    :cond_end
    return-void
.end method
