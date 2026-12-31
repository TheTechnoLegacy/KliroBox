.class public final Lcom/techno/technoui/themes/common/recents/RcPanel;
.super Ljava/lang/Object;
.source "RcPanel.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;
  }
.end annotation

.field final static BG:I = 2130838472

.field final static BG_DRAG:I = 2130838474

.field final static BG_PRESS:I = 2130838473

.field final static H:Landroid/os/Handler;

.field static act:Landroid/app/Activity;

.field static bgGrad:Landroid/graphics/drawable/GradientDrawable;

.field static bgView:Landroid/view/View;

.field static builtOnce:Z

.field static density:F

.field static firstParts:[Landroid/view/View;

.field static gen:I

.field static list:Landroid/widget/LinearLayout;

.field static listLt:Landroid/animation/LayoutTransition;

.field static none:Landroid/widget/TextView;

.field static offY:I

.field static root:Landroid/view/View;

.field static scrH:I

.field static scrW:I

.field static scroller:Landroid/widget/ScrollView;

.field static starting:Z

.field static svc:Landroid/accessibilityservice/AccessibilityService;

.field final static thumbViews:Ljava/util/HashMap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/HashMap",
      "<",
      "Ljava/lang/String;",
      "Landroid/widget/ImageView;",
      ">;"
    }
  .end annotation
.end field

.field static ui:Landroid/content/Context;

.field static wallOk:Z

.field static wm:Landroid/view/WindowManager;

