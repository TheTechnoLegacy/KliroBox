.class public Lcom/techno/technoui/qs/QsSettingsActivity;
.super Landroid/app/Activity;
.source "QsSettingsActivity.java"


# static fields
.field static final PREVIEW:[Ljava/lang/String;


# instance fields
.field dp:F

.field grid:Landroid/widget/LinearLayout;

.field final order:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .prologue
    .line 26
    const/16 v0, 0xb

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "jb_qs_default_user"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "jb_qs_brightness_auto_off"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "jb_qs_settings"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "jb_qs_wifi_full_4"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "jb_qs_signal_full_4"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "jb_qs_auto_rotate"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "jb_qs_battery_100"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "jb_qs_airplane_off"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "jb_qs_bluetooth_on"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "jb_qs_alarm_on"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "kk_qs_location_on"

    aput-object v2, v0, v1

    sput-object v0, Lcom/techno/technoui/qs/QsSettingsActivity;->PREVIEW:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .prologue
    .line 25
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 30
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/techno/technoui/qs/QsSettingsActivity;->order:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method add()V
    .locals 6

    .prologue
    const/4 v1, 0x0

    .line 218
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 219
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    move v0, v1

    .line 220
    :goto_0
    const/16 v4, 0x15

    if-ge v0, v4, :cond_1

    .line 221
    iget-object v4, p0, Lcom/techno/technoui/qs/QsSettingsActivity;->order:Ljava/util/ArrayList;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 222
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 223
    sget-object v4, Lcom/techno/technoui/qs/QsCfg;->NAMES:[Ljava/lang/String;

    aget-object v4, v4, v0

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 220
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 226
    :cond_1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v4, "Add tile"

    invoke-virtual {v0, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    new-array v0, v1, [Ljava/lang/String;

    .line 227
    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/CharSequence;

    new-instance v1, Lcom/techno/technoui/qs/QsSettingsActivity$4;

    invoke-direct {v1, p0, v2}, Lcom/techno/technoui/qs/QsSettingsActivity$4;-><init>(Lcom/techno/technoui/qs/QsSettingsActivity;Ljava/util/ArrayList;)V

    invoke-virtual {v4, v0, v1}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 233
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 234
    return-void
.end method

.method bg()Landroid/graphics/drawable/Drawable;
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 106
    new-instance v0, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    .line 107
    const/4 v1, 0x1

    new-array v1, v1, [I

    const v2, 0x10100a7

    aput v2, v1, v4

    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    const v3, -0xdededf

    invoke-direct {v2, v3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 108
    new-array v1, v4, [I

    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    const v3, -0xe9e9ea

    invoke-direct {v2, v3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 109
    return-object v0
.end method

.method cp()Landroid/widget/LinearLayout$LayoutParams;
    .locals 5

    .prologue
    const/high16 v4, 0x40000000    # 2.0f

    .line 92
    const/16 v0, 0x6e

    .line 93
    invoke-virtual {p0}, Lcom/techno/technoui/qs/QsSettingsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    .line 94
    iget v2, v1, Landroid/content/res/Configuration;->orientation:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_0

    .line 95
    const/16 v0, 0x64

    .line 97
    :cond_0
    iget v1, v1, Landroid/content/res/Configuration;->smallestScreenWidthDp:I

    const/16 v2, 0x17c

    if-lt v1, v2, :cond_1

    .line 98
    const/16 v0, 0x7c

    .line 100
    :cond_1
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x0

    int-to-float v0, v0

    invoke-virtual {p0, v0}, Lcom/techno/technoui/qs/QsSettingsActivity;->d(F)I

    move-result v0

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v1, v2, v0, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 101
    invoke-virtual {p0, v4}, Lcom/techno/technoui/qs/QsSettingsActivity;->d(F)I

    move-result v0

    invoke-virtual {p0, v4}, Lcom/techno/technoui/qs/QsSettingsActivity;->d(F)I

    move-result v2

    invoke-virtual {p0, v4}, Lcom/techno/technoui/qs/QsSettingsActivity;->d(F)I

    move-result v3

    invoke-virtual {p0, v4}, Lcom/techno/technoui/qs/QsSettingsActivity;->d(F)I

    move-result v4

    invoke-virtual {v1, v0, v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 102
    return-object v1
.end method

.method d(F)I
    .locals 2

    .prologue
    .line 67
    iget v0, p0, Lcom/techno/technoui/qs/QsSettingsActivity;->dp:F

    mul-float/2addr v0, p1

    const/high16 v1, 0x3f000000    # 0.5f

    add-float/2addr v0, v1

    float-to-int v0, v0

    return v0
.end method

.method icon(ILandroid/widget/ImageView;Landroid/widget/TextView;)V
    .locals 4

    .prologue
    .line 182
    const/16 v0, 0xb

    if-lt p1, v0, :cond_1

    .line 183
    invoke-static {p0, p1, p2, p3}, Lcom/techno/technoui/qs/QsExtra;->apply(Landroid/content/Context;ILandroid/widget/ImageView;Landroid/widget/TextView;)V

    .line 184
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 194
    :cond_0
    :goto_0
    return-void

    .line 188
    :cond_1
    :try_start_0
    invoke-virtual {p0}, Lcom/techno/technoui/qs/QsSettingsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget-object v1, Lcom/techno/technoui/qs/QsSettingsActivity;->PREVIEW:[Ljava/lang/String;

    aget-object v1, v1, p1

    const-string v2, "drawable"

    invoke-virtual {p0}, Lcom/techno/technoui/qs/QsSettingsActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 189
    if-eqz v0, :cond_0

    .line 190
    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setImageResource(I)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 192
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method menu(I)V
    .locals 4

    .prologue
    .line 197
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    sget-object v2, Lcom/techno/technoui/qs/QsCfg;->NAMES:[Ljava/lang/String;

    iget-object v0, p0, Lcom/techno/technoui/qs/QsSettingsActivity;->order:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    aget-object v0, v2, v0

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "Move earlier"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string v3, "Move later"

    aput-object v3, v1, v2

    const/4 v2, 0x2

    const-string v3, "Remove"

    aput-object v3, v1, v2

    new-instance v2, Lcom/techno/technoui/qs/QsSettingsActivity$3;

    invoke-direct {v2, p0, p1}, Lcom/techno/technoui/qs/QsSettingsActivity$3;-><init>(Lcom/techno/technoui/qs/QsSettingsActivity;I)V

    .line 198
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 214
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 215
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 10

    .prologue
    const/4 v9, 0x1

    const/high16 v8, 0x41800000    # 16.0f

    const/high16 v7, -0x40000000    # -2.0f

    .line 36
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 37
    const-string v0, "Quick settings"

    invoke-virtual {p0, v0}, Lcom/techno/technoui/qs/QsSettingsActivity;->setTitle(Ljava/lang/CharSequence;)V

    .line 38
    invoke-virtual {p0}, Lcom/techno/technoui/qs/QsSettingsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    iput v0, p0, Lcom/techno/technoui/qs/QsSettingsActivity;->dp:F

    .line 39
    invoke-virtual {p0}, Lcom/techno/technoui/qs/QsSettingsActivity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    .line 40
    if-eqz v0, :cond_0

    .line 41
    invoke-virtual {v0, v9}, Landroid/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    .line 43
    :cond_0
    invoke-static {p0}, Lcom/techno/technoui/qs/QsCfg;->ids(Landroid/content/Context;)[I

    move-result-object v1

    array-length v2, v1

    const/4 v0, 0x0

    :goto_0
    if-ge v0, v2, :cond_1

    aget v3, v1, v0

    .line 44
    iget-object v4, p0, Lcom/techno/technoui/qs/QsSettingsActivity;->order:Ljava/util/ArrayList;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 43
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 46
    :cond_1
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 47
    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 48
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 49
    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 50
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 51
    const-string v3, "Preview of the panel. Tap a tile to move or remove it, tap + to add tiles."

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 52
    const v3, -0x555556

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 53
    const/high16 v3, 0x41500000    # 13.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 54
    invoke-virtual {p0, v8}, Lcom/techno/technoui/qs/QsSettingsActivity;->d(F)I

    move-result v3

    const/high16 v4, 0x41400000    # 12.0f

    invoke-virtual {p0, v4}, Lcom/techno/technoui/qs/QsSettingsActivity;->d(F)I

    move-result v4

    invoke-virtual {p0, v8}, Lcom/techno/technoui/qs/QsSettingsActivity;->d(F)I

    move-result v5

    const/high16 v6, 0x41000000    # 8.0f

    invoke-virtual {p0, v6}, Lcom/techno/technoui/qs/QsSettingsActivity;->d(F)I

    move-result v6

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 55
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 56
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/techno/technoui/qs/QsSettingsActivity;->grid:Landroid/widget/LinearLayout;

    .line 57
    iget-object v2, p0, Lcom/techno/technoui/qs/QsSettingsActivity;->grid:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 58
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 59
    invoke-virtual {p0, v7}, Lcom/techno/technoui/qs/QsSettingsActivity;->d(F)I

    move-result v3

    invoke-virtual {p0, v7}, Lcom/techno/technoui/qs/QsSettingsActivity;->d(F)I

    move-result v4

    invoke-virtual {p0, v7}, Lcom/techno/technoui/qs/QsSettingsActivity;->d(F)I

    move-result v5

    invoke-virtual {p0, v8}, Lcom/techno/technoui/qs/QsSettingsActivity;->d(F)I

    move-result v6

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 60
    iget-object v3, p0, Lcom/techno/technoui/qs/QsSettingsActivity;->grid:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 61
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 62
    invoke-virtual {p0, v0}, Lcom/techno/technoui/qs/QsSettingsActivity;->setContentView(Landroid/view/View;)V

    .line 63
    invoke-virtual {p0}, Lcom/techno/technoui/qs/QsSettingsActivity;->rebuild()V

    .line 64
    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 3

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 249
    const-string v0, "Reset to default"

    invoke-interface {p1, v1, v2, v1, v0}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 250
    return v2
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 6

    .prologue
    const/4 v0, 0x1

    .line 255
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v1

    const v2, 0x102002c

    if-ne v1, v2, :cond_0

    .line 256
    invoke-virtual {p0}, Lcom/techno/technoui/qs/QsSettingsActivity;->finish()V

    .line 268
    :goto_0
    return v0

    .line 259
    :cond_0
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v1

    if-ne v1, v0, :cond_2

    .line 260
    invoke-static {p0}, Lcom/techno/technoui/qs/QsCfg;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "qs_tiles"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 261
    iget-object v1, p0, Lcom/techno/technoui/qs/QsSettingsActivity;->order:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 262
    invoke-static {p0}, Lcom/techno/technoui/qs/QsCfg;->ids(Landroid/content/Context;)[I

    move-result-object v2

    array-length v3, v2

    const/4 v1, 0x0

    :goto_1
    if-ge v1, v3, :cond_1

    aget v4, v2, v1

    .line 263
    iget-object v5, p0, Lcom/techno/technoui/qs/QsSettingsActivity;->order:Ljava/util/ArrayList;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 262
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 265
    :cond_1
    invoke-virtual {p0}, Lcom/techno/technoui/qs/QsSettingsActivity;->rebuild()V

    goto :goto_0

    .line 268
    :cond_2
    invoke-super {p0, p1}, Landroid/app/Activity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result v0

    goto :goto_0
.end method

.method rebuild()V
    .locals 9

    .prologue
    const/4 v1, 0x0

    .line 71
    iget-object v0, p0, Lcom/techno/technoui/qs/QsSettingsActivity;->grid:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 72
    invoke-static {p0}, Lcom/techno/technoui/qs/QsCfg;->perRow(Landroid/content/Context;)I

    move-result v3

    .line 73
    new-instance v4, Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/techno/technoui/qs/QsSettingsActivity;->order:Ljava/util/ArrayList;

    invoke-direct {v4, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 74
    iget-object v0, p0, Lcom/techno/technoui/qs/QsSettingsActivity;->order:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/16 v2, 0x15

    if-ge v0, v2, :cond_0

    .line 75
    const-string v0, "+"

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    move v0, v1

    .line 77
    :goto_0
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_3

    .line 78
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move v2, v1

    .line 79
    :goto_1
    if-ge v2, v3, :cond_2

    .line 80
    add-int v6, v0, v2

    .line 81
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ge v6, v7, :cond_1

    .line 82
    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {p0, v7, v6}, Lcom/techno/technoui/qs/QsSettingsActivity;->tile(Ljava/lang/Object;I)Landroid/view/View;

    move-result-object v6

    invoke-virtual {p0}, Lcom/techno/technoui/qs/QsSettingsActivity;->cp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 79
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 84
    :cond_1
    new-instance v6, Landroid/view/View;

    invoke-direct {v6, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0}, Lcom/techno/technoui/qs/QsSettingsActivity;->cp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_2

    .line 87
    :cond_2
    iget-object v2, p0, Lcom/techno/technoui/qs/QsSettingsActivity;->grid:Landroid/widget/LinearLayout;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    const/4 v8, -0x2

    invoke-direct {v6, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 77
    add-int/2addr v0, v3

    goto :goto_0

    .line 89
    :cond_3
    return-void
.end method

.method save()V
    .locals 4

    .prologue
    .line 237
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 238
    iget-object v0, p0, Lcom/techno/technoui/qs/QsSettingsActivity;->order:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 239
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_0

    .line 240
    const/16 v3, 0x2c

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 242
    :cond_0
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 244
    :cond_1
    invoke-static {p0}, Lcom/techno/technoui/qs/QsCfg;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "qs_tiles"

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 245
    return-void
.end method

.method tile(Ljava/lang/Object;I)Landroid/view/View;
    .locals 12

    .prologue
    const/high16 v11, 0x41400000    # 12.0f

    const/high16 v10, 0x40c00000    # 6.0f

    const/4 v9, 0x1

    const/4 v8, -0x1

    const/high16 v7, 0x40800000    # 4.0f

    .line 114
    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 115
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 116
    const-string v1, "+"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 117
    const/high16 v1, 0x42200000    # 40.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 118
    const v1, -0x888889

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 119
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 120
    new-instance v1, Lcom/techno/technoui/qs/QsSettingsActivity$1;

    invoke-direct {v1, p0}, Lcom/techno/technoui/qs/QsSettingsActivity$1;-><init>(Lcom/techno/technoui/qs/QsSettingsActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 177
    :goto_0
    invoke-virtual {p0}, Lcom/techno/technoui/qs/QsSettingsActivity;->bg()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 178
    return-object v0

    .line 127
    :cond_0
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 128
    sget-object v0, Lcom/techno/technoui/qs/QsCfg;->NAMES:[Ljava/lang/String;

    aget-object v2, v0, v1

    .line 129
    if-nez v1, :cond_1

    .line 130
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 131
    new-instance v1, Landroid/widget/ImageView;

    invoke-direct {v1, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 133
    :try_start_0
    invoke-virtual {p0}, Lcom/techno/technoui/qs/QsSettingsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const-string v4, "jb_qs_default_user"

    const-string v5, "drawable"

    invoke-virtual {p0}, Lcom/techno/technoui/qs/QsSettingsActivity;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v4, v5, v6}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setImageResource(I)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 136
    :goto_1
    sget-object v3, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 137
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v8, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 138
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 139
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 140
    invoke-virtual {v1, v9}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 141
    invoke-virtual {v1, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 142
    const v2, -0x333334

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 143
    const/high16 v2, -0x34000000    # -3.3554432E7f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 144
    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 145
    invoke-virtual {p0, v7}, Lcom/techno/technoui/qs/QsSettingsActivity;->d(F)I

    move-result v2

    invoke-virtual {p0, v7}, Lcom/techno/technoui/qs/QsSettingsActivity;->d(F)I

    move-result v3

    invoke-virtual {p0, v7}, Lcom/techno/technoui/qs/QsSettingsActivity;->d(F)I

    move-result v4

    invoke-virtual {p0, v7}, Lcom/techno/technoui/qs/QsSettingsActivity;->d(F)I

    move-result v5

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 146
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v8, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 147
    const/16 v3, 0x51

    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 148
    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 171
    :goto_2
    new-instance v1, Lcom/techno/technoui/qs/QsSettingsActivity$2;

    invoke-direct {v1, p0, p2}, Lcom/techno/technoui/qs/QsSettingsActivity$2;-><init>(Lcom/techno/technoui/qs/QsSettingsActivity;I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto/16 :goto_0

    .line 151
    :cond_1
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 152
    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 153
    new-instance v3, Landroid/widget/ImageView;

    invoke-direct {v3, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 154
    sget-object v4, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 155
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42000000    # 32.0f

    invoke-virtual {p0, v5}, Lcom/techno/technoui/qs/QsSettingsActivity;->d(F)I

    move-result v5

    const/high16 v6, 0x42000000    # 32.0f

    invoke-virtual {p0, v6}, Lcom/techno/technoui/qs/QsSettingsActivity;->d(F)I

    move-result v6

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 156
    const/16 v5, 0x31

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 157
    const/high16 v5, 0x41d80000    # 27.0f

    invoke-virtual {p0, v5}, Lcom/techno/technoui/qs/QsSettingsActivity;->d(F)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 158
    const/high16 v5, 0x41880000    # 17.0f

    invoke-virtual {p0, v5}, Lcom/techno/technoui/qs/QsSettingsActivity;->d(F)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 159
    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 160
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 161
    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 162
    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setAllCaps(Z)V

    .line 163
    invoke-virtual {v4, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 164
    const v2, -0x333334

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 165
    const/16 v2, 0x31

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 166
    invoke-virtual {p0, v10}, Lcom/techno/technoui/qs/QsSettingsActivity;->d(F)I

    move-result v2

    const/4 v5, 0x0

    invoke-virtual {p0, v10}, Lcom/techno/technoui/qs/QsSettingsActivity;->d(F)I

    move-result v6

    const/4 v7, 0x0

    invoke-virtual {v4, v2, v5, v6, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 167
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v2, v8, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 168
    invoke-virtual {p0, v1, v3, v4}, Lcom/techno/technoui/qs/QsSettingsActivity;->icon(ILandroid/widget/ImageView;Landroid/widget/TextView;)V

    goto :goto_2

    .line 134
    :catch_0
    move-exception v3

    goto/16 :goto_1
.end method
