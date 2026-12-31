.class public final Lcom/techno/technoui/themes/icsmr/systembar/JbTab;
.super Ljava/lang/Object;
.source "JbTab.java"

.field static sDown:Z

.field static sDx:F

.field static sDy:F

.field public static sGb:Z

.field static sOn:Z

.field public static sPkg:Ljava/lang/String;

.field public static sRes:Landroid/content/res/Resources;

.field static sW:I

.method private constructor <init>()V
  .registers 1
  .prologue
  .line 22
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static arrange(Landroid/view/View;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L2 } :L3
  .registers 10
  :L0
  .prologue
  .line 169
    invoke-virtual { p0 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v1
  .line 170
    invoke-static { v1 }, Lcom/techno/technoui/themes/icsmr/systembar/JbTab;->dens(Landroid/content/Context;)F
    move-result v4
  .line 171
    const-string v1, "clock"
    invoke-static { p0, v1 }, Lcom/techno/technoui/themes/icsmr/systembar/JbTab;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v1
  .line 172
    const-string v2, "iconArea"
    invoke-static { p0, v2 }, Lcom/techno/technoui/themes/icsmr/systembar/JbTab;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v3
  .line 173
    instance-of v2, v1, Landroid/widget/TextView;
    if-eqz v2, :L1
  .line 174
    check-cast v1, Landroid/widget/TextView;
  .line 175
    invoke-virtual { v1 }, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;
    move-result-object v2
    check-cast v2, Landroid/view/ViewGroup;
  .line 176
    if-eqz v2, :L1
  .line 177
    invoke-virtual { v2, v1 }, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
  .line 178
    const/4 v5, 0
    invoke-virtual { v2, v1, v5 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V
  .line 179
    const/4 v5, 2
    const/high16 v6, 0x41d00000
    invoke-virtual { v1, v5, v6 }, Landroid/widget/TextView;->setTextSize(IF)V
  .line 180
    const/high16 v5, 0x41000000
    mul-float/2addr v5, v4
    invoke-static { v5 }, Ljava/lang/Math;->round(F)I
    move-result v5
    const/4 v6, 0
    const/high16 v7, 0x40800000
    mul-float/2addr v7, v4
    invoke-static { v7 }, Ljava/lang/Math;->round(F)I
    move-result v7
    const/high16 v8, 0x40400000
    mul-float/2addr v8, v4
    invoke-static { v8 }, Ljava/lang/Math;->round(F)I
    move-result v8
    invoke-virtual { v1, v5, v6, v7, v8 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 181
    invoke-virtual { v2 }, Landroid/view/ViewGroup;->getPaddingLeft()I
    move-result v1
    invoke-virtual { v2 }, Landroid/view/ViewGroup;->getPaddingTop()I
    move-result v5
    const/high16 v6, 0x41800000
    mul-float/2addr v4, v6
    invoke-static { v4 }, Ljava/lang/Math;->round(F)I
    move-result v4
    invoke-virtual { v2 }, Landroid/view/ViewGroup;->getPaddingBottom()I
    move-result v6
    invoke-virtual { v2, v1, v5, v4, v6 }, Landroid/view/ViewGroup;->setPadding(IIII)V
  :L1
  .line 184
    instance-of v1, v3, Landroid/widget/LinearLayout;
    if-eqz v1, :L2
  .line 185
    move-object v0, v3
    check-cast v0, Landroid/widget/LinearLayout;
    move-object v1, v0
  .line 186
    const/16 v2, 21
    invoke-virtual { v1, v2 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 187
    const v2, 1053609165
    invoke-virtual { v1, v2 }, Landroid/widget/LinearLayout;->setAlpha(F)V
  :L2
  .line 192
    return-void
  :L3
  .line 189
    move-exception v1
    goto :L2
.end method

.method public static barH(Landroid/content/Context;)I
  .registers 3
  .prologue
  .line 66
    const/high16 v0, 0x42400000
    invoke-static { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/JbTab;->dens(Landroid/content/Context;)F
    move-result v1
    mul-float/2addr v0, v1
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
    return v0
.end method

.method static dens(Landroid/content/Context;)F
  .registers 2
  .prologue
  .line 62
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    return v0
.end method

.method public static fit(Landroid/view/View;Z)V
  .registers 4
  .prologue
  .line 85
    invoke-virtual { p0 }, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;
    move-result-object v0
    new-instance v1, Lcom/techno/technoui/themes/icsmr/systembar/JbTab$1;
    invoke-direct { v1, p0, p1 }, Lcom/techno/technoui/themes/icsmr/systembar/JbTab$1;-><init>(Landroid/view/View;Z)V
    invoke-virtual { v0, v1 }, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V
  .line 129
    return-void
.end method

.method private static get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 4
  :L0
  .prologue
  .line 158
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v0
    invoke-virtual { v0, p1 }, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;
    move-result-object v0
  .line 159
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Ljava/lang/reflect/Field;->setAccessible(Z)V
  .line 160
    invoke-virtual { v0, p0 }, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;
  :L1
    move-result-object v0
  :L2
  .line 162
    return-object v0
  :L3
  .line 161
    move-exception v0
  .line 162
    const/4 v0, 0
    goto :L2
.end method

.method public static m(I)I
  .catch Ljava/lang/Throwable; { :L1 .. :L2 } :L3
  .registers 5
  .prologue
  .line 30
    sget-boolean v0, Lcom/techno/technoui/themes/icsmr/systembar/JbTab;->sGb:Z
    if-eqz v0, :L0
    sget-object v0, Lcom/techno/technoui/themes/icsmr/systembar/JbTab;->sRes:Landroid/content/res/Resources;
    if-nez v0, :L1
  :L0
  .line 44
    return p0
  :L1
  .line 34
    sget-object v0, Lcom/techno/technoui/themes/icsmr/systembar/JbTab;->sRes:Landroid/content/res/Resources;
    invoke-virtual { v0, p0 }, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;
    move-result-object v0
  .line 35
    const-string v1, "jb_"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L0
  .line 36
    sget-object v1, Lcom/techno/technoui/themes/icsmr/systembar/JbTab;->sRes:Landroid/content/res/Resources;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "gb_"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const/4 v3, 3
    invoke-virtual { v0, v3 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v2, "drawable"
    sget-object v3, Lcom/techno/technoui/themes/icsmr/systembar/JbTab;->sPkg:Ljava/lang/String;
    invoke-virtual { v1, v0, v2, v3 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
  :L2
    move-result v0
  .line 37
    if-eqz v0, :L0
    move p0, v0
  .line 38
    goto :L0
  :L3
  .line 41
    move-exception v0
    goto :L0
.end method

.method static metrics(Landroid/content/Context;)Landroid/util/DisplayMetrics;
  .registers 3
  .prologue
  .line 74
    new-instance v1, Landroid/util/DisplayMetrics;
    invoke-direct { v1 }, Landroid/util/DisplayMetrics;-><init>()V
  .line 76
    const-string v0, "window"
    invoke-virtual { p0, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/WindowManager;
    invoke-interface { v0 }, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;
    move-result-object v0
    invoke-virtual { v0, v1 }, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V
  .line 77
    return-object v1
.end method

.method public static navW(Landroid/content/Context;)I
  .registers 3
  .prologue
  .line 70
    const/high16 v0, 0x43700000
    invoke-static { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/JbTab;->dens(Landroid/content/Context;)F
    move-result v1
    mul-float/2addr v0, v1
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
    return v0
.end method

.method public static on(Landroid/content/Context;)Z
  .catch Ljava/lang/Throwable; { :L0 .. :L2 } :L4
  .registers 4
  .prologue
    const/4 v0, 0
  :L0
  .line 55
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/systembar/SysBar;->v32(Landroid/content/Context;)Z
    move-result v1
    if-nez v1, :L1
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/systembar/SysBar;->v41(Landroid/content/Context;)Z
    move-result v1
    if-eqz v1, :L3
  :L1
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object v1
    iget v1, v1, Landroid/content/res/Configuration;->smallestScreenWidthDp:I
  :L2
    const/16 v2, 600
    if-lt v1, v2, :L3
    const/4 v0, 1
  :L3
  .line 57
    return v0
  :L4
  .line 56
    move-exception v1
    goto :L3
.end method

.method public static ph(Landroid/content/Context;)I
  .registers 3
  .prologue
  .line 145
    invoke-static { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/JbTab;->metrics(Landroid/content/Context;)Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I
    invoke-static { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/JbTab;->barH(Landroid/content/Context;)I
    move-result v1
    sub-int/2addr v0, v1
    return v0
.end method

.method public static phone()V
  .registers 1
  .prologue
  .line 153
    const/4 v0, 0
    sput-boolean v0, Lcom/techno/technoui/themes/icsmr/systembar/JbTab;->sOn:Z
  .line 154
    return-void
.end method

.method public static pw(Landroid/content/Context;)I
  .registers 4
  .prologue
  .line 138
    invoke-static { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/JbTab;->metrics(Landroid/content/Context;)Landroid/util/DisplayMetrics;
    move-result-object v1
  .line 139
    const/4 v0, 1
    sput-boolean v0, Lcom/techno/technoui/themes/icsmr/systembar/JbTab;->sOn:Z
  .line 140
    iget v0, v1, Landroid/util/DisplayMetrics;->widthPixels:I
    sput v0, Lcom/techno/technoui/themes/icsmr/systembar/JbTab;->sW:I
  .line 141
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/systembar/SysBar;->v32(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L1
    const/high16 v0, 0x44000000
  :L0
    iget v2, v1, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr v0, v2
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(II)I
    move-result v0
    return v0
  :L1
    const/high16 v0, 0x43d00000
    goto :L0
.end method

.method public static px(I)I
  .registers 3
  .prologue
    const/4 v0, 0
  .line 149
    sget-boolean v1, Lcom/techno/technoui/themes/icsmr/systembar/JbTab;->sOn:Z
    if-eqz v1, :L0
    sget v1, Lcom/techno/technoui/themes/icsmr/systembar/JbTab;->sW:I
    sub-int/2addr v1, p0
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(II)I
    move-result v0
  :L0
    return v0
.end method

.method public static statusW(Landroid/content/Context;)I
  .registers 4
  .prologue
  .line 133
    const/4 v0, 1
    invoke-static { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/JbTab;->metrics(Landroid/content/Context;)Landroid/util/DisplayMetrics;
    move-result-object v1
    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I
    invoke-static { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/JbTab;->navW(Landroid/content/Context;)I
    move-result v2
    sub-int/2addr v1, v2
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(II)I
    move-result v0
    return v0
.end method

.method public static touch(Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;Landroid/view/View;Landroid/view/MotionEvent;)Z
  .registers 8
  .prologue
    const/4 v4, 0
    const/4 v3, 1
  .line 196
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v0
  .line 197
    if-nez v0, :L1
  .line 198
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getRawX()F
    move-result v0
    sput v0, Lcom/techno/technoui/themes/icsmr/systembar/JbTab;->sDx:F
  .line 199
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v0
    sput v0, Lcom/techno/technoui/themes/icsmr/systembar/JbTab;->sDy:F
  .line 200
    sput-boolean v3, Lcom/techno/technoui/themes/icsmr/systembar/JbTab;->sDown:Z
  :L0
  .line 214
    return v3
  :L1
  .line 201
    if-ne v0, v3, :L4
  .line 202
    invoke-virtual { p1 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I
    move-result v0
  .line 203
    sget-boolean v1, Lcom/techno/technoui/themes/icsmr/systembar/JbTab;->sDown:Z
    if-eqz v1, :L2
    if-eqz p0, :L2
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getRawX()F
    move-result v1
    sget v2, Lcom/techno/technoui/themes/icsmr/systembar/JbTab;->sDx:F
    sub-float/2addr v1, v2
    invoke-static { v1 }, Ljava/lang/Math;->abs(F)F
    move-result v1
    int-to-float v2, v0
    cmpg-float v1, v1, v2
    if-gez v1, :L2
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v1
    sget v2, Lcom/techno/technoui/themes/icsmr/systembar/JbTab;->sDy:F
    sub-float/2addr v1, v2
    invoke-static { v1 }, Ljava/lang/Math;->abs(F)F
    move-result v1
    int-to-float v0, v0
    cmpg-float v0, v1, v0
    if-gez v0, :L2
  .line 204
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->isOpen()Z
    move-result v0
    if-eqz v0, :L3
  .line 205
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->collapse()V
  :L2
  .line 210
    sput-boolean v4, Lcom/techno/technoui/themes/icsmr/systembar/JbTab;->sDown:Z
    goto :L0
  :L3
  .line 207
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->expand()V
    goto :L2
  :L4
  .line 211
    const/4 v1, 3
    if-ne v0, v1, :L0
  .line 212
    sput-boolean v4, Lcom/techno/technoui/themes/icsmr/systembar/JbTab;->sDown:Z
    goto :L0
.end method