.method static constructor <clinit>()V
  .registers 2
  .prologue
  .line 44
    new-instance v0, Landroid/os/Handler;
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v1
    invoke-direct { v0, v1 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    sput-object v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->H:Landroid/os/Handler;
  .line 50
    const/high16 v0, 0x3f800000
    sput v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->density:F
  .line 114
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    sput-object v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->thumbViews:Ljava/util/HashMap;
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .prologue
  .line 39
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static animateFirst()V
  .registers 9
  .prologue
    const/4 v8, 0
  .line 276
    sget-object v1, Lcom/techno/technoui/themes/common/recents/RcPanel;->firstParts:[Landroid/view/View;
  .line 277
    const/4 v0, 0
    sput-object v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->firstParts:[Landroid/view/View;
  .line 278
    if-nez v1, :L1
  :L0
  .line 288
    return-void
  :L1
  .line 281
    new-instance v2, Landroid/view/animation/DecelerateInterpolator;
    const/high16 v0, 0x3fc00000
    invoke-direct { v2, v0 }, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V
  .line 282
    array-length v3, v1
    const/4 v0, 0
  :L2
    if-ge v0, v3, :L0
    aget-object v4, v1, v0
  .line 283
    if-eqz v4, :L3
  .line 284
    invoke-virtual { v4 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v4
    invoke-virtual { v4, v8 }, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v4
    invoke-virtual { v4, v8 }, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v4
    const/high16 v5, 0x3f800000
    invoke-virtual { v4, v5 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v4
    const-wide/16 v6, 150
    invoke-virtual { v4, v6, v7 }, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v4
    const-wide/16 v6, 250
    invoke-virtual { v4, v6, v7 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v4
  .line 285
    invoke-virtual { v4, v2 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
  :L3
  .line 282
    add-int/lit8 v0, v0, 1
    goto :L2
.end method

.method public static attach(Landroid/app/Activity;)V
  .registers 10
  .prologue
    const/4 v8, 0
    const/4 v7, -1
    const/4 v6, -2
    const/4 v5, 1
    const/4 v4, 0
  .line 178
    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    if-nez v0, :L1
  .line 179
    invoke-virtual { p0 }, Landroid/app/Activity;->finish()V
  :L0
  .line 249
    return-void
  :L1
  .line 182
    sput-object p0, Lcom/techno/technoui/themes/common/recents/RcPanel;->act:Landroid/app/Activity;
  .line 183
    sput-object p0, Lcom/techno/technoui/themes/common/recents/RcPanel;->ui:Landroid/content/Context;
  .line 184
    sput-boolean v4, Lcom/techno/technoui/themes/common/recents/RcPanel;->starting:Z
  .line 185
    invoke-virtual { p0 }, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    sput v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->density:F
  .line 186
    sget v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->gen:I
    add-int/lit8 v0, v0, 1
    sput v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->gen:I
  .line 187
    sput-boolean v4, Lcom/techno/technoui/themes/common/recents/RcPanel;->builtOnce:Z
  .line 188
    sput-object v8, Lcom/techno/technoui/themes/common/recents/RcPanel;->firstParts:[Landroid/view/View;
  .line 189
    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->thumbViews:Ljava/util/HashMap;
    invoke-virtual { v0 }, Ljava/util/HashMap;->clear()V
  .line 191
    new-instance v0, Landroid/widget/FrameLayout;
    invoke-direct { v0, p0 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 192
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;
    sget-object v2, Landroid/graphics/drawable/GradientDrawable$Orientation;->BOTTOM_TOP:Landroid/graphics/drawable/GradientDrawable$Orientation;
    const/4 v3, 2
    new-array v3, v3, [I
    fill-array-data v3, :L2
    invoke-direct { v1, v2, v3 }, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V
  .line 194
    sput-boolean v5, Lcom/techno/technoui/themes/common/recents/RcPanel;->wallOk:Z
  .line 195
    invoke-virtual { v0, v1 }, Landroid/widget/FrameLayout;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 196
    sput-object v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->bgView:Landroid/view/View;
  .line 197
    sput-object v1, Lcom/techno/technoui/themes/common/recents/RcPanel;->bgGrad:Landroid/graphics/drawable/GradientDrawable;
  .line 198
    new-instance v1, Lcom/techno/technoui/themes/common/recents/RcPanel$4;
    invoke-direct { v1 }, Lcom/techno/technoui/themes/common/recents/RcPanel$4;-><init>()V
    invoke-virtual { v0, v1 }, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 205
    new-instance v1, Landroid/widget/ScrollView;
    invoke-direct { v1, p0 }, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V
  .line 206
    sput-object v1, Lcom/techno/technoui/themes/common/recents/RcPanel;->scroller:Landroid/widget/ScrollView;
  .line 207
    invoke-virtual { v1, v4 }, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V
  .line 208
    invoke-virtual { v1, v5 }, Landroid/widget/ScrollView;->setVerticalFadingEdgeEnabled(Z)V
  .line 209
    const/high16 v2, 0x41200000
    invoke-static { v2 }, Lcom/techno/technoui/themes/common/recents/RcPanel;->dp(F)I
    move-result v2
    invoke-virtual { v1, v2 }, Landroid/widget/ScrollView;->setFadingEdgeLength(I)V
  .line 210
    invoke-virtual { v1, v4 }, Landroid/widget/ScrollView;->setClipToPadding(Z)V
  .line 211
    invoke-virtual { v1, v4 }, Landroid/widget/ScrollView;->setClipChildren(Z)V
  .line 212
    new-instance v2, Lcom/techno/technoui/themes/common/recents/RcPanel$5;
    invoke-direct { v2 }, Lcom/techno/technoui/themes/common/recents/RcPanel$5;-><init>()V
    invoke-virtual { v1, v2 }, Landroid/widget/ScrollView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 218
    new-instance v2, Landroid/widget/LinearLayout;
    invoke-direct { v2, p0 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    sput-object v2, Lcom/techno/technoui/themes/common/recents/RcPanel;->list:Landroid/widget/LinearLayout;
  .line 219
    sget-object v2, Lcom/techno/technoui/themes/common/recents/RcPanel;->list:Landroid/widget/LinearLayout;
    invoke-virtual { v2, v5 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 220
    sget-object v2, Lcom/techno/technoui/themes/common/recents/RcPanel;->list:Landroid/widget/LinearLayout;
    invoke-virtual { v2, v4 }, Landroid/widget/LinearLayout;->setClipToPadding(Z)V
  .line 221
    sget-object v2, Lcom/techno/technoui/themes/common/recents/RcPanel;->list:Landroid/widget/LinearLayout;
    invoke-virtual { v2, v4 }, Landroid/widget/LinearLayout;->setClipChildren(Z)V
  .line 222
    sget-object v2, Lcom/techno/technoui/themes/common/recents/RcPanel;->list:Landroid/widget/LinearLayout;
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v3, v7, v6 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v2, v3 }, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 223
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v2, v7, v7 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
  .line 224
    invoke-virtual { v0, v1, v2 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 226
    new-instance v1, Landroid/widget/TextView;
    invoke-direct { v1, p0 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    sput-object v1, Lcom/techno/technoui/themes/common/recents/RcPanel;->none:Landroid/widget/TextView;
  .line 227
    sget-object v1, Lcom/techno/technoui/themes/common/recents/RcPanel;->none:Landroid/widget/TextView;
    const-string v2, "No recent apps"
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 228
    sget-object v1, Lcom/techno/technoui/themes/common/recents/RcPanel;->none:Landroid/widget/TextView;
    const/high16 v2, 0x41a00000
    invoke-virtual { v1, v5, v2 }, Landroid/widget/TextView;->setTextSize(IF)V
  .line 229
    sget-object v1, Lcom/techno/technoui/themes/common/recents/RcPanel;->none:Landroid/widget/TextView;
    const v2, -13388315
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 230
    sget-object v1, Lcom/techno/technoui/themes/common/recents/RcPanel;->none:Landroid/widget/TextView;
    invoke-virtual { v1, v5 }, Landroid/widget/TextView;->setGravity(I)V
  .line 231
    sget-object v1, Lcom/techno/technoui/themes/common/recents/RcPanel;->none:Landroid/widget/TextView;
    const/16 v2, 8
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 232
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v1, v6, v6 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
  .line 233
    const/16 v2, 17
    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I
  .line 234
    sget-object v2, Lcom/techno/technoui/themes/common/recents/RcPanel;->none:Landroid/widget/TextView;
    invoke-virtual { v0, v2, v1 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 236
    invoke-virtual { p0, v0 }, Landroid/app/Activity;->setContentView(Landroid/view/View;)V
  .line 237
    sput-object v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->root:Landroid/view/View;
  .line 239
    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/recents/RcStore;->merged(Landroid/content/Context;)Ljava/util/List;
    move-result-object v0
  .line 240
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/recents/RcPanel;->build(Ljava/util/List;)V
  .line 241
    new-instance v1, Landroid/animation/LayoutTransition;
    invoke-direct { v1 }, Landroid/animation/LayoutTransition;-><init>()V
  .line 242
    const-wide/16 v2, 200
    invoke-virtual { v1, v2, v3 }, Landroid/animation/LayoutTransition;->setDuration(J)V
  .line 243
    const-wide/16 v2, 0
    invoke-virtual { v1, v5, v2, v3 }, Landroid/animation/LayoutTransition;->setStartDelay(IJ)V
  .line 244
    const/4 v2, 3
    invoke-virtual { v1, v2, v8 }, Landroid/animation/LayoutTransition;->setAnimator(ILandroid/animation/Animator;)V
  .line 245
    sput-object v1, Lcom/techno/technoui/themes/common/recents/RcPanel;->listLt:Landroid/animation/LayoutTransition;
  .line 246
    sget-object v2, Lcom/techno/technoui/themes/common/recents/RcPanel;->list:Landroid/widget/LinearLayout;
    invoke-virtual { v2, v1 }, Landroid/widget/LinearLayout;->setLayoutTransition(Landroid/animation/LayoutTransition;)V
  .line 247
    sget v1, Lcom/techno/technoui/themes/common/recents/RcPanel;->gen:I
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/common/recents/RcPanel;->loadAsync(Ljava/util/List;I)V
  .line 248
    invoke-static { }, Lcom/techno/technoui/themes/common/recents/RcPanel;->animateFirst()V
    goto/16 :L0
  .line 192
  :L2
  .array-data 4
    0xe0000000
    0x99000000
  .end array-data
.end method

.method static build(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List",
      "<",
      "Lcom/techno/technoui/themes/common/recents/RcItem;",
      ">;)V"
    }
  .end annotation
  .registers 8
  .prologue
    const/4 v1, 0
  .line 291
    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->list:Landroid/widget/LinearLayout;
    if-nez v0, :L1
  :L0
  .line 329
    return-void
  :L1
  .line 294
    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->list:Landroid/widget/LinearLayout;
    const/4 v2, 0
    invoke-virtual { v0, v2 }, Landroid/widget/LinearLayout;->setLayoutTransition(Landroid/animation/LayoutTransition;)V
  .line 295
    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->list:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->removeAllViews()V
  .line 296
    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->thumbViews:Ljava/util/HashMap;
    invoke-virtual { v0 }, Ljava/util/HashMap;->clear()V
  .line 297
    invoke-interface { p0 }, Ljava/util/List;->size()I
    move-result v0
    add-int/lit8 v0, v0, -1
    move v2, v0
  :L2
    if-ltz v2, :L3
  .line 298
    sget-object v3, Lcom/techno/technoui/themes/common/recents/RcPanel;->list:Landroid/widget/LinearLayout;
    invoke-interface { p0, v2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/common/recents/RcItem;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/recents/RcPanel;->item(Lcom/techno/technoui/themes/common/recents/RcItem;)Landroid/view/View;
    move-result-object v0
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v5, -1
    const/4 v6, -2
    invoke-direct { v4, v5, v6 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v3, v0, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 297
    add-int/lit8 v0, v2, -1
    move v2, v0
    goto :L2
  :L3
  .line 300
    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->none:Landroid/widget/TextView;
    if-eqz v0, :L5
  .line 301
    sget-object v2, Lcom/techno/technoui/themes/common/recents/RcPanel;->none:Landroid/widget/TextView;
    invoke-interface { p0 }, Ljava/util/List;->isEmpty()Z
    move-result v0
    if-eqz v0, :L8
    move v0, v1
  :L4
    invoke-virtual { v2, v0 }, Landroid/widget/TextView;->setVisibility(I)V
  :L5
  .line 303
    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->list:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->getChildCount()I
    move-result v0
    if-lez v0, :L10
    sget-boolean v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->builtOnce:Z
    if-nez v0, :L10
  .line 304
    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->list:Landroid/widget/LinearLayout;
    sget-object v2, Lcom/techno/technoui/themes/common/recents/RcPanel;->list:Landroid/widget/LinearLayout;
    invoke-virtual { v2 }, Landroid/widget/LinearLayout;->getChildCount()I
    move-result v2
    add-int/lit8 v2, v2, -1
    invoke-virtual { v0, v2 }, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v0
  .line 305
    invoke-virtual { v0 }, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Landroid/view/View;
  .line 306
    if-eqz v0, :L10
  .line 307
    array-length v2, v0
  :L6
    if-ge v1, v2, :L9
    aget-object v3, v0, v1
  .line 308
    if-eqz v3, :L7
  .line 309
    const/4 v4, 0
    invoke-virtual { v3, v4 }, Landroid/view/View;->setAlpha(F)V
  .line 310
    const/high16 v4, 0x420c0000
    invoke-static { v4 }, Lcom/techno/technoui/themes/common/recents/RcPanel;->dp(F)I
    move-result v4
    neg-int v4, v4
    int-to-float v4, v4
    invoke-virtual { v3, v4 }, Landroid/view/View;->setTranslationX(F)V
  :L7
  .line 307
    add-int/lit8 v1, v1, 1
    goto :L6
  :L8
  .line 301
    const/16 v0, 8
    goto :L4
  :L9
  .line 313
    sput-object v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->firstParts:[Landroid/view/View;
  :L10
  .line 316
    const/4 v0, 1
    sput-boolean v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->builtOnce:Z
  .line 317
    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->scroller:Landroid/widget/ScrollView;
    if-eqz v0, :L11
  .line 318
    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->scroller:Landroid/widget/ScrollView;
  .line 319
    new-instance v1, Lcom/techno/technoui/themes/common/recents/RcPanel$6;
    invoke-direct { v1, v0 }, Lcom/techno/technoui/themes/common/recents/RcPanel$6;-><init>(Landroid/widget/ScrollView;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z
  :L11
  .line 326
    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->listLt:Landroid/animation/LayoutTransition;
    if-eqz v0, :L0
  .line 327
    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->list:Landroid/widget/LinearLayout;
    sget-object v1, Lcom/techno/technoui/themes/common/recents/RcPanel;->listLt:Landroid/animation/LayoutTransition;
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setLayoutTransition(Landroid/animation/LayoutTransition;)V
    goto/16 :L0
.end method

.method static dimen(Landroid/content/res/Resources;Ljava/lang/String;)I
  .registers 4
  .prologue
  .line 138
    const-string v0, "dimen"
    const-string v1, "android"
    invoke-virtual { p0, p1, v0, v1 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
  .line 139
    if-lez v0, :L1
    invoke-virtual { p0, v0 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method static dp(F)I
  .registers 2
  .prologue
  .line 117
    sget v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->density:F
    mul-float/2addr v0, p0
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
    return v0
.end method

.method static gone(Landroid/app/Activity;)V
  .registers 3
  .prologue
    const/4 v1, 0
  .line 252
    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->act:Landroid/app/Activity;
    if-ne v0, p0, :L0
  .line 253
    sput-object v1, Lcom/techno/technoui/themes/common/recents/RcPanel;->act:Landroid/app/Activity;
  .line 254
    sput-object v1, Lcom/techno/technoui/themes/common/recents/RcPanel;->root:Landroid/view/View;
  .line 255
    const/4 v0, 0
    sput-boolean v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->starting:Z
  .line 256
    sget v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->gen:I
    add-int/lit8 v0, v0, 1
    sput v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->gen:I
  :L0
  .line 258
    return-void
.end method

.method public static hide()V
  .registers 3
  .prologue
    const/4 v1, 0
    const/4 v2, 0
  .line 261
    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->act:Landroid/app/Activity;
  .line 262
    sput-boolean v2, Lcom/techno/technoui/themes/common/recents/RcPanel;->starting:Z
  .line 263
    if-nez v0, :L1
  :L0
  .line 271
    return-void
  :L1
  .line 266
    sput-object v1, Lcom/techno/technoui/themes/common/recents/RcPanel;->act:Landroid/app/Activity;
  .line 267
    sput-object v1, Lcom/techno/technoui/themes/common/recents/RcPanel;->root:Landroid/view/View;
  .line 268
    sget v1, Lcom/techno/technoui/themes/common/recents/RcPanel;->gen:I
    add-int/lit8 v1, v1, 1
    sput v1, Lcom/techno/technoui/themes/common/recents/RcPanel;->gen:I
  .line 269
    invoke-virtual { v0 }, Landroid/app/Activity;->finish()V
  .line 270
    const v1, 17432577
    invoke-virtual { v0, v2, v1 }, Landroid/app/Activity;->overridePendingTransition(II)V
    goto :L0
.end method

.method public static isShowing()Z
  .registers 1
  .prologue
  .line 126
    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->act:Landroid/app/Activity;
    if-nez v0, :L0
    sget-boolean v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->starting:Z
    if-eqz v0, :L2
  :L0
    const/4 v0, 1
  :L1
    return v0
  :L2
    const/4 v0, 0
    goto :L1
.end method

.method static item(Lcom/techno/technoui/themes/common/recents/RcItem;)Landroid/view/View;
  .registers 15
  .prologue
  .line 434
    sget-object v1, Lcom/techno/technoui/themes/common/recents/RcPanel;->ui:Landroid/content/Context;
  .line 435
    new-instance v2, Landroid/widget/FrameLayout;
    invoke-direct { v2, v1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 436
    const/4 v0, 0
    invoke-virtual { v2, v0 }, Landroid/widget/FrameLayout;->setClipChildren(Z)V
  .line 437
    const/4 v0, 0
    invoke-virtual { v2, v0 }, Landroid/widget/FrameLayout;->setClipToPadding(Z)V
  .line 439
    new-instance v3, Landroid/widget/RelativeLayout;
    invoke-direct { v3, v1 }, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V
  .line 440
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v4, -2
    const/4 v5, -2
    invoke-direct { v0, v4, v5 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
  .line 441
    const/4 v4, 1
    iput v4, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I
  .line 442
    invoke-virtual { v2, v3, v0 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 444
    invoke-static { }, Landroid/view/View;->generateViewId()I
    move-result v4
  .line 445
    invoke-static { }, Landroid/view/View;->generateViewId()I
    move-result v5
  .line 446
    invoke-static { }, Landroid/view/View;->generateViewId()I
    move-result v6
  .line 447
    invoke-static { }, Landroid/view/View;->generateViewId()I
    move-result v7
  .line 450
    new-instance v8, Landroid/widget/TextView;
    invoke-direct { v8, v1 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 451
    invoke-virtual { v8, v4 }, Landroid/widget/TextView;->setId(I)V
  .line 452
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcItem;->label:Ljava/lang/CharSequence;
    invoke-virtual { v8, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 453
    const/4 v0, 1
    const/high16 v9, 0x41600000
    invoke-virtual { v8, v0, v9 }, Landroid/widget/TextView;->setTextSize(IF)V
  .line 454
    const/4 v0, -1
    invoke-virtual { v8, v0 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 455
    const/4 v0, 1
    invoke-virtual { v8, v0 }, Landroid/widget/TextView;->setSingleLine(Z)V
  .line 456
    sget-object v0, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;
    invoke-virtual { v8, v0 }, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V
  .line 457
    const/4 v0, 0
    const/high16 v9, 0x40000000
    invoke-static { v9 }, Lcom/techno/technoui/themes/common/recents/RcPanel;->dp(F)I
    move-result v9
    const/4 v10, 0
    const/4 v11, 0
    invoke-virtual { v8, v0, v9, v10, v11 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 458
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;
    const/high16 v9, 0x42b00000
    invoke-static { v9 }, Lcom/techno/technoui/themes/common/recents/RcPanel;->dp(F)I
    move-result v9
    const/4 v10, -2
    invoke-direct { v0, v9, v10 }, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V
  .line 459
    const/16 v9, 9
    invoke-virtual { v0, v9 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
  .line 460
    const/4 v9, 6
    invoke-virtual { v0, v9, v6 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V
  .line 461
    invoke-virtual { v3, v8, v0 }, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 464
    new-instance v9, Landroid/widget/FrameLayout;
    invoke-direct { v9, v1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 465
    invoke-virtual { v9, v5 }, Landroid/widget/FrameLayout;->setId(I)V
  .line 466
    invoke-virtual { v1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
  .line 467
    const v10, 2130838472
    invoke-virtual { v0, v10 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v10
    invoke-virtual { v9, v10 }, Landroid/widget/FrameLayout;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 468
    new-instance v10, Landroid/graphics/drawable/StateListDrawable;
    invoke-direct { v10 }, Landroid/graphics/drawable/StateListDrawable;-><init>()V
  .line 469
    const/4 v11, 1
    new-array v11, v11, [I
    const/4 v12, 0
    const v13, 16842913
    aput v13, v11, v12
    const v12, 2130838473
    invoke-virtual { v0, v12 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v12
    invoke-virtual { v10, v11, v12 }, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V
  .line 470
    const/4 v11, 1
    new-array v11, v11, [I
    const/4 v12, 0
    const v13, 16842919
    aput v13, v11, v12
    const v12, 2130838473
    invoke-virtual { v0, v12 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v12
    invoke-virtual { v10, v11, v12 }, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V
  .line 471
    const/4 v11, 1
    new-array v11, v11, [I
    const/4 v12, 0
    const v13, 16843518
    aput v13, v11, v12
    const v12, 2130838474
    invoke-virtual { v0, v12 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v10, v11, v0 }, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V
  .line 472
    const/4 v0, 0
    new-array v0, v0, [I
    new-instance v11, Landroid/graphics/drawable/ColorDrawable;
    const/4 v12, 0
    invoke-direct { v11, v12 }, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V
    invoke-virtual { v10, v0, v11 }, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V
  .line 473
    invoke-virtual { v9, v10 }, Landroid/widget/FrameLayout;->setForeground(Landroid/graphics/drawable/Drawable;)V
  .line 474
    new-instance v10, Landroid/widget/ImageView;
    invoke-direct { v10, v1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
  .line 475
    const/high16 v0, 0x88000000
    invoke-virtual { v10, v0 }, Landroid/widget/ImageView;->setBackgroundColor(I)V
  .line 476
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;
    const/high16 v11, 0x43240000
    invoke-static { v11 }, Lcom/techno/technoui/themes/common/recents/RcPanel;->dp(F)I
    move-result v11
    const/high16 v12, 0x43110000
    invoke-static { v12 }, Lcom/techno/technoui/themes/common/recents/RcPanel;->dp(F)I
    move-result v12
    invoke-direct { v0, v11, v12 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v9, v10, v0 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 477
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;
    const/4 v11, -2
    const/4 v12, -2
    invoke-direct { v0, v11, v12 }, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V
  .line 478
    const/16 v11, 10
    invoke-virtual { v0, v11 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
  .line 479
    const/4 v11, 1
    invoke-virtual { v0, v11, v4 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V
  .line 480
    const/high16 v11, 0x41a00000
    invoke-static { v11 }, Lcom/techno/technoui/themes/common/recents/RcPanel;->dp(F)I
    move-result v11
    iput v11, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I
  .line 481
    invoke-virtual { v3, v9, v0 }, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 482
    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->thumbViews:Ljava/util/HashMap;
    iget-object v11, p0, Lcom/techno/technoui/themes/common/recents/RcItem;->pkg:Ljava/lang/String;
    invoke-virtual { v0, v11, v10 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 483
    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcStore;->thumbs:Ljava/util/HashMap;
    iget-object v11, p0, Lcom/techno/technoui/themes/common/recents/RcItem;->pkg:Ljava/lang/String;
    invoke-virtual { v0, v11 }, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/graphics/Bitmap;
  .line 484
    if-eqz v0, :L0
    invoke-static { v1 }, Lcom/techno/technoui/themes/common/recents/Rc;->root(Landroid/content/Context;)Z
    move-result v11
    if-eqz v11, :L0
  .line 485
    invoke-static { v10, v0 }, Lcom/techno/technoui/themes/common/recents/RcPanel;->setThumb(Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V
  :L0
  .line 489
    new-instance v0, Landroid/view/View;
    invoke-direct { v0, v1 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
  .line 490
    invoke-virtual { v0, v7 }, Landroid/view/View;->setId(I)V
  .line 491
    const v10, -1711276033
    invoke-virtual { v0, v10 }, Landroid/view/View;->setBackgroundColor(I)V
  .line 492
    new-instance v10, Landroid/widget/RelativeLayout$LayoutParams;
    const/high16 v11, 0x42b00000
    invoke-static { v11 }, Lcom/techno/technoui/themes/common/recents/RcPanel;->dp(F)I
    move-result v11
    const/high16 v12, 0x3f800000
    invoke-static { v12 }, Lcom/techno/technoui/themes/common/recents/RcPanel;->dp(F)I
    move-result v12
    invoke-direct { v10, v11, v12 }, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V
  .line 493
    const/16 v11, 9
    invoke-virtual { v10, v11 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
  .line 494
    const/4 v11, 0
    invoke-virtual { v10, v11, v5 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V
  .line 495
    const/4 v5, 3
    invoke-virtual { v10, v5, v4 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V
  .line 496
    const/high16 v5, 0x40400000
    invoke-static { v5 }, Lcom/techno/technoui/themes/common/recents/RcPanel;->dp(F)I
    move-result v5
    iput v5, v10, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I
  .line 497
    const/high16 v5, 0x40400000
    invoke-static { v5 }, Lcom/techno/technoui/themes/common/recents/RcPanel;->dp(F)I
    move-result v5
    iput v5, v10, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I
  .line 498
    invoke-virtual { v3, v0, v10 }, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 501
    new-instance v5, Landroid/widget/ImageView;
    invoke-direct { v5, v1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
  .line 502
    invoke-virtual { v5, v6 }, Landroid/widget/ImageView;->setId(I)V
  .line 503
    iget-object v6, p0, Lcom/techno/technoui/themes/common/recents/RcItem;->icon:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v5, v6 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 504
    sget-object v6, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v5, v6 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 505
    const/4 v6, 1
    invoke-virtual { v5, v6 }, Landroid/widget/ImageView;->setAdjustViewBounds(Z)V
  .line 506
    const/high16 v6, 0x42400000
    invoke-static { v6 }, Lcom/techno/technoui/themes/common/recents/RcPanel;->dp(F)I
    move-result v6
    invoke-virtual { v5, v6 }, Landroid/widget/ImageView;->setMaxWidth(I)V
  .line 507
    const/high16 v6, 0x42400000
    invoke-static { v6 }, Lcom/techno/technoui/themes/common/recents/RcPanel;->dp(F)I
    move-result v6
    invoke-virtual { v5, v6 }, Landroid/widget/ImageView;->setMaxHeight(I)V
  .line 508
    new-instance v6, Landroid/widget/RelativeLayout$LayoutParams;
    const/4 v10, -2
    const/4 v11, -2
    invoke-direct { v6, v10, v11 }, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V
  .line 509
    const/4 v10, 1
    invoke-virtual { v6, v10, v4 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V
  .line 510
    const/high16 v4, 0x41000000
    invoke-static { v4 }, Lcom/techno/technoui/themes/common/recents/RcPanel;->dp(F)I
    move-result v4
    iput v4, v6, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I
  .line 511
    invoke-virtual { v3, v5, v6 }, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 514
    new-instance v4, Landroid/widget/TextView;
    invoke-direct { v4, v1 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 515
    const/4 v1, 1
    const/high16 v6, 0x41600000
    invoke-virtual { v4, v1, v6 }, Landroid/widget/TextView;->setTextSize(IF)V
  .line 516
    const/4 v1, -1
    invoke-virtual { v4, v1 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 517
    const/4 v1, 1
    invoke-virtual { v4, v1 }, Landroid/widget/TextView;->setSingleLine(Z)V
  .line 518
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;
    const/high16 v6, 0x42b00000
    invoke-static { v6 }, Lcom/techno/technoui/themes/common/recents/RcPanel;->dp(F)I
    move-result v6
    const/4 v10, -2
    invoke-direct { v1, v6, v10 }, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V
  .line 519
    const/16 v6, 9
    invoke-virtual { v1, v6 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
  .line 520
    const/4 v6, 3
    invoke-virtual { v1, v6, v7 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V
  .line 521
    const/high16 v6, 0x40400000
    invoke-static { v6 }, Lcom/techno/technoui/themes/common/recents/RcPanel;->dp(F)I
    move-result v6
    iput v6, v1, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I
  .line 522
    invoke-virtual { v3, v4, v1 }, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 524
    const/4 v1, 3
    new-array v1, v1, [Landroid/view/View;
    const/4 v3, 0
    aput-object v5, v1, v3
    const/4 v3, 1
    aput-object v8, v1, v3
    const/4 v3, 2
    aput-object v0, v1, v3
    invoke-virtual { v2, v1 }, Landroid/widget/FrameLayout;->setTag(Ljava/lang/Object;)V
  .line 525
    new-instance v0, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;
    invoke-direct { v0, v2, v9, p0 }, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;-><init>(Landroid/view/View;Landroid/view/View;Lcom/techno/technoui/themes/common/recents/RcItem;)V
    invoke-virtual { v2, v0 }, Landroid/widget/FrameLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V
  .line 526
    return-object v2
.end method

.method static launch(Lcom/techno/technoui/themes/common/recents/RcItem;)V
  .catch Ljava/lang/Throwable; { :L2 .. :L5 } :L6
  .registers 13
  .prologue
    const/high16 v11, 0x40000000
  .line 530
    sget-object v2, Lcom/techno/technoui/themes/common/recents/RcPanel;->svc:Landroid/accessibilityservice/AccessibilityService;
  .line 531
    sget-object v3, Lcom/techno/technoui/themes/common/recents/RcPanel;->act:Landroid/app/Activity;
  .line 532
    sget-object v1, Lcom/techno/technoui/themes/common/recents/RcPanel;->root:Landroid/view/View;
  .line 533
    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->thumbViews:Ljava/util/HashMap;
    iget-object v4, p0, Lcom/techno/technoui/themes/common/recents/RcItem;->pkg:Ljava/lang/String;
    invoke-virtual { v0, v4 }, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/widget/ImageView;
  .line 534
    if-eqz v2, :L0
    if-eqz v3, :L0
    instance-of v4, v1, Landroid/widget/FrameLayout;
    if-eqz v4, :L0
    if-eqz v0, :L0
    invoke-virtual { v0 }, Landroid/widget/ImageView;->getWidth()I
    move-result v4
    if-nez v4, :L2
  :L0
  .line 535
    invoke-static { }, Lcom/techno/technoui/themes/common/recents/RcPanel;->hide()V
  .line 536
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcItem;->pkg:Ljava/lang/String;
    invoke-static { v2, v0 }, Lcom/techno/technoui/themes/common/recents/RcPanel;->startApp(Landroid/accessibilityservice/AccessibilityService;Ljava/lang/String;)V
  :L1
  .line 587
    return-void
  :L2
  .line 540
    check-cast v1, Landroid/widget/FrameLayout;
  .line 541
    const/4 v4, 2
    new-array v4, v4, [I
  .line 542
    const/4 v5, 2
    new-array v5, v5, [I
  .line 543
    invoke-virtual { v0, v4 }, Landroid/widget/ImageView;->getLocationOnScreen([I)V
  .line 544
    invoke-virtual { v1, v5 }, Landroid/widget/FrameLayout;->getLocationOnScreen([I)V
  .line 545
    invoke-virtual { v0 }, Landroid/widget/ImageView;->getWidth()I
    move-result v6
  .line 546
    invoke-virtual { v0 }, Landroid/widget/ImageView;->getHeight()I
    move-result v7
  .line 547
    new-instance v8, Landroid/widget/ImageView;
    invoke-direct { v8, v3 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
  .line 548
    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcStore;->thumbs:Ljava/util/HashMap;
    iget-object v9, p0, Lcom/techno/technoui/themes/common/recents/RcItem;->pkg:Ljava/lang/String;
    invoke-virtual { v0, v9 }, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/graphics/Bitmap;
  .line 549
    const/high16 v9, 0xff000000
    invoke-virtual { v8, v9 }, Landroid/widget/ImageView;->setBackgroundColor(I)V
  .line 550
    if-eqz v0, :L3
  .line 551
    invoke-virtual { v8, v0 }, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V
  .line 552
    sget-object v0, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v8, v0 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  :L3
  .line 554
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v0, v6, v7 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
  .line 555
    const/4 v9, 0
    aget v9, v4, v9
    const/4 v10, 0
    aget v10, v5, v10
    sub-int/2addr v9, v10
    iput v9, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I
  .line 556
    const/4 v9, 1
    aget v4, v4, v9
    const/4 v9, 1
    aget v5, v5, v9
    sub-int/2addr v4, v5
    iput v4, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I
  .line 557
    invoke-virtual { v1, v8, v0 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 558
    invoke-virtual { v1 }, Landroid/widget/FrameLayout;->getWidth()I
    move-result v4
  .line 559
    invoke-virtual { v1 }, Landroid/widget/FrameLayout;->getHeight()I
    move-result v1
  .line 560
    int-to-float v5, v4
    int-to-float v9, v6
    div-float/2addr v5, v9
    int-to-float v9, v1
    int-to-float v10, v7
    div-float/2addr v9, v10
    invoke-static { v5, v9 }, Ljava/lang/Math;->max(FF)F
    move-result v5
  .line 561
    int-to-float v4, v4
    div-float/2addr v4, v11
    iget v9, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I
    int-to-float v9, v9
    int-to-float v10, v6
    div-float/2addr v10, v11
    add-float/2addr v9, v10
    sub-float/2addr v4, v9
  .line 562
    int-to-float v1, v1
    div-float/2addr v1, v11
    iget v0, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I
    int-to-float v0, v0
    int-to-float v9, v7
    div-float/2addr v9, v11
    add-float/2addr v0, v9
    sub-float v0, v1, v0
  .line 563
    int-to-float v1, v6
    div-float/2addr v1, v11
    invoke-virtual { v8, v1 }, Landroid/widget/ImageView;->setPivotX(F)V
  .line 564
    int-to-float v1, v7
    div-float/2addr v1, v11
    invoke-virtual { v8, v1 }, Landroid/widget/ImageView;->setPivotY(F)V
  .line 565
    new-instance v1, Landroid/view/animation/DecelerateInterpolator;
    const/high16 v6, 0x3fc00000
    invoke-direct { v1, v6 }, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V
  .line 566
    invoke-virtual { v8 }, Landroid/widget/ImageView;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v6
    invoke-virtual { v6, v5 }, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v6
    invoke-virtual { v6, v5 }, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v5
    invoke-virtual { v5, v4 }, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v4
    invoke-virtual { v4, v0 }, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const-wide/16 v4, 250
    invoke-virtual { v0, v4, v5 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
  .line 567
    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->scroller:Landroid/widget/ScrollView;
    if-eqz v0, :L4
  .line 568
    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->scroller:Landroid/widget/ScrollView;
    invoke-virtual { v0 }, Landroid/widget/ScrollView;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/4 v4, 0
    invoke-virtual { v0, v4 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const-wide/16 v4, 200
    invoke-virtual { v0, v4, v5 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
  :L4
  .line 570
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcItem;->pkg:Ljava/lang/String;
  .line 571
    const/4 v1, 0
    sput-object v1, Lcom/techno/technoui/themes/common/recents/RcPanel;->act:Landroid/app/Activity;
  .line 572
    const/4 v1, 0
    sput-object v1, Lcom/techno/technoui/themes/common/recents/RcPanel;->root:Landroid/view/View;
  .line 573
    const/4 v1, 0
    sput-boolean v1, Lcom/techno/technoui/themes/common/recents/RcPanel;->starting:Z
  .line 574
    sget v1, Lcom/techno/technoui/themes/common/recents/RcPanel;->gen:I
    add-int/lit8 v1, v1, 1
    sput v1, Lcom/techno/technoui/themes/common/recents/RcPanel;->gen:I
  .line 575
    new-instance v1, Landroid/os/Handler;
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v4
    invoke-direct { v1, v4 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    new-instance v4, Lcom/techno/technoui/themes/common/recents/RcPanel$8;
    invoke-direct { v4, v2, v0, v3 }, Lcom/techno/technoui/themes/common/recents/RcPanel$8;-><init>(Landroid/accessibilityservice/AccessibilityService;Ljava/lang/String;Landroid/app/Activity;)V
    const-wide/16 v6, 230
    invoke-virtual { v1, v4, v6, v7 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
  :L5
    goto/16 :L1
  :L6
  .line 583
    move-exception v0
  .line 584
    invoke-static { }, Lcom/techno/technoui/themes/common/recents/RcPanel;->hide()V
  .line 585
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcItem;->pkg:Ljava/lang/String;
    invoke-static { v2, v0 }, Lcom/techno/technoui/themes/common/recents/RcPanel;->startApp(Landroid/accessibilityservice/AccessibilityService;Ljava/lang/String;)V
    goto/16 :L1
.end method

.method static layers(Landroid/graphics/Bitmap;Landroid/graphics/drawable/GradientDrawable;)Landroid/graphics/drawable/Drawable;
  .registers 6
  .prologue
  .line 82
    new-instance v0, Lcom/techno/technoui/themes/common/recents/RcPanel$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/common/recents/RcPanel$1;-><init>(Landroid/graphics/Bitmap;)V
  .line 112
    new-instance v1, Landroid/graphics/drawable/LayerDrawable;
    const/4 v2, 2
    new-array v2, v2, [Landroid/graphics/drawable/Drawable;
    const/4 v3, 0
    aput-object v0, v2, v3
    const/4 v0, 1
    aput-object p1, v2, v0
    invoke-direct { v1, v2 }, Landroid/graphics/drawable/LayerDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V
    return-object v1
.end method

.method static loadAsync(Ljava/util/List;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List",
      "<",
      "Lcom/techno/technoui/themes/common/recents/RcItem;",
      ">;I)V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 334
    new-instance v0, Ljava/lang/Thread;
    new-instance v1, Lcom/techno/technoui/themes/common/recents/RcPanel$7;
    invoke-direct { v1, p0, p1 }, Lcom/techno/technoui/themes/common/recents/RcPanel$7;-><init>(Ljava/util/List;I)V
    invoke-direct { v0, v1 }, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V
  .line 414
    invoke-virtual { v0 }, Ljava/lang/Thread;->start()V
  .line 415
    return-void
.end method

.method static remove(Lcom/techno/technoui/themes/common/recents/RcItem;)V
  .catchall { :L0 .. :L1 } :L3
  .catch Ljava/lang/Throwable; { :L1 .. :L2 } :L6
  .catchall { :L4 .. :L5 } :L3
  .registers 5
  .prologue
  .line 605
    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->svc:Landroid/accessibilityservice/AccessibilityService;
  .line 606
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/recents/Rc;->root(Landroid/content/Context;)Z
    move-result v1
  .line 607
    new-instance v2, Ljava/lang/Thread;
    new-instance v3, Lcom/techno/technoui/themes/common/recents/RcPanel$9;
    invoke-direct { v3, v1, p0, v0 }, Lcom/techno/technoui/themes/common/recents/RcPanel$9;-><init>(ZLcom/techno/technoui/themes/common/recents/RcItem;Landroid/accessibilityservice/AccessibilityService;)V
    invoke-direct { v2, v3 }, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V
  .line 621
    invoke-virtual { v2 }, Ljava/lang/Thread;->start()V
  .line 622
    sget-object v1, Lcom/techno/technoui/themes/common/recents/RcStore;->dismissed:Ljava/util/HashSet;
    monitor-enter v1
  :L0
  .line 623
    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcStore;->dismissed:Ljava/util/HashSet;
    iget-object v2, p0, Lcom/techno/technoui/themes/common/recents/RcItem;->pkg:Ljava/lang/String;
    invoke-virtual { v0, v2 }, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
  .line 624
    monitor-exit v1
  :L1
  .line 626
    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/recents/RcStore;->mru(Landroid/content/Context;)Ljava/util/List;
    move-result-object v0
  .line 627
    iget-object v1, p0, Lcom/techno/technoui/themes/common/recents/RcItem;->pkg:Ljava/lang/String;
    invoke-interface { v0, v1 }, Ljava/util/List;->remove(Ljava/lang/Object;)Z
  .line 628
    sget-object v1, Lcom/techno/technoui/themes/common/recents/RcPanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v1, v0 }, Lcom/techno/technoui/themes/common/recents/RcStore;->saveMru(Landroid/content/Context;Ljava/util/List;)V
  :L2
  .line 632
    return-void
  :L3
  .line 624
    move-exception v0
  :L4
    monitor-exit v1
  :L5
    throw v0
  :L6
  .line 629
    move-exception v0
    goto :L2
.end method

.method static setThumb(Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V
  .registers 6
  .prologue
  .line 418
    if-eqz p0, :L0
    if-nez p1, :L1
  :L0
  .line 431
    return-void
  :L1
  .line 421
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Landroid/widget/ImageView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 422
    sget-object v0, Landroid/widget/ImageView$ScaleType;->MATRIX:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { p0, v0 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 423
    invoke-virtual { p0, p1 }, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V
  .line 424
    const/high16 v0, 0x43240000
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/recents/RcPanel;->dp(F)I
    move-result v0
  .line 425
    const/high16 v1, 0x43110000
    invoke-static { v1 }, Lcom/techno/technoui/themes/common/recents/RcPanel;->dp(F)I
    move-result v1
  .line 426
    int-to-float v2, v0
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v3
    int-to-float v3, v3
    div-float/2addr v2, v3
    int-to-float v1, v1
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v3
    int-to-float v3, v3
    div-float/2addr v1, v3
    invoke-static { v2, v1 }, Ljava/lang/Math;->max(FF)F
    move-result v1
  .line 427
    new-instance v2, Landroid/graphics/Matrix;
    invoke-direct { v2 }, Landroid/graphics/Matrix;-><init>()V
  .line 428
    invoke-virtual { v2, v1, v1 }, Landroid/graphics/Matrix;->setScale(FF)V
  .line 429
    int-to-float v0, v0
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v3
    int-to-float v3, v3
    mul-float/2addr v1, v3
    sub-float/2addr v0, v1
    const/high16 v1, 0x40000000
    div-float/2addr v0, v1
    const/4 v1, 0
    invoke-virtual { v2, v0, v1 }, Landroid/graphics/Matrix;->postTranslate(FF)Z
  .line 430
    invoke-virtual { p0, v2 }, Landroid/widget/ImageView;->setImageMatrix(Landroid/graphics/Matrix;)V
    goto :L0
.end method

.method public static show(Landroid/accessibilityservice/AccessibilityService;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 5
  .prologue
  .line 143
    sput-object p0, Lcom/techno/technoui/themes/common/recents/RcPanel;->svc:Landroid/accessibilityservice/AccessibilityService;
  .line 144
    const/4 v0, 1
    sput-boolean v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->starting:Z
  :L0
  .line 146
    new-instance v0, Landroid/content/Intent;
    invoke-direct { v0 }, Landroid/content/Intent;-><init>()V
  .line 147
    invoke-virtual { p0 }, Landroid/accessibilityservice/AccessibilityService;->getPackageName()Ljava/lang/String;
    move-result-object v1
    const-string v2, "com.techno.technoui.themes.common.recents.RcActivity"
    invoke-virtual { v0, v1, v2 }, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
  .line 148
    const/high16 v1, 0x10810000
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
  .line 149
    invoke-virtual { p0, v0 }, Landroid/accessibilityservice/AccessibilityService;->startActivity(Landroid/content/Intent;)V
  :L1
  .line 153
    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->H:Landroid/os/Handler;
    new-instance v1, Lcom/techno/technoui/themes/common/recents/RcPanel$2;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/common/recents/RcPanel$2;-><init>(Landroid/accessibilityservice/AccessibilityService;)V
    const-wide/16 v2, 500
    invoke-virtual { v0, v1, v2, v3 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
  .line 167
    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->H:Landroid/os/Handler;
    new-instance v1, Lcom/techno/technoui/themes/common/recents/RcPanel$3;
    invoke-direct { v1 }, Lcom/techno/technoui/themes/common/recents/RcPanel$3;-><init>()V
    const-wide/16 v2, 3000
    invoke-virtual { v0, v1, v2, v3 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
  .line 175
    return-void
  :L2
  .line 150
    move-exception v0
    goto :L1
.end method

.method static startApp(Landroid/accessibilityservice/AccessibilityService;Ljava/lang/String;)V
  .catch Ljava/lang/Throwable; { :L1 .. :L2 } :L3
  .registers 5
  .prologue
  .line 590
    if-nez p0, :L1
  :L0
  .line 602
    return-void
  :L1
  .line 594
    invoke-virtual { p0 }, Landroid/accessibilityservice/AccessibilityService;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v0
  .line 595
    if-eqz v0, :L0
  .line 596
    const/high16 v1, 0x10100000
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
  .line 597
    const/high16 v1, 0x10a0000
    const v2, 17432577
    invoke-static { p0, v1, v2 }, Landroid/app/ActivityOptions;->makeCustomAnimation(Landroid/content/Context;II)Landroid/app/ActivityOptions;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;
    move-result-object v1
    invoke-virtual { p0, v0, v1 }, Landroid/accessibilityservice/AccessibilityService;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V
  :L2
    goto :L0
  :L3
  .line 599
    move-exception v0
    goto :L0
.end method

.method public static toggle(Landroid/accessibilityservice/AccessibilityService;)V
  .registers 2
  .prologue
  .line 130
    invoke-static { }, Lcom/techno/technoui/themes/common/recents/RcPanel;->isShowing()Z
    move-result v0
    if-eqz v0, :L1
  .line 131
    invoke-static { }, Lcom/techno/technoui/themes/common/recents/RcPanel;->hide()V
  :L0
  .line 135
    return-void
  :L1
  .line 133
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/recents/RcPanel;->show(Landroid/accessibilityservice/AccessibilityService;)V
    goto :L0
.end method

.method static wallpaper(Landroid/content/Context;)Landroid/graphics/Bitmap;
  .catch Ljava/lang/Throwable; { :L0 .. :L7 } :L5
  .registers 11
  .prologue
    const/4 v1, 0
    const/4 v2, 1
    const/4 v3, 0
  :L0
  .line 59
    invoke-static { p0 }, Landroid/app/WallpaperManager;->getInstance(Landroid/content/Context;)Landroid/app/WallpaperManager;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/WallpaperManager;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
  .line 60
    if-nez v0, :L2
    move-object v0, v1
  :L1
  .line 77
    return-object v0
  :L2
  .line 64
    instance-of v4, v0, Landroid/graphics/drawable/BitmapDrawable;
    if-eqz v4, :L6
  .line 65
    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;
    invoke-virtual { v0 }, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;
    move-result-object v0
  :L3
  .line 74
    if-eqz v0, :L8
  :L4
    sput-boolean v2, Lcom/techno/technoui/themes/common/recents/RcPanel;->wallOk:Z
    goto :L1
  :L5
  .line 76
    move-exception v0
    move-object v0, v1
  .line 77
    goto :L1
  :L6
  .line 67
    const/4 v4, 1
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result v5
    invoke-static { v4, v5 }, Ljava/lang/Math;->max(II)I
    move-result v5
  .line 68
    const/4 v4, 1
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v6
    invoke-static { v4, v6 }, Ljava/lang/Math;->max(II)I
    move-result v6
  .line 69
    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;
    invoke-static { v5, v6, v4 }, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    move-result-object v4
  .line 70
    new-instance v7, Landroid/graphics/Canvas;
    invoke-direct { v7, v4 }, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V
  .line 71
    const/4 v8, 0
    const/4 v9, 0
    invoke-virtual { v0, v8, v9, v5, v6 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  .line 72
    invoke-virtual { v0, v7 }, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
  :L7
    move-object v0, v4
    goto :L3
  :L8
    move v2, v3
  .line 74
    goto :L4
.end method
