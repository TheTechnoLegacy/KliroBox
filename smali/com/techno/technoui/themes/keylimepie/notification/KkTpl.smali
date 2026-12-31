.class public final Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;
.super Ljava/lang/Object;
.source "KkTpl.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/keylimepie/notification/KkTpl$Sink;,
    Lcom/techno/technoui/themes/keylimepie/notification/KkTpl$Exp;
  }
.end annotation

.field static D:F

.method private constructor <init>()V
  .registers 1
  .prologue
  .line 36
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 37
    return-void
.end method

.method static actions(Landroid/content/Context;Landroid/content/Context;Landroid/app/Notification;Lcom/techno/technoui/themes/keylimepie/notification/KkTpl$Sink;)Landroid/widget/LinearLayout;
  .catch Ljava/lang/Throwable; { :L1 .. :L2 } :L5
  .registers 16
  .prologue
    const/high16 v4, 0x41400000
    const/high16 v11, 0x41000000
    const/4 v10, 1
    const/4 v2, 0
  .line 405
    new-instance v6, Landroid/widget/LinearLayout;
    invoke-direct { v6, p0 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 406
    invoke-virtual { v6, v2 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 407
    const/4 v0, 2
    invoke-virtual { v6, v0 }, Landroid/widget/LinearLayout;->setShowDividers(I)V
  .line 408
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;
    const v0, 872415231
    invoke-direct { v1, v0 }, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V
  .line 409
    invoke-virtual { v1, v2, v2, v10, v10 }, Landroid/graphics/drawable/ColorDrawable;->setBounds(IIII)V
  .line 410
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl$1;
    invoke-static { v4 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->dp(F)I
    move-result v3
    invoke-static { v4 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->dp(F)I
    move-result v5
    move v4, v2
    invoke-direct/range { v0 .. v5 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl$1;-><init>(Landroid/graphics/drawable/Drawable;IIII)V
    invoke-virtual { v6, v0 }, Landroid/widget/LinearLayout;->setDividerDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 416
    invoke-static { v11 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->dp(F)I
    move-result v0
    invoke-virtual { v6, v2, v2, v2, v0 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 417
    iget-object v0, p2, Landroid/app/Notification;->actions:[Landroid/app/Notification$Action;
    array-length v0, v0
    const/4 v1, 3
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(II)I
    move-result v1
    move v0, v2
  :L0
  .line 418
    if-ge v0, v1, :L4
  .line 419
    iget-object v3, p2, Landroid/app/Notification;->actions:[Landroid/app/Notification$Action;
    aget-object v3, v3, v0
  .line 420
    new-instance v4, Landroid/widget/TextView;
    invoke-direct { v4, p0 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 421
    iget-object v5, v3, Landroid/app/Notification$Action;->title:Ljava/lang/CharSequence;
    invoke-virtual { v4, v5 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 422
    const/high16 v5, 0x41600000
    invoke-virtual { v4, v10, v5 }, Landroid/widget/TextView;->setTextSize(IF)V
  .line 423
    const v5, -3355444
    invoke-virtual { v4, v5 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 424
    invoke-virtual { v4, v10 }, Landroid/widget/TextView;->setSingleLine(Z)V
  .line 425
    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;
    invoke-virtual { v4, v5 }, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V
  .line 426
    const v5, 8388627
    invoke-virtual { v4, v5 }, Landroid/widget/TextView;->setGravity(I)V
  .line 427
    invoke-static { v11 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->dp(F)I
    move-result v5
    invoke-virtual { v4, v5, v2, v2, v2 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 428
    const/high16 v5, 0x42400000
    invoke-static { v5 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->dp(F)I
    move-result v5
    invoke-virtual { v4, v5 }, Landroid/widget/TextView;->setMinHeight(I)V
  .line 429
    invoke-static { v11 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->dp(F)I
    move-result v5
    invoke-virtual { v4, v5 }, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V
  .line 430
    iget v5, v3, Landroid/app/Notification$Action;->icon:I
    if-eqz v5, :L2
  :L1
  .line 432
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v5
    iget v7, v3, Landroid/app/Notification$Action;->icon:I
    invoke-virtual { v5, v7 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v5
  .line 433
    const/4 v7, 0
    const/4 v8, 0
    const/4 v9, 0
    invoke-virtual { v4, v5, v7, v8, v9 }, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
  :L2
  .line 437
    new-instance v5, Landroid/graphics/drawable/StateListDrawable;
    invoke-direct { v5 }, Landroid/graphics/drawable/StateListDrawable;-><init>()V
  .line 438
    new-array v7, v10, [I
    const v8, 16842919
    aput v8, v7, v2
    new-instance v8, Landroid/graphics/drawable/ColorDrawable;
    const v9, 872415231
    invoke-direct { v8, v9 }, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V
    invoke-virtual { v5, v7, v8 }, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V
  .line 439
    invoke-virtual { v4, v5 }, Landroid/widget/TextView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 440
    invoke-static { v4 }, Lcom/techno/technoui/settings/customfont/Fonts;->apply(Landroid/view/View;)V
  .line 441
    iget-object v5, v3, Landroid/app/Notification$Action;->actionIntent:Landroid/app/PendingIntent;
    if-eqz v5, :L3
  .line 442
    new-instance v5, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl$2;
    invoke-direct { v5, p3, v3 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl$2;-><init>(Lcom/techno/technoui/themes/keylimepie/notification/KkTpl$Sink;Landroid/app/Notification$Action;)V
    invoke-virtual { v4, v5 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  :L3
  .line 449
    const/high16 v3, 0x42400000
    invoke-static { v3 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->dp(F)I
    move-result v3
    invoke-static { v2, v3 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v3
  .line 450
    const/high16 v5, 0x3f800000
    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->weight:F
  .line 451
    invoke-virtual { v6, v4, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 418
    add-int/lit8 v0, v0, 1
    goto/16 :L0
  :L4
  .line 453
    return-object v6
  :L5
  .line 434
    move-exception v5
    goto :L2
.end method

.method static background(Landroid/content/Context;Landroid/view/View;Z)V
  .registers 9
  .prologue
    const/4 v5, 0
  .line 134
    new-instance v1, Landroid/graphics/drawable/StateListDrawable;
    invoke-direct { v1 }, Landroid/graphics/drawable/StateListDrawable;-><init>()V
  .line 135
    if-eqz p2, :L4
    const-string v0, "kk_notification_bg_low"
  :L0
  .line 136
    if-eqz p2, :L5
    const-string v0, "kk_notification_bg_low_pressed"
  :L1
    invoke-static { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->rid(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v2
  .line 137
    if-eqz p2, :L6
    const-string v0, "kk_notification_bg_low_normal"
  :L2
    invoke-static { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->rid(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
  .line 138
    if-eqz v2, :L3
    if-nez v0, :L7
  :L3
  .line 145
    return-void
  :L4
  .line 135
    const-string v0, "kk_notification_bg_normal"
    goto :L0
  :L5
  .line 136
    const-string v0, "kk_notification_bg_normal_pressed"
    goto :L1
  :L6
  .line 137
    const-string v0, "kk_notification_bg_normal"
    goto :L2
  :L7
  .line 141
    const/4 v3, 1
    new-array v3, v3, [I
    const v4, 16842919
    aput v4, v3, v5
    invoke-virtual { v1, v3, v2 }, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V
  .line 142
    new-array v2, v5, [I
    invoke-virtual { v1, v2, v0 }, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V
  .line 143
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const v2, 17694721
    invoke-virtual { v0, v2 }, Landroid/content/res/Resources;->getInteger(I)I
    move-result v0
    invoke-virtual { v1, v0 }, Landroid/graphics/drawable/StateListDrawable;->setExitFadeDuration(I)V
  .line 144
    invoke-virtual { p1, v1 }, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
    goto :L3
.end method

.method public static build(Landroid/content/Context;Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/app/Notification;Landroid/os/Bundle;Landroid/graphics/drawable/Drawable;ZLcom/techno/technoui/themes/keylimepie/notification/KkTpl$Sink;)Z
  .catch Ljava/lang/Throwable; { :L3 .. :L4 } :L39
  .catch Ljava/lang/Throwable; { :L5 .. :L6 } :L77
  .registers 44
  .prologue
  .line 160
    invoke-virtual/range { p0 .. p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v4
    invoke-virtual { v4 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v4
    iget v4, v4, Landroid/util/DisplayMetrics;->density:F
    sput v4, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->D:F
  .line 161
    if-nez p4, :L0
  .line 162
    new-instance p4, Landroid/os/Bundle;
    invoke-direct/range { p4 .. p4 }, Landroid/os/Bundle;-><init>()V
  :L0
  .line 164
    invoke-static/range { p3 .. p3 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->canExpand(Landroid/app/Notification;)Z
    move-result v27
  .line 165
    move-object/from16 v0, p3
    iget v4, v0, Landroid/app/Notification;->priority:I
    const/4 v5, -1
    if-ge v4, v5, :L38
    const/4 v4, 1
  :L1
  .line 166
    move-object/from16 v0, p0
    move-object/from16 v1, p2
    invoke-static { v0, v1, v4 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->background(Landroid/content/Context;Landroid/view/View;Z)V
  .line 167
    const/high16 v4, 0x42800000
    invoke-static { v4 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->dp(F)I
    move-result v4
    const/4 v5, 0
    const/4 v6, 0
    const/4 v7, 0
    move-object/from16 v0, p2
    invoke-virtual { v0, v4, v5, v6, v7 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 169
    const-string v4, "android.title"
    move-object/from16 v0, p4
    invoke-static { v0, v4 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->cs(Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/CharSequence;
    move-result-object v4
  .line 170
    invoke-static { v4 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v5
    if-eqz v5, :L84
  .line 171
    move-object/from16 v0, p3
    iget-object v4, v0, Landroid/app/Notification;->tickerText:Ljava/lang/CharSequence;
    move-object v5, v4
  :L2
  .line 173
    const-string v4, "android.text"
    move-object/from16 v0, p4
    invoke-static { v0, v4 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->cs(Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/CharSequence;
    move-result-object v10
  .line 174
    const-string v4, "android.subText"
    move-object/from16 v0, p4
    invoke-static { v0, v4 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->cs(Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/CharSequence;
    move-result-object v14

    const/4 v14, 0
  .line 175
    const-string v4, "android.infoText"
    move-object/from16 v0, p4
    invoke-static { v0, v4 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->cs(Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/CharSequence;
    move-result-object v6
  .line 176
    const-string v4, "android.bigText"
    move-object/from16 v0, p4
    invoke-static { v0, v4 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->cs(Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/CharSequence;
    move-result-object v28
  .line 177
    const-string v4, "android.summaryText"
    move-object/from16 v0, p4
    invoke-static { v0, v4 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->cs(Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/CharSequence;
    move-result-object v7
  .line 178
    const/4 v9, 0
  .line 179
    const/4 v8, 0
  :L3
  .line 181
    const-string v4, "android.textLines"
    move-object/from16 v0, p4
    invoke-virtual { v0, v4 }, Landroid/os/Bundle;->getCharSequenceArray(Ljava/lang/String;)[Ljava/lang/CharSequence;
    move-result-object v9
  .line 182
    const-string v4, "android.picture"
    move-object/from16 v0, p4
    invoke-virtual { v0, v4 }, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v4
  .line 183
    instance-of v11, v4, Landroid/graphics/Bitmap;
    if-eqz v11, :L5
  .line 184
    check-cast v4, Landroid/graphics/Bitmap;
  :L4
    move-object v8, v4
  :L5
  .line 186
    const-string v4, "android.title.big"
    move-object/from16 v0, p4
    invoke-static { v0, v4 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->cs(Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/CharSequence;
    move-result-object v4
  .line 187
    if-eqz p6, :L7
    invoke-static { v4 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
  :L6
    move-result v11
    if-nez v11, :L7
    move-object v5, v4
  :L7
    move-object/from16 v24, v8
    move-object/from16 v25, v9
    move-object/from16 v26, v5
  :L8
  .line 192
    if-eqz p6, :L41
    invoke-static/range { v28 .. v28 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v4
    if-nez v4, :L41
    const/4 v4, 1
    move/from16 v23, v4
  :L9
  .line 193
    if-eqz p6, :L42
    if-nez v23, :L42
    if-eqz v25, :L42
    move-object/from16 v0, v25
    array-length v4, v0
    if-lez v4, :L42
    const/4 v4, 1
    move/from16 v17, v4
  :L10
  .line 194
    if-eqz p6, :L43
    if-nez v23, :L43
    if-nez v17, :L43
    if-eqz v24, :L43
    const/4 v4, 1
    move/from16 v22, v4
  :L11
  .line 195
    if-eqz p6, :L44
    if-eqz v27, :L44
    const/4 v4, 1
    move/from16 v21, v4
  :L12
  .line 197
    const/4 v4, 0
    const/4 v9, 0
  .line 198
    if-eqz v10, :L13
  .line 199
    const/4 v4, 1
  :L13
  .line 201
    invoke-static { v6 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v5
    if-eqz v5, :L83
    move-object/from16 v0, p3
    iget v5, v0, Landroid/app/Notification;->number:I
    if-lez v5, :L83
  .line 202
    move-object/from16 v0, p3
    iget v5, v0, Landroid/app/Notification;->number:I
    const/16 v6, 999
    if-le v5, v6, :L45
    const-string v5, "999+"
  :L14
    move-object v13, v5
  :L15
  .line 204
    invoke-static { v13 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v5
    if-nez v5, :L16
  .line 205
    const/4 v4, 1
  :L16
  .line 207
    const/4 v8, 0
  .line 208
    const-string v5, "android.progressMax"
    const/4 v6, 0
    move-object/from16 v0, p4
    invoke-virtual { v0, v5, v6 }, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I
    move-result v29
  .line 209
    const-string v5, "android.progressIndeterminate"
    const/4 v6, 0
    move-object/from16 v0, p4
    invoke-virtual { v0, v5, v6 }, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z
    move-result v30
  .line 210
    const/4 v6, 0
  .line 211
    if-eqz v14, :L46
  .line 213
    const/4 v4, 1
  .line 214
    if-eqz v10, :L82
  .line 216
    const/4 v8, 1
    move v11, v6
    move-object v12, v10
    move-object v5, v14
    move/from16 v20, v8
  :L17
  .line 222
    if-eqz v23, :L80
  .line 224
    invoke-static { v7 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v4
    if-eqz v4, :L18
    invoke-static { v13 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v4
    if-nez v4, :L48
  :L18
    const/4 v4, 1
  :L19
    move-object v5, v7
    move/from16 v19, v4
  :L20
  .line 226
    if-eqz v17, :L79
    invoke-static { v7 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v4
    if-nez v4, :L79
    move-object v14, v7
  :L21
  .line 231
    new-instance v16, Landroid/widget/LinearLayout;
    move-object/from16 v0, v16
    move-object/from16 v1, p0
    invoke-direct { v0, v1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 232
    const/4 v4, 1
    move-object/from16 v0, v16
    invoke-virtual { v0, v4 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 233
    const/16 v4, 48
    move-object/from16 v0, v16
    invoke-virtual { v0, v4 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 234
    const/high16 v4, 0x42800000
    invoke-static { v4 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->dp(F)I
    move-result v4
    move-object/from16 v0, v16
    invoke-virtual { v0, v4 }, Landroid/widget/LinearLayout;->setMinimumHeight(I)V
  .line 235
    if-eqz v21, :L49
    if-nez v23, :L22
    if-eqz v17, :L49
  :L22
    const/4 v4, 1
    move/from16 v18, v4
  :L23
  .line 236
    const/4 v5, 0
    if-eqz v18, :L50
    const/4 v4, 0
  :L24
    invoke-static { v4 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->dp(F)I
    move-result v6
    if-eqz v18, :L51
    const/4 v4, 0
  :L25
    invoke-static { v4 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->dp(F)I
    move-result v4
    const/high16 v7, 0x40000000
    invoke-static { v7 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->dp(F)I
    move-result v7
    move-object/from16 v0, v16
    invoke-virtual { v0, v5, v6, v4, v7 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 237
    const/4 v4, -1
    const/4 v5, -2
    invoke-static { v4, v5 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v4
    move-object/from16 v0, p2
    move-object/from16 v1, v16
    invoke-virtual { v0, v1, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 240
    const/high16 v4, 0x41000000
    invoke-static { v4 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->dp(F)I
    move-result v6
    if-eqz v18, :L26
  :L26
  .line 241
    if-eqz v18, :L78
  .line 242
    new-instance v10, Landroid/widget/LinearLayout;
    move-object/from16 v0, p0
    invoke-direct { v10, v0 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 243
    const/4 v4, 1
    invoke-virtual { v10, v4 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 244
    const/high16 v4, 0x42800000
    invoke-static { v4 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->dp(F)I
    move-result v4
    invoke-virtual { v10, v4 }, Landroid/widget/LinearLayout;->setMinimumHeight(I)V
  .line 245
    const/4 v4, -1
    const/4 v5, -2
    const/high16 v6, 0x41000000
    invoke-static { v6 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->dp(F)I
    move-result v6
    const/4 v7, 0
    const/high16 v8, 0x41000000
    invoke-static { v8 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->dp(F)I
    move-result v8
    const/4 v9, 0
    invoke-static/range { v4 .. v9 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->lpm(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v4
    move-object/from16 v0, v16
    invoke-virtual { v0, v10, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 247
    const/4 v6, 0
    move-object v15, v10
  :L27
  .line 251
    new-instance v10, Landroid/widget/LinearLayout;
    move-object/from16 v0, p0
    invoke-direct { v10, v0 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 252
    const/4 v4, 0
    invoke-virtual { v10, v4 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 253
    const/4 v5, 0
    if-eqz v20, :L52
    if-nez v21, :L52
    const/4 v4, 0
  :L28
    const/4 v7, 0
    const/4 v8, 0
    invoke-virtual { v10, v5, v4, v7, v8 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 254
    const/4 v4, -1
    const/4 v5, -2
    const/4 v7, 0
    if-eqz v21, :L55
    if-nez v18, :L55
    const/high16 v8, 0x41000000
    invoke-static { v8 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->dp(F)I
    move-result v8
    add-int/lit8 v8, v8, 0
  :L29
    const/4 v9, 0
    invoke-static/range { v4 .. v9 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->lpm(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v4
    invoke-virtual { v15, v10, v4 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 255
    const/high16 v4, 0x41900000
    const/4 v5, -1
    const/4 v7, 1
    move-object/from16 v0, p0
    invoke-static { v0, v4, v5, v7 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->tv(Landroid/content/Context;FIZ)Landroid/widget/TextView;
    move-result-object v4
  .line 256
    const-string v5, "sans-serif-light"
    const/4 v7, 0
    invoke-static { v5, v7 }, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;
    move-result-object v5
  .line 257
    invoke-virtual { v4, v5 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
  .line 258
    invoke-static { v4 }, Lcom/techno/technoui/settings/customfont/Fonts;->apply(Landroid/view/View;)V
  .line 259
    move-object/from16 v0, v26
    invoke-virtual { v4, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 260
    const/4 v5, 0
    const/4 v7, -2
    invoke-static { v5, v7 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v5
    invoke-virtual { v10, v4, v5 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 261
    invoke-virtual { v4 }, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v4
    check-cast v4, Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v5, 0x3f800000
    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->weight:F
  .line 262
    move-object/from16 v0, p3
    iget-wide v4, v0, Landroid/app/Notification;->when:J
    const-wide/16 v8, 0
    cmp-long v4, v4, v8
    if-lez v4, :L30
    const-string v4, "android.showWhen"
    const/4 v5, 1
    move-object/from16 v0, p4
    invoke-virtual { v0, v4, v5 }, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z
    move-result v4
    if-eqz v4, :L30
  .line 263
    const-string v4, "android.showChronometer"
    const/4 v5, 0
    move-object/from16 v0, p4
    invoke-virtual { v0, v4, v5 }, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z
    move-result v4
    if-eqz v4, :L56
  .line 264
    new-instance v4, Landroid/widget/Chronometer;
    move-object/from16 v0, p0
    invoke-direct { v4, v0 }, Landroid/widget/Chronometer;-><init>(Landroid/content/Context;)V
  .line 265
    const/4 v5, 1
    const/high16 v7, 0x41400000
    invoke-virtual { v4, v5, v7 }, Landroid/widget/Chronometer;->setTextSize(IF)V
  .line 266
    const v5, -6710887
    invoke-virtual { v4, v5 }, Landroid/widget/Chronometer;->setTextColor(I)V
  .line 267
    const/16 v5, 17
    invoke-virtual { v4, v5 }, Landroid/widget/Chronometer;->setGravity(I)V
  .line 268
    const/4 v5, 1
    invoke-virtual { v4, v5 }, Landroid/widget/Chronometer;->setSingleLine(Z)V
  .line 269
    const/high16 v5, 0x41000000
    invoke-static { v5 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->dp(F)I
    move-result v5
    const/4 v7, 0
    const/4 v8, 0
    const/4 v9, 0
    invoke-virtual { v4, v5, v7, v8, v9 }, Landroid/widget/Chronometer;->setPadding(IIII)V
  .line 270
    move-object/from16 v0, p3
    iget-wide v8, v0, Landroid/app/Notification;->when:J
    invoke-static { }, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v32
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v34
    sub-long v32, v32, v34
    add-long v8, v8, v32
    invoke-virtual { v4, v8, v9 }, Landroid/widget/Chronometer;->setBase(J)V
  .line 271
    invoke-virtual { v4 }, Landroid/widget/Chronometer;->start()V
  .line 272
    invoke-static { v4 }, Lcom/techno/technoui/settings/customfont/Fonts;->apply(Landroid/view/View;)V
  .line 273
    const/4 v5, -2
    const/4 v7, -2
    invoke-static { v5, v7 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v5
  .line 274
    const/16 v7, 17
    iput v7, v5, Landroid/widget/LinearLayout$LayoutParams;->gravity:I
  .line 275
    invoke-virtual { v10, v4, v5 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L30
  .line 288
    if-eqz v20, :L32
    if-eqz v12, :L32
  .line 289
    const/high16 v4, 0x41400000
    const v5, -6710887
    const/4 v7, 1
    move-object/from16 v0, p0
    invoke-static { v0, v4, v5, v7 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->tv(Landroid/content/Context;FIZ)Landroid/widget/TextView;
    move-result-object v10
  .line 290
    invoke-virtual { v10, v12 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 291
    const/4 v4, -1
    const/4 v5, -2
    const/high16 v7, 0xc0000000
    invoke-static { v7 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->dp(F)I
    move-result v7
    if-eqz v18, :L57
    const/4 v8, 0
  :L31
    const/high16 v9, 0xc0000000
    invoke-static { v9 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->dp(F)I
    move-result v9
    invoke-static/range { v4 .. v9 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->lpm(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v4
    invoke-virtual { v15, v10, v4 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L32
  .line 293
    if-eqz v11, :L35
  .line 294
    new-instance v10, Landroid/widget/ProgressBar;
    const/4 v4, 0
    const v5, 16842872
    move-object/from16 v0, p0
    invoke-direct { v10, v0, v4, v5 }, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 295
    move/from16 v0, v30
    invoke-virtual { v10, v0 }, Landroid/widget/ProgressBar;->setIndeterminate(Z)V
  .line 296
    if-nez v30, :L33
  .line 297
    move/from16 v0, v29
    invoke-virtual { v10, v0 }, Landroid/widget/ProgressBar;->setMax(I)V
  .line 298
    const-string v4, "android.progress"
    const/4 v5, 0
    move-object/from16 v0, p4
    invoke-virtual { v0, v4, v5 }, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I
    move-result v4
    invoke-virtual { v10, v4 }, Landroid/widget/ProgressBar;->setProgress(I)V
  :L33
  .line 300
    const/4 v4, -1
    const/high16 v5, 0x41400000
    invoke-static { v5 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->dp(F)I
    move-result v5
    const/4 v7, 0
    const/4 v8, 0
    if-eqz v21, :L58
    const/high16 v9, 0x41000000
    invoke-static { v9 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->dp(F)I
    move-result v9
  :L34
    invoke-static/range { v4 .. v9 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->lpm(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v4
    invoke-virtual { v15, v10, v4 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L35
  .line 304
    if-eqz v23, :L36
  .line 305
    const/high16 v4, 0x41600000
    const v5, -6710887
    const/4 v7, 0
    move-object/from16 v0, p0
    invoke-static { v0, v4, v5, v7 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->tv(Landroid/content/Context;FIZ)Landroid/widget/TextView;
    move-result-object v4
  .line 306
    const/4 v5, 0
    invoke-virtual { v4, v5 }, Landroid/widget/TextView;->setSingleLine(Z)V
  .line 307
    const/16 v5, 8
    invoke-virtual { v4, v5 }, Landroid/widget/TextView;->setMaxLines(I)V
  .line 308
    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;
    invoke-virtual { v4, v5 }, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V
  .line 309
    move-object/from16 v0, v28
    invoke-virtual { v4, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 310
    const/4 v7, -1
    const/4 v8, -2
    const/4 v9, 0
    const/4 v10, 0
    const/4 v11, 0
    const/high16 v5, 0x41200000
    invoke-static { v5 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->dp(F)I
    move-result v12
    invoke-static/range { v7 .. v12 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->lpm(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v5
    invoke-virtual { v15, v4, v5 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L36
  .line 312
    if-eqz v17, :L59
  .line 313
    move-object/from16 v0, v25
    array-length v4, v0
    const/4 v5, 5
    invoke-static { v4, v5 }, Ljava/lang/Math;->min(II)I
    move-result v11
  .line 314
    const/4 v4, 0
    move v10, v4
  :L37
    if-ge v10, v11, :L59
  .line 315
    const/high16 v4, 0x41600000
    const v5, -6710887
    const/4 v7, 0
    move-object/from16 v0, p0
    invoke-static { v0, v4, v5, v7 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->tv(Landroid/content/Context;FIZ)Landroid/widget/TextView;
    move-result-object v12
  .line 316
    const/4 v4, 1
    invoke-virtual { v12, v4 }, Landroid/widget/TextView;->setSingleLine(Z)V
  .line 317
    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;
    invoke-virtual { v12, v4 }, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V
  .line 318
    aget-object v4, v25, v10
    invoke-virtual { v12, v4 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 319
    const/4 v4, -1
    const/4 v5, -2
    const/4 v7, 0
    const/4 v8, 0
    const/4 v9, 0
    invoke-static/range { v4 .. v9 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->lpm(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v4
    invoke-virtual { v15, v12, v4 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 314
    add-int/lit8 v4, v10, 1
    move v10, v4
    goto :L37
  :L38
  .line 165
    const/4 v4, 0
    goto/16 :L1
  :L39
  .line 190
    move-exception v4
    move-object v4, v8
  :L40
    move-object/from16 v24, v4
    move-object/from16 v25, v9
    move-object/from16 v26, v5
    goto/16 :L8
  :L41
  .line 192
    const/4 v4, 0
    move/from16 v23, v4
    goto/16 :L9
  :L42
  .line 193
    const/4 v4, 0
    move/from16 v17, v4
    goto/16 :L10
  :L43
  .line 194
    const/4 v4, 0
    move/from16 v22, v4
    goto/16 :L11
  :L44
  .line 195
    const/4 v4, 0
    move/from16 v21, v4
    goto/16 :L12
  :L45
  .line 202
    invoke-static { }, Ljava/text/NumberFormat;->getIntegerInstance()Ljava/text/NumberFormat;
    move-result-object v5
    move-object/from16 v0, p3
    iget v6, v0, Landroid/app/Notification;->number:I
    int-to-long v12, v6
    invoke-virtual { v5, v12, v13 }, Ljava/text/NumberFormat;->format(J)Ljava/lang/String;
    move-result-object v5
    goto/16 :L14
  :L46
  .line 218
    if-nez v29, :L47
    if-eqz v30, :L81
  :L47
  .line 219
    const/4 v6, 1
  .line 220
    const/4 v9, 1
    move v11, v6
    move-object v12, v8
    move-object v5, v10
    move/from16 v20, v9
    goto/16 :L17
  :L48
  .line 224
    const/4 v4, 0
    goto/16 :L19
  :L49
  .line 235
    const/4 v4, 0
    move/from16 v18, v4
    goto/16 :L23
  :L50
  .line 236
    const/high16 v4, 0x40000000
    goto/16 :L24
  :L51
    const/high16 v4, 0x41000000
    goto/16 :L25
  :L52
  .line 253
    if-eqz v18, :L54
    const/high16 v4, 0x41000000
  :L53
    invoke-static { v4 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->dp(F)I
    move-result v4
    goto/16 :L28
  :L54
    const/high16 v4, 0x40c00000
    goto :L53
  :L55
  .line 254
    const/4 v8, 0
    goto/16 :L29
  :L56
  .line 277
    const/high16 v4, 0x41400000
    const v5, -6710887
    const/4 v7, 1
    move-object/from16 v0, p0
    invoke-static { v0, v4, v5, v7 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->tv(Landroid/content/Context;FIZ)Landroid/widget/TextView;
    move-result-object v4
  .line 278
    const/16 v5, 17
    invoke-virtual { v4, v5 }, Landroid/widget/TextView;->setGravity(I)V
  .line 279
    const/high16 v5, 0x41000000
    invoke-static { v5 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->dp(F)I
    move-result v5
    const/4 v7, 0
    const/4 v8, 0
    const/4 v9, 0
    invoke-virtual { v4, v5, v7, v8, v9 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 280
    move-object/from16 v0, p3
    iget-wide v8, v0, Landroid/app/Notification;->when:J
    move-object/from16 v0, p0
    invoke-static { v0, v8, v9 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->when(Landroid/content/Context;J)Ljava/lang/CharSequence;
    move-result-object v5
    invoke-virtual { v4, v5 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 281
    const/4 v5, -2
    const/4 v7, -2
    invoke-static { v5, v7 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v5
  .line 282
    const/16 v7, 17
    iput v7, v5, Landroid/widget/LinearLayout$LayoutParams;->gravity:I
  .line 283
    invoke-virtual { v10, v4, v5 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    goto/16 :L30
  :L57
  .line 291
    const/4 v8, 0
    goto/16 :L31
  :L58
  .line 300
    const/4 v9, 0
    goto/16 :L34
  :L59
  .line 324
    if-eqz v21, :L72
    move-object/from16 v0, p3
    iget-object v4, v0, Landroid/app/Notification;->actions:[Landroid/app/Notification$Action;
    if-eqz v4, :L72
    move-object/from16 v0, p3
    iget-object v4, v0, Landroid/app/Notification;->actions:[Landroid/app/Notification$Action;
    array-length v4, v4
    if-lez v4, :L72
    const/4 v4, 1
    move/from16 v17, v4
  :L60
  .line 325
    if-eqz v17, :L62
    if-nez v22, :L62
  .line 326
    if-eqz v18, :L61
    if-eqz v19, :L61
  :L61
  .line 329
    const/4 v4, 1
    move-object/from16 v0, p0
    invoke-static { v0, v4 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->divider(Landroid/content/Context;I)Landroid/view/View;
    move-result-object v4
    const/4 v7, -1
    const/4 v8, 1
    const/4 v9, 0
    const/4 v10, 0
    const/4 v11, 0
    const/4 v12, 0
    invoke-static/range { v7 .. v12 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->lpm(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v5
    move-object/from16 v0, v16
    invoke-virtual { v0, v4, v5 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 330
    move-object/from16 v0, p0
    move-object/from16 v1, p1
    move-object/from16 v2, p3
    move-object/from16 v3, p7
    invoke-static { v0, v1, v2, v3 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->actions(Landroid/content/Context;Landroid/content/Context;Landroid/app/Notification;Lcom/techno/technoui/themes/keylimepie/notification/KkTpl$Sink;)Landroid/widget/LinearLayout;
    move-result-object v4
    const/4 v7, -1
    const/4 v8, -2
    const/4 v9, 0
    const/4 v10, 0
    const/4 v11, 0
    const/4 v12, 0
    invoke-static/range { v7 .. v12 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->lpm(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v5
    move-object/from16 v0, v16
    invoke-virtual { v0, v4, v5 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L62
  .line 332
    if-eqz v18, :L63
    if-eqz v19, :L63
  .line 333
    const/4 v4, 1
    move-object/from16 v0, p0
    invoke-static { v0, v4 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->divider(Landroid/content/Context;I)Landroid/view/View;
    move-result-object v4
    const/4 v7, -1
    const/4 v8, 1
    const/4 v9, 0
    const/4 v10, 0
    const/4 v11, 0
    const/high16 v5, 0x41000000
    invoke-static { v5 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->dp(F)I
    move-result v12
    invoke-static/range { v7 .. v12 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->lpm(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v5
    move-object/from16 v0, v16
    invoke-virtual { v0, v4, v5 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L63
  .line 337
    if-eqz v19, :L76
  .line 338
    new-instance v10, Landroid/widget/LinearLayout;
    move-object/from16 v0, p0
    invoke-direct { v10, v0 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 339
    const/4 v4, 0
    invoke-virtual { v10, v4 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 340
    const/16 v4, 16
    invoke-virtual { v10, v4 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 341
    if-eqz v18, :L64
    move-object/from16 v15, v16
  :L64
  .line 342
    if-eqz v18, :L65
    const/high16 v4, 0x41000000
    invoke-static { v4 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->dp(F)I
    move-result v6
  :L65
  .line 343
    const/4 v4, -1
    const/4 v5, -2
    const/4 v7, 0
    if-eqz v18, :L73
    const/high16 v8, 0x41000000
    invoke-static { v8 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->dp(F)I
    move-result v8
  :L66
    if-eqz v18, :L74
    const/high16 v9, 0x41000000
    invoke-static { v9 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->dp(F)I
    move-result v9
  :L67
    invoke-static/range { v4 .. v9 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->lpm(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v4
    invoke-virtual { v15, v10, v4 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 344
    if-eqz v20, :L75
    if-nez v21, :L75
    const/high16 v4, 0x41400000
  :L68
    const v5, -6710887
    const/4 v6, 1
    move-object/from16 v0, p0
    invoke-static { v0, v4, v5, v6 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->tv(Landroid/content/Context;FIZ)Landroid/widget/TextView;
    move-result-object v4
  .line 345
    invoke-virtual { v4, v14 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 346
    const/4 v5, 0
    const/4 v6, -2
    invoke-static { v5, v6 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v5
  .line 347
    const/high16 v6, 0x3f800000
    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->weight:F
  .line 348
    const/16 v6, 17
    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->gravity:I
  .line 349
    invoke-virtual { v10, v4, v5 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 350
    invoke-static { v13 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v4
    if-nez v4, :L69
  .line 351
    const/high16 v4, 0x41400000
    const v5, -6710887
    const/4 v6, 1
    move-object/from16 v0, p0
    invoke-static { v0, v4, v5, v6 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->tv(Landroid/content/Context;FIZ)Landroid/widget/TextView;
    move-result-object v4
  .line 352
    const/16 v5, 17
    invoke-virtual { v4, v5 }, Landroid/widget/TextView;->setGravity(I)V
  .line 353
    const/high16 v5, 0x41000000
    invoke-static { v5 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->dp(F)I
    move-result v5
    const/4 v6, 0
    const/4 v7, 0
    const/4 v8, 0
    invoke-virtual { v4, v5, v6, v7, v8 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 354
    invoke-virtual { v4, v13 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 355
    const/4 v5, -2
    const/4 v6, -2
    invoke-static { v5, v6 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v5
  .line 356
    const/16 v6, 17
    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->gravity:I
  .line 357
    invoke-virtual { v10, v4, v5 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L69
  .line 359
    if-eqz p5, :L70
  .line 360
    new-instance v4, Landroid/widget/ImageView;
    move-object/from16 v0, p0
    invoke-direct { v4, v0 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
  .line 361
    sget-object v5, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v4, v5 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 362
    move-object/from16 v0, p5
    invoke-virtual { v4, v0 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 363
    const/16 v5, 153
    invoke-virtual { v4, v5 }, Landroid/widget/ImageView;->setAlpha(I)V
  .line 364
    const/high16 v5, 0x41800000
    invoke-static { v5 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->dp(F)I
    move-result v5
    const/high16 v6, 0x41800000
    invoke-static { v6 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->dp(F)I
    move-result v6
    invoke-static { v5, v6 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v5
  .line 365
    const/high16 v6, 0x41000000
    invoke-static { v6 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->dp(F)I
    move-result v6
    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I
  .line 366
    const/16 v6, 17
    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->gravity:I
  .line 367
    invoke-virtual { v10, v4, v5 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L70
  .line 374
    if-eqz v22, :L71
  .line 375
    new-instance v10, Landroid/widget/ImageView;
    move-object/from16 v0, p0
    invoke-direct { v10, v0 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
  .line 376
    sget-object v4, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v10, v4 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 377
    move-object/from16 v0, v24
    invoke-virtual { v10, v0 }, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V
  .line 380
    const/4 v4, -1
    const/high16 v5, 0x43400000
    invoke-static { v5 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->dp(F)I
    move-result v5
    const/4 v6, 0
    const/4 v7, 0
    const/4 v8, 0
    const/4 v9, 0
    invoke-static/range { v4 .. v9 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->lpm(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v4
  .line 381
    const/4 v5, 0
    const/4 v6, 0
    const/4 v7, 0
    const/4 v8, 0
    move-object/from16 v0, p2
    invoke-virtual { v0, v5, v6, v7, v8 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 382
    new-instance v5, Landroid/widget/LinearLayout;
    move-object/from16 v0, p0
    invoke-direct { v5, v0 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 383
    const/4 v6, 1
    invoke-virtual { v5, v6 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 384
    invoke-virtual/range { p2 .. p2 }, Landroid/widget/LinearLayout;->removeAllViews()V
  .line 386
    new-instance v5, Landroid/widget/LinearLayout;
    move-object/from16 v0, p0
    invoke-direct { v5, v0 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 387
    const/4 v6, 1
    invoke-virtual { v5, v6 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 388
    const/high16 v6, 0x42800000
    invoke-static { v6 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->dp(F)I
    move-result v6
    const/4 v7, 0
    const/4 v8, 0
    const/4 v9, 0
    invoke-virtual { v5, v6, v7, v8, v9 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 389
    const/4 v6, 0
    const/high16 v7, 0x40000000
    invoke-static { v7 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->dp(F)I
    move-result v7
    const/high16 v8, 0x41000000
    invoke-static { v8 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->dp(F)I
    move-result v8
    const/high16 v9, 0x40000000
    invoke-static { v9 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->dp(F)I
    move-result v9
    move-object/from16 v0, v16
    invoke-virtual { v0, v6, v7, v8, v9 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 390
    const/4 v6, -1
    const/high16 v7, 0x42800000
    invoke-static { v7 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->dp(F)I
    move-result v7
    invoke-static { v6, v7 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v6
    move-object/from16 v0, v16
    invoke-virtual { v5, v0, v6 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 391
    const/4 v6, -1
    const/4 v7, -2
    invoke-static { v6, v7 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v6
    move-object/from16 v0, p2
    invoke-virtual { v0, v5, v6 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 392
    move-object/from16 v0, p2
    invoke-virtual { v0, v10, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 393
    if-eqz v17, :L71
  .line 394
    new-instance v4, Landroid/widget/LinearLayout;
    move-object/from16 v0, p0
    invoke-direct { v4, v0 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 395
    const v5, -871296751
    invoke-virtual { v4, v5 }, Landroid/widget/LinearLayout;->setBackgroundColor(I)V
  .line 396
    const/high16 v5, 0x42800000
    invoke-static { v5 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->dp(F)I
    move-result v5
    const/4 v6, 0
    const/4 v7, 0
    const/4 v8, 0
    invoke-virtual { v4, v5, v6, v7, v8 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 397
    move-object/from16 v0, p0
    move-object/from16 v1, p1
    move-object/from16 v2, p3
    move-object/from16 v3, p7
    invoke-static { v0, v1, v2, v3 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->actions(Landroid/content/Context;Landroid/content/Context;Landroid/app/Notification;Lcom/techno/technoui/themes/keylimepie/notification/KkTpl$Sink;)Landroid/widget/LinearLayout;
    move-result-object v5
    const/4 v6, -1
    const/4 v7, -2
    invoke-static { v6, v7 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v6
    invoke-virtual { v4, v5, v6 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 398
    const/4 v5, -1
    const/4 v6, -2
    invoke-static { v5, v6 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v5
    move-object/from16 v0, p2
    invoke-virtual { v0, v4, v5 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L71
  .line 401
    return v27
  :L72
  .line 324
    const/4 v4, 0
    move/from16 v17, v4
    goto/16 :L60
  :L73
  .line 343
    const/4 v8, 0
    goto/16 :L66
  :L74
    const/4 v9, 0
    goto/16 :L67
  :L75
  .line 344
    const/high16 v4, 0x41600000
    goto/16 :L68
  :L76
  .line 369
    if-eqz p5, :L70
    goto/16 :L70
  :L77
  .line 190
    move-exception v4
    move-object v4, v8
    goto/16 :L40
  :L78
    move-object/from16 v15, v16
    goto/16 :L27
  :L79
    move-object v14, v5
    goto/16 :L21
  :L80
    move/from16 v19, v4
    goto/16 :L20
  :L81
    move v11, v6
    move-object v12, v8
    move-object v5, v10
    move/from16 v20, v9
    goto/16 :L17
  :L82
    move v11, v6
    move-object v12, v8
    move-object v5, v14
    move/from16 v20, v9
    goto/16 :L17
  :L83
    move-object v13, v6
    goto/16 :L15
  :L84
    move-object v5, v4
    goto/16 :L2
.end method

.method public static canExpand(Landroid/app/Notification;)Z
  .catch Ljava/lang/Throwable; { :L0 .. :L6 } :L8
  .registers 5
  .prologue
    const/4 v0, 1
    const/4 v1, 0
  :L0
  .line 68
    iget-object v2, p0, Landroid/app/Notification;->contentView:Landroid/widget/RemoteViews;
    if-eqz v2, :L4

    goto :L2
  .line 69
    iget-object v2, p0, Landroid/app/Notification;->bigContentView:Landroid/widget/RemoteViews;
    if-eqz v2, :L3
  :L1
    move v1, v0
  :L2
  .line 81
    return v1
  :L3
    move v0, v1
  .line 69
    goto :L1
  :L4
  .line 71
    iget-object v2, p0, Landroid/app/Notification;->extras:Landroid/os/Bundle;
  .line 72
    iget-object v3, p0, Landroid/app/Notification;->actions:[Landroid/app/Notification$Action;
    if-eqz v3, :L5
    iget-object v3, p0, Landroid/app/Notification;->actions:[Landroid/app/Notification$Action;
    array-length v3, v3
    if-lez v3, :L5
    move v1, v0
  .line 73
    goto :L2
  :L5
  .line 75
    if-eqz v2, :L2
  .line 78
    const-string v3, "android.bigText"
    invoke-static { v2, v3 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->cs(Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/CharSequence;
    move-result-object v3
    invoke-static { v3 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v3
    if-eqz v3, :L7
    const-string v3, "android.textLines"
    invoke-virtual { v2, v3 }, Landroid/os/Bundle;->getCharSequenceArray(Ljava/lang/String;)[Ljava/lang/CharSequence;
    move-result-object v3
    if-nez v3, :L7
    const-string v3, "android.picture"
  .line 79
    invoke-virtual { v2, v3 }, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;
  :L6
    move-result-object v2
    if-eqz v2, :L2
  :L7
    move v1, v0
    goto :L2
  :L8
  .line 80
    move-exception v0
    goto :L2
.end method

.method static cs(Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/CharSequence;
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 3
  :L0
  .prologue
  .line 59
    invoke-virtual { p0, p1 }, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;
  :L1
    move-result-object v0
  :L2
  .line 61
    return-object v0
  :L3
  .line 60
    move-exception v0
  .line 61
    const/4 v0, 0
    goto :L2
.end method

.method static divider(Landroid/content/Context;I)Landroid/view/View;
  .registers 4
  .prologue
  .line 148
    new-instance v0, Landroid/view/View;
    invoke-direct { v0, p0 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
  .line 149
    const v1, 872415231
    invoke-virtual { v0, v1 }, Landroid/view/View;->setBackgroundColor(I)V
  .line 150
    const/4 v1, -1
    invoke-static { v1, p1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 151
    return-object v0
.end method

.method static dp(F)I
  .registers 2
  .prologue
  .line 54
    sget v0, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->D:F
    mul-float/2addr v0, p0
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
    return v0
.end method

.method static lp(II)Landroid/widget/LinearLayout$LayoutParams;
  .registers 3
  .prologue
  .line 110
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v0, p0, p1 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    return-object v0
.end method

.method static lpm(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
  .registers 7
  .prologue
  .line 114
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v0, p0, p1 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 115
    invoke-virtual { v0, p2, p3, p4, p5 }, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V
  .line 116
    return-object v0
.end method

.method static rid(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
  .catch Ljava/lang/Throwable; { :L0 .. :L3 } :L4
  .registers 6
  .prologue
    const/4 v0, 0
  :L0
  .line 126
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    const-string v2, "drawable"
    invoke-virtual { p0 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v1, p1, v2, v3 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
  .line 127
    if-nez v1, :L2
  :L1
  .line 129
    return-object v0
  :L2
  .line 127
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    invoke-virtual { v2, v1 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
  :L3
    move-result-object v0
    goto :L1
  :L4
  .line 128
    move-exception v1
    goto :L1
.end method

.method public static setHeight(Landroid/view/View;ZF)V
  .registers 6
  .prologue
  .line 86
    invoke-virtual { p0 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v1
  .line 87
    if-eqz v1, :L3
  .line 88
    if-eqz p1, :L4
    const/4 v0, -2
  :L0
    iput v0, v1, Landroid/view/ViewGroup$LayoutParams;->height:I
  .line 89
    instance-of v0, v1, Landroid/widget/RelativeLayout$LayoutParams;
    if-eqz v0, :L2
    move-object v0, v1
  .line 90
    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;
    if-eqz p1, :L5
    const/high16 v2, 0x40400000
    mul-float/2addr v2, p2
    invoke-static { v2 }, Ljava/lang/Math;->round(F)I
    move-result v2
  :L1
    iput v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I
  :L2
  .line 92
    invoke-virtual { p0, v1 }, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  :L3
  .line 94
    return-void
  :L4
  .line 88
    const/high16 v0, 0x42800000
    mul-float/2addr v0, p2
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
    goto :L0
  :L5
  .line 90
    const/4 v2, 0
    goto :L1
.end method

.method static tv(Landroid/content/Context;FIZ)Landroid/widget/TextView;
  .registers 7
  .prologue
    const/4 v2, 1
  .line 97
    new-instance v0, Landroid/widget/TextView;
    invoke-direct { v0, p0 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 98
    invoke-virtual { v0, v2, p1 }, Landroid/widget/TextView;->setTextSize(IF)V
  .line 99
    invoke-virtual { v0, p2 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 100
    if-eqz p3, :L0
  .line 101
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setSingleLine(Z)V
  .line 102
    sget-object v1, Landroid/text/TextUtils$TruncateAt;->MARQUEE:Landroid/text/TextUtils$TruncateAt;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V
  .line 103
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setHorizontalFadingEdgeEnabled(Z)V
  :L0
  .line 105
    invoke-static { v0 }, Lcom/techno/technoui/settings/customfont/Fonts;->apply(Landroid/view/View;)V
  .line 106
    return-object v0
.end method

.method static when(Landroid/content/Context;J)Ljava/lang/CharSequence;
  .registers 6
  .prologue
  .line 120
    new-instance v0, Ljava/util/Date;
    invoke-direct { v0, p1, p2 }, Ljava/util/Date;-><init>(J)V
  .line 121
    invoke-static { p1, p2 }, Landroid/text/format/DateUtils;->isToday(J)Z
    move-result v1
    if-eqz v1, :L1
    invoke-static { p0 }, Landroid/text/format/DateFormat;->getTimeFormat(Landroid/content/Context;)Ljava/text/DateFormat;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;
    move-result-object v0
  :L0
    return-object v0
  :L1
    invoke-static { p0 }, Landroid/text/format/DateFormat;->getDateFormat(Landroid/content/Context;)Ljava/text/DateFormat;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;
    move-result-object v0
    goto :L0
.end method
