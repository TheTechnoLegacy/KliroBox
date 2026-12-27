.class public Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;
.super Landroid/app/Activity;
.source "QsSettingsActivity.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$TileAdapter;
  }
.end annotation

.field private final static MENU_RESET:I = 1

.field final static PREVIEW:[Ljava/lang/String;

.field dp:F

.field private mContainer:Landroid/widget/FrameLayout;

.field private mDragView:Lcom/techno/technoui/settings/interfaces/QsDragGrid;

.field private mTileAdapter:Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$TileAdapter;

.method static constructor <clinit>()V
  .registers 3
  .prologue
  .line 36
    const/16 v0, 11
    new-array v0, v0, [Ljava/lang/String;
    const/4 v1, 0
    const-string v2, "jb_qs_default_user"
    aput-object v2, v0, v1
    const/4 v1, 1
    const-string v2, "jb_qs_brightness_auto_off"
    aput-object v2, v0, v1
    const/4 v1, 2
    const-string v2, "jb_qs_settings"
    aput-object v2, v0, v1
    const/4 v1, 3
    const-string v2, "jb_qs_wifi_full_4"
    aput-object v2, v0, v1
    const/4 v1, 4
    const-string v2, "jb_qs_signal_full_4"
    aput-object v2, v0, v1
    const/4 v1, 5
    const-string v2, "jb_qs_auto_rotate"
    aput-object v2, v0, v1
    const/4 v1, 6
    const-string v2, "jb_qs_battery_100"
    aput-object v2, v0, v1
    const/4 v1, 7
    const-string v2, "jb_qs_airplane_off"
    aput-object v2, v0, v1
    const/16 v1, 8
    const-string v2, "jb_qs_bluetooth_on"
    aput-object v2, v0, v1
    const/16 v1, 9
    const-string v2, "jb_qs_alarm_on"
    aput-object v2, v0, v1
    const/16 v1, 10
    const-string v2, "kk_qs_location_on"
    aput-object v2, v0, v1
    sput-object v0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->PREVIEW:[Ljava/lang/String;
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .prologue
  .line 34
    invoke-direct { p0 }, Landroid/app/Activity;-><init>()V
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;)Lcom/techno/technoui/settings/interfaces/QsDragGrid;
  .registers 2
  .prologue
  .line 34
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->mDragView:Lcom/techno/technoui/settings/interfaces/QsDragGrid;
    return-object v0
.end method

.method static synthetic access$100(Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;)Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$TileAdapter;
  .registers 2
  .prologue
  .line 34
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->mTileAdapter:Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$TileAdapter;
    return-object v0
.end method

.method private resetTiles()V
  .registers 4
  .prologue
  .line 267
    new-instance v0, Landroid/app/AlertDialog$Builder;
    invoke-direct { v0, p0 }, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V
  .line 268
    const-string v1, "Reset"
    invoke-virtual { v0, v1 }, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
  .line 269
    const-string v1, "Restore the default displayed tiles and layout?"
    invoke-virtual { v0, v1 }, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
  .line 270
    const-string v1, "OK"
    new-instance v2, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$3;
    invoke-direct { v2, p0 }, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$3;-><init>(Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;)V
    invoke-virtual { v0, v1, v2 }, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
  .line 276
    const-string v1, "Cancel"
    const/4 v2, 0
    invoke-virtual { v0, v1, v2 }, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
  .line 277
    invoke-virtual { v0 }, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/AlertDialog;->show()V
  .line 278
    return-void
.end method

.method addAddTile()V
  .registers 5
  .prologue
  .line 207
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->mDragView:Lcom/techno/technoui/settings/interfaces/QsDragGrid;
    const-string v1, "Add"
    const/4 v2, 0
    const-string v3, "qs_cm_menu_add"
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->drawableId(Ljava/lang/String;)I
    move-result v3
    invoke-virtual { p0, v1, v2, v3 }, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->generic(Ljava/lang/String;Landroid/graphics/drawable/Drawable;I)Landroid/view/View;
    move-result-object v1
    iget-object v2, p0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->mDragView:Lcom/techno/technoui/settings/interfaces/QsDragGrid;
    invoke-virtual { v2 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getChildCount()I
    move-result v2
    invoke-virtual { v0, v1, v2 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->addView(Landroid/view/View;I)V
  .line 208
    return-void
.end method

.method addTile(IZ)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L7
  .registers 7
  .prologue
  .line 212
    sget-object v0, Lcom/techno/technoui/themes/common/quicksettings/QsCfg;->NAMES:[Ljava/lang/String;
    aget-object v1, v0, p1
  .line 213
    if-nez p1, :L5
  .line 214
    const/4 v0, 0
  :L0
  .line 216
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    const-string v3, "jb_qs_default_user"
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->drawableId(Ljava/lang/String;)I
    move-result v3
    invoke-virtual { v2, v3 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
  :L1
    move-result-object v0
  :L2
  .line 219
    invoke-virtual { p0, v1, v0 }, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->user(Ljava/lang/String;Landroid/graphics/drawable/Drawable;)Landroid/view/View;
    move-result-object v0
  .line 220
    invoke-static { p0, v0 }, Lcom/techno/technoui/themes/common/quicksettings/QsUser;->apply(Landroid/content/Context;Landroid/view/View;)V
  :L3
  .line 227
    iget-object v2, p0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->mDragView:Lcom/techno/technoui/settings/interfaces/QsDragGrid;
    if-eqz p2, :L6
    iget-object v1, p0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->mDragView:Lcom/techno/technoui/settings/interfaces/QsDragGrid;
    invoke-virtual { v1 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getChildCount()I
    move-result v1
    add-int/lit8 v1, v1, -1
  :L4
    invoke-virtual { v2, v0, v1 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->addView(Landroid/view/View;I)V
  .line 228
    return-void
  :L5
  .line 222
    new-instance v0, Landroid/widget/ImageView;
    invoke-direct { v0, p0 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
  .line 223
    new-instance v2, Landroid/widget/TextView;
    invoke-direct { v2, p0 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 224
    invoke-virtual { p0, p1, v0, v2 }, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->icon(ILandroid/widget/ImageView;Landroid/widget/TextView;)V
  .line 225
    invoke-virtual { v0 }, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    const/4 v2, 0
    invoke-virtual { p0, v1, v0, v2 }, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->generic(Ljava/lang/String;Landroid/graphics/drawable/Drawable;I)Landroid/view/View;
    move-result-object v0
    goto :L3
  :L6
  .line 227
    iget-object v1, p0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->mDragView:Lcom/techno/technoui/settings/interfaces/QsDragGrid;
    invoke-virtual { v1 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getChildCount()I
    move-result v1
    goto :L4
  :L7
  .line 217
    move-exception v2
    goto :L2
.end method

.method current()Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/ArrayList",
      "<",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
  .registers 6
  .prologue
  .line 130
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
  .line 131
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/quicksettings/QsCfg;->ids(Landroid/content/Context;)[I
    move-result-object v2
    array-length v3, v2
    const/4 v0, 0
  :L0
    if-ge v0, v3, :L1
    aget v4, v2, v0
  .line 132
    invoke-static { v4 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    invoke-virtual { v1, v4 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 131
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
  .line 134
    return-object v1
.end method

.method d(F)I
  .registers 4
  .prologue
  .line 126
    iget v0, p0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->dp:F
    mul-float/2addr v0, p1
    const/high16 v1, 0x3f000000
    add-float/2addr v0, v1
    float-to-int v0, v0
    return v0
.end method

.method drawableId(Ljava/lang/String;)I
  .registers 5
  .prologue
  .line 157
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v1, "drawable"
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->getPackageName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, p1, v1, v2 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    return v0
.end method

.method genTiles()V
  .registers 6
  .prologue
    const/4 v1, 0
  .line 149
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->mDragView:Lcom/techno/technoui/settings/interfaces/QsDragGrid;
    invoke-virtual { v0 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->removeAllViews()V
  .line 150
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/quicksettings/QsCfg;->ids(Landroid/content/Context;)[I
    move-result-object v2
    array-length v3, v2
    move v0, v1
  :L0
    if-ge v0, v3, :L1
    aget v4, v2, v0
  .line 151
    invoke-virtual { p0, v4, v1 }, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->addTile(IZ)V
  .line 150
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
  .line 153
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->addAddTile()V
  .line 154
    return-void
.end method

.method generic(Ljava/lang/String;Landroid/graphics/drawable/Drawable;I)Landroid/view/View;
  .registers 13
  .prologue
    const/4 v8, -2
    const/high16 v7, 0x41400000
    const/high16 v3, 0x40c00000
    const/4 v6, 0
    const/4 v5, 0
  .line 162
    new-instance v0, Landroid/widget/FrameLayout;
    invoke-direct { v0, p0 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 163
    const v1, -1440603614
    invoke-virtual { v0, v1 }, Landroid/widget/FrameLayout;->setBackgroundColor(I)V
  .line 164
    new-instance v1, Landroid/widget/TextView;
    invoke-direct { v1, p0 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 165
    const-string v2, "tile_textview"
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V
  .line 166
    invoke-virtual { v1, v7 }, Landroid/widget/TextView;->setTextSize(F)V
  .line 167
    const/4 v2, 1
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setAllCaps(Z)V
  .line 168
    const/16 v2, 17
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setGravity(I)V
  .line 169
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->d(F)I
    move-result v2
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->d(F)I
    move-result v3
    const/high16 v4, 0x40000000
    invoke-virtual { p0, v4 }, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->d(F)I
    move-result v4
    invoke-virtual { v1, v2, v5, v3, v4 }, Landroid/widget/TextView;->setPaddingRelative(IIII)V
  .line 170
    invoke-virtual { p0, v7 }, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->d(F)I
    move-result v2
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V
  .line 171
    const v2, -3355444
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 172
    invoke-virtual { v1, v5 }, Landroid/widget/TextView;->setSingleLine(Z)V
  .line 173
    const/4 v2, 2
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setMaxLines(I)V
  .line 174
    sget-object v2, Landroid/text/TextUtils$TruncateAt;->MARQUEE:Landroid/text/TextUtils$TruncateAt;
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V
  .line 175
    const/4 v2, 1
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setHorizontalFadingEdgeEnabled(Z)V
  .line 176
    invoke-virtual { v1, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 177
    if-eqz p2, :L1
  .line 178
    invoke-virtual { v1, v6, p2, v6, v6 }, Landroid/widget/TextView;->setCompoundDrawablesRelativeWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
  :L0
  .line 182
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;
    const/16 v3, 17
    invoke-direct { v2, v8, v8, v3 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
    invoke-virtual { v0, v1, v2 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 183
    return-object v0
  :L1
  .line 180
    invoke-virtual { v1, v5, p3, v5, v5 }, Landroid/widget/TextView;->setCompoundDrawablesRelativeWithIntrinsicBounds(IIII)V
    goto :L0
.end method

.method icon(ILandroid/widget/ImageView;Landroid/widget/TextView;)V
  .catch Ljava/lang/Throwable; { :L1 .. :L2 } :L3
  .registers 5
  .prologue
  .line 231
    const/16 v0, 11
    if-lt p1, v0, :L1
  .line 232
    invoke-static { p0, p1, p2, p3 }, Lcom/techno/technoui/themes/common/quicksettings/QsExtra;->apply(Landroid/content/Context;ILandroid/widget/ImageView;Landroid/widget/TextView;)V
  :L0
  .line 242
    return-void
  :L1
  .line 236
    sget-object v0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->PREVIEW:[Ljava/lang/String;
    aget-object v0, v0, p1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->drawableId(Ljava/lang/String;)I
    move-result v0
  .line 237
    if-eqz v0, :L0
  .line 238
    invoke-virtual { p2, v0 }, Landroid/widget/ImageView;->setImageResource(I)V
  :L2
    goto :L0
  :L3
  .line 240
    move-exception v0
    goto :L0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
  .registers 8
  .prologue
    const/16 v5, 20
    const/4 v3, 1
    const/4 v2, -1
    const/4 v4, 0
  .line 48
    invoke-super { p0, p1 }, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V
  .line 49
    const-string v0, "Tiles and layout"
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->setTitle(Ljava/lang/CharSequence;)V
  .line 50
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    iput v0, p0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->dp:F
  .line 51
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->getActionBar()Landroid/app/ActionBar;
    move-result-object v0
  .line 52
    if-eqz v0, :L0
  .line 53
    invoke-virtual { v0, v3 }, Landroid/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V
  :L0
  .line 55
    new-instance v0, Landroid/widget/FrameLayout;
    invoke-direct { v0, p0 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->mContainer:Landroid/widget/FrameLayout;
  .line 56
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->mContainer:Landroid/widget/FrameLayout;
    invoke-virtual { v0, v4 }, Landroid/widget/FrameLayout;->setClipChildren(Z)V
  .line 57
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->mContainer:Landroid/widget/FrameLayout;
    invoke-virtual { v0, v4 }, Landroid/widget/FrameLayout;->setClipToPadding(Z)V
  .line 58
    new-instance v0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->mDragView:Lcom/techno/technoui/settings/interfaces/QsDragGrid;
  .line 59
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->mDragView:Lcom/techno/technoui/settings/interfaces/QsDragGrid;
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v1, v2, v2, v3 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 60
    const/16 v0, 110
  .line 61
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object v1
  .line 62
    iget v2, v1, Landroid/content/res/Configuration;->orientation:I
    const/4 v3, 2
    if-ne v2, v3, :L1
  .line 63
    const/16 v0, 100
  :L1
  .line 65
    iget v1, v1, Landroid/content/res/Configuration;->smallestScreenWidthDp:I
    const/16 v2, 380
    if-lt v1, v2, :L2
  .line 66
    const/16 v0, 124
  :L2
  .line 68
    iget-object v1, p0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->mDragView:Lcom/techno/technoui/settings/interfaces/QsDragGrid;
    int-to-float v0, v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->d(F)I
    move-result v0
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->setCellHeight(I)V
  .line 69
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->mDragView:Lcom/techno/technoui/settings/interfaces/QsDragGrid;
    const/high16 v1, 0x40800000
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->d(F)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->setCellGap(I)V
  .line 70
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->mDragView:Lcom/techno/technoui/settings/interfaces/QsDragGrid;
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/quicksettings/QsCfg;->perRow(Landroid/content/Context;)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->setColumnCount(I)V
  .line 71
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->mContainer:Landroid/widget/FrameLayout;
    iget-object v1, p0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->mDragView:Lcom/techno/technoui/settings/interfaces/QsDragGrid;
    invoke-virtual { v0, v1 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V
  .line 72
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->mContainer:Landroid/widget/FrameLayout;
    invoke-virtual { v0, v5, v4, v5, v4 }, Landroid/widget/FrameLayout;->setPadding(IIII)V
  .line 73
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->mContainer:Landroid/widget/FrameLayout;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->setContentView(Landroid/view/View;)V
  .line 74
    new-instance v0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$TileAdapter;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$TileAdapter;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->mTileAdapter:Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$TileAdapter;
  .line 75
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->genTiles()V
  .line 76
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->mDragView:Lcom/techno/technoui/settings/interfaces/QsDragGrid;
    new-instance v1, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$1;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$1;-><init>(Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;)V
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->setOnRearrangeListener(Lcom/techno/technoui/settings/interfaces/QsDragGrid$OnRearrangeListener;)V
  .line 103
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->mDragView:Lcom/techno/technoui/settings/interfaces/QsDragGrid;
    new-instance v1, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$2;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$2;-><init>(Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;)V
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V
  .line 123
    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
  .registers 5
  .prologue
    const/4 v2, 1
    const/4 v1, 0
  .line 246
    const-string v0, "Reset"
    invoke-interface { p1, v1, v2, v1, v0 }, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;
    move-result-object v0
    const-string v1, "qs_cm_settings_backup"
  .line 247
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->drawableId(Ljava/lang/String;)I
    move-result v1
    invoke-interface { v0, v1 }, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;
    move-result-object v0
    const/16 v1, 114
  .line 248
    invoke-interface { v0, v1 }, Landroid/view/MenuItem;->setAlphabeticShortcut(C)Landroid/view/MenuItem;
    move-result-object v0
    const/4 v1, 5
  .line 249
    invoke-interface { v0, v1 }, Landroid/view/MenuItem;->setShowAsAction(I)V
  .line 250
    return v2
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
  .registers 5
  .prologue
    const/4 v0, 1
  .line 255
    invoke-interface { p1 }, Landroid/view/MenuItem;->getItemId()I
    move-result v1
    const v2, 16908332
    if-ne v1, v2, :L1
  .line 256
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->finish()V
  :L0
  .line 263
    return v0
  :L1
  .line 259
    invoke-interface { p1 }, Landroid/view/MenuItem;->getItemId()I
    move-result v1
    if-ne v1, v0, :L2
  .line 260
    invoke-direct { p0 }, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity;->resetTiles()V
    goto :L0
  :L2
  .line 263
    invoke-super { p0, p1 }, Landroid/app/Activity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z
    move-result v0
    goto :L0
.end method

.method save(Ljava/util/ArrayList;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/ArrayList",
      "<",
      "Ljava/lang/Integer;",
      ">;)V"
    }
  .end annotation
  .registers 6
  .prologue
  .line 138
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
  .line 139
    invoke-virtual { p1 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v2
  :L0
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L2
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Integer;
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
  .line 140
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->length()I
    move-result v3
    if-lez v3, :L1
  .line 141
    const/16 v3, 44
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L1
  .line 143
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    goto :L0
  :L2
  .line 145
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/quicksettings/QsCfg;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v2, "qs_tiles"
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-interface { v0, v2, v1 }, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences$Editor;->commit()Z
  .line 146
    return-void
.end method

.method user(Ljava/lang/String;Landroid/graphics/drawable/Drawable;)Landroid/view/View;
  .registers 9
  .prologue
    const/4 v5, -1
  .line 188
    new-instance v0, Landroid/widget/FrameLayout;
    invoke-direct { v0, p0 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 189
    const v1, -1440603614
    invoke-virtual { v0, v1 }, Landroid/widget/FrameLayout;->setBackgroundColor(I)V
  .line 190
    new-instance v1, Landroid/widget/ImageView;
    invoke-direct { v1, p0 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
  .line 191
    sget-object v2, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v1, v2 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 192
    invoke-virtual { v1, p2 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 193
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v2, v5, v5 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v1, v2 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 194
    new-instance v1, Landroid/widget/TextView;
    invoke-direct { v1, p0 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 195
    const-string v2, "tile_textview"
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V
  .line 196
    const/high16 v2, 0x41400000
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setTextSize(F)V
  .line 197
    const/4 v2, 1
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setAllCaps(Z)V
  .line 198
    const/16 v2, 17
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setGravity(I)V
  .line 199
    const/high16 v2, 0x55000000
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setBackgroundColor(I)V
  .line 200
    const v2, -3355444
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 201
    invoke-virtual { v1, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 202
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v3, -2
    const/16 v4, 81
    invoke-direct { v2, v5, v3, v4 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
    invoke-virtual { v0, v1, v2 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 203
    return-object v0
.end method
