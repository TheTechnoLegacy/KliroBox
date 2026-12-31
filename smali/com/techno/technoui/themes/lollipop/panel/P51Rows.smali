.class public final Lcom/techno/technoui/themes/lollipop/panel/P51Rows;
.super Ljava/lang/Object;
.source "P51Rows.java"

.field final collapse:Ljava/lang/Runnable;

.field final themed:Landroid/content/Context;

.method public constructor <init>(Landroid/content/Context;Ljava/lang/Runnable;)V
  .registers 3
  .prologue
  .line 32
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 33
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->themed:Landroid/content/Context;
  .line 34
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->collapse:Ljava/lang/Runnable;
  .line 35
    return-void
.end method

.method private actions(Landroid/view/View;Landroid/service/notification/StatusBarNotification;)V
  .catch Ljava/lang/Throwable; { :L2 .. :L3 } :L7
  .registers 13
  .prologue
    const/4 v9, 0
    const/4 v4, 0
  .line 219
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->actions:I
    invoke-virtual { p1, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
  .line 220
    if-nez v0, :L1
  :L0
  .line 258
    return-void
  :L1
  .line 223
    invoke-virtual { v0, v4 }, Landroid/view/ViewGroup;->setVisibility(I)V
  .line 224
    invoke-virtual { v0 }, Landroid/view/ViewGroup;->removeAllViews()V
  .line 225
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$id;->action_divider:I
    invoke-static { p1, v1 }, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->show(Landroid/view/View;I)V
  .line 226
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->themed:Landroid/content/Context;
  :L2
  .line 228
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->themed:Landroid/content/Context;
    invoke-virtual { p2 }, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;
    move-result-object v3
    const/4 v5, 2
    invoke-virtual { v2, v3, v5 }, Landroid/content/Context;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;
  :L3
    move-result-object v1
    move-object v2, v1
  :L4
  .line 232
    invoke-virtual { p2 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v1
    iget-object v5, v1, Landroid/app/Notification;->actions:[Landroid/app/Notification$Action;
    move v3, v4
  :L5
  .line 233
    array-length v1, v5
    if-ge v3, v1, :L0
    const/4 v1, 3
    if-ge v3, v1, :L0
  .line 234
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->themed:Landroid/content/Context;
    invoke-static { v1 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v1
    sget v6, Lcom/techno/technoui/themes/lollipop/panel/R$layout;->notification_material_action:I
    invoke-virtual { v1, v6, v0, v4 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/widget/Button;
  .line 235
    aget-object v6, v5, v3
    iget-object v6, v6, Landroid/app/Notification$Action;->title:Ljava/lang/CharSequence;
    invoke-virtual { v1, v6 }, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V
  .line 236
    aget-object v6, v5, v3
    invoke-virtual { v6 }, Landroid/app/Notification$Action;->getIcon()Landroid/graphics/drawable/Icon;
    move-result-object v6
    invoke-direct { p0, v6, v2 }, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->load(Landroid/graphics/drawable/Icon;Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    move-result-object v6
  .line 237
    if-eqz v6, :L6
  .line 238
    const/high16 v7, 0x41c00000
    iget-object v8, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->themed:Landroid/content/Context;
    invoke-virtual { v8 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v8
    invoke-virtual { v8 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v8
    iget v8, v8, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr v7, v8
    invoke-static { v7 }, Ljava/lang/Math;->round(F)I
    move-result v7
  .line 239
    invoke-virtual { v6 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object v6
  .line 240
    invoke-virtual { v6, v4, v4, v7, v7 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  .line 241
    invoke-virtual { v1 }, Landroid/widget/Button;->getCurrentTextColor()I
    move-result v7
    sget-object v8, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;
    invoke-virtual { v6, v7, v8 }, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V
  .line 242
    invoke-virtual { v1, v6, v9, v9, v9 }, Landroid/widget/Button;->setCompoundDrawablesRelative(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
  :L6
  .line 244
    aget-object v6, v5, v3
    iget-object v6, v6, Landroid/app/Notification$Action;->actionIntent:Landroid/app/PendingIntent;
  .line 245
    new-instance v7, Lcom/techno/technoui/themes/lollipop/panel/P51Rows$1;
    invoke-direct { v7, p0, v6 }, Lcom/techno/technoui/themes/lollipop/panel/P51Rows$1;-><init>(Lcom/techno/technoui/themes/lollipop/panel/P51Rows;Landroid/app/PendingIntent;)V
    invoke-virtual { v1, v7 }, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 256
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;
    invoke-virtual { v1 }, Landroid/widget/Button;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v7
    iget v7, v7, Landroid/view/ViewGroup$LayoutParams;->height:I
    const/high16 v8, 0x3f800000
    invoke-direct { v6, v4, v7, v8 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual { v0, v1, v6 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 233
    add-int/lit8 v1, v3, 1
    move v3, v1
    goto :L5
  :L7
  .line 229
    move-exception v2
    move-object v2, v1
    goto :L4
.end method

.method static cs(Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/CharSequence;
  .registers 5
  .prologue
    const/4 v1, 0
  .line 38
    if-nez p0, :L3
    move-object v0, v1
  :L0
  .line 39
    if-eqz v0, :L1
    invoke-interface { v0 }, Ljava/lang/CharSequence;->length()I
    move-result v2
    if-nez v2, :L2
  :L1
    move-object v0, v1
  :L2
    return-object v0
  :L3
  .line 38
    invoke-virtual { p0, p1 }, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;
    move-result-object v0
    goto :L0
.end method

.method private fill(Landroid/view/View;Landroid/service/notification/StatusBarNotification;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L35
  .catch Ljava/lang/Throwable; { :L5 .. :L6 } :L24
  .registers 15
  .prologue
  .line 112
    invoke-virtual { p2 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v5
  .line 113
    iget-object v6, v5, Landroid/app/Notification;->extras:Landroid/os/Bundle;
  .line 114
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->themed:Landroid/content/Context;
  :L0
  .line 116
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->themed:Landroid/content/Context;
    invoke-virtual { p2 }, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;
    move-result-object v2
    const/4 v3, 2
    invoke-virtual { v1, v2, v3 }, Landroid/content/Context;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;
  :L1
    move-result-object v0
  :L2
  .line 120
    invoke-virtual { v5 }, Landroid/app/Notification;->getSmallIcon()Landroid/graphics/drawable/Icon;
    move-result-object v1
    invoke-direct { p0, v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->load(Landroid/graphics/drawable/Icon;Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    move-result-object v3
  .line 121
    invoke-virtual { v5 }, Landroid/app/Notification;->getLargeIcon()Landroid/graphics/drawable/Icon;
    move-result-object v1
    invoke-direct { p0, v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->load(Landroid/graphics/drawable/Icon;Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    move-result-object v4
  .line 122
    iget v0, v5, Landroid/app/Notification;->color:I
    if-eqz v0, :L22
    iget v0, v5, Landroid/app/Notification;->color:I
    move v2, v0
  :L3
  .line 124
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->icon:I
    invoke-virtual { p1, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/ImageView;
  .line 125
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$id;->right_icon:I
    invoke-virtual { p1, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/widget/ImageView;
  .line 126
    if-eqz v0, :L4
  .line 127
    const/4 v7, 0
    invoke-virtual { v0, v7 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 128
    if-eqz v4, :L23
  .line 129
    invoke-virtual { v0, v4 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 130
    if-eqz v1, :L4
    if-eqz v3, :L4
  .line 131
    const/4 v0, 0
    invoke-virtual { v1, v0 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 132
    invoke-virtual { v3 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v1, v0 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 133
    const/high16 v0, 0x40400000
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->themed:Landroid/content/Context;
    invoke-virtual { v3 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v3
    invoke-virtual { v3 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v3
    iget v3, v3, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr v0, v3
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
    invoke-direct { p0, v1, v2, v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->legacyBackground(Landroid/widget/ImageView;II)V
  :L4
  .line 140
    const-string v0, "android.title"
    invoke-static { v6, v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->cs(Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/CharSequence;
    move-result-object v0
  .line 141
    const-string v1, "android.text"
    invoke-static { v6, v1 }, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->cs(Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/CharSequence;
    move-result-object v7
  .line 142
    const-string v1, "android.subText"
    invoke-static { v6, v1 }, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->cs(Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/CharSequence;
    move-result-object v8
  .line 143
    const-string v1, "android.infoText"
    invoke-static { v6, v1 }, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->cs(Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/CharSequence;
    move-result-object v1
  .line 144
    if-nez v0, :L7
  :L5
  .line 146
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->themed:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v0
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->themed:Landroid/content/Context;
  .line 147
    invoke-virtual { v2 }, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v2
    invoke-virtual { p2 }, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;
    move-result-object v3
    const/4 v4, 0
    invoke-virtual { v2, v3, v4 }, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;
    move-result-object v2
  .line 146
    invoke-virtual { v0, v2 }, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;
  :L6
    move-result-object v0
  :L7
  .line 152
    sget v2, Lcom/techno/technoui/themes/lollipop/panel/R$id;->title:I
    invoke-static { p1, v2, v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->text(Landroid/view/View;ILjava/lang/CharSequence;)V
  .line 153
    const/4 v3, 0
    const/4 v0, 0
  .line 154
    if-eqz v7, :L8
  .line 155
    sget v2, Lcom/techno/technoui/themes/lollipop/panel/R$id;->text:I
    invoke-static { p1, v2, v7 }, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->text(Landroid/view/View;ILjava/lang/CharSequence;)V
  .line 156
    const/4 v3, 1
  :L8
  .line 158
    if-nez v1, :L9
    iget v2, v5, Landroid/app/Notification;->number:I
    if-lez v2, :L9
  .line 159
    invoke-static { }, Ljava/text/NumberFormat;->getIntegerInstance()Ljava/text/NumberFormat;
    move-result-object v1
    iget v2, v5, Landroid/app/Notification;->number:I
    int-to-long v10, v2
    invoke-virtual { v1, v10, v11 }, Ljava/text/NumberFormat;->format(J)Ljava/lang/String;
    move-result-object v1
  :L9
  .line 161
    if-eqz v1, :L10
  .line 162
    sget v2, Lcom/techno/technoui/themes/lollipop/panel/R$id;->info:I
    invoke-static { p1, v2, v1 }, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->text(Landroid/view/View;ILjava/lang/CharSequence;)V
  .line 163
    const/4 v3, 1
  :L10
  .line 165
    if-nez v6, :L25
    const/4 v1, 0
    move v4, v1
  :L11
  .line 166
    if-eqz v6, :L26
    const-string v1, "android.progressIndeterminate"
    invoke-virtual { v6, v1 }, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L26
    const/4 v1, 1
    move v2, v1
  :L12
  .line 167
    if-eqz v8, :L27
  .line 168
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$id;->text:I
    invoke-static { p1, v1, v8 }, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->text(Landroid/view/View;ILjava/lang/CharSequence;)V
  .line 169
    const/4 v1, 1
  .line 170
    if-eqz v7, :L37
  .line 171
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->text2:I
    invoke-static { p1, v0, v7 }, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->text(Landroid/view/View;ILjava/lang/CharSequence;)V
  .line 172
    const/4 v0, 1
    move v2, v0
    move v3, v1
  :L13
  .line 184
    if-eqz v6, :L14
    const-string v0, "android.showWhen"
    const/4 v1, 1
    invoke-virtual { v6, v0, v1 }, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    if-eqz v0, :L15
  :L14
  .line 185
    if-eqz v6, :L29
    const-string v0, "android.showChronometer"
    invoke-virtual { v6, v0 }, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L29
  .line 186
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->chronometer:I
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->stubbed(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
  .line 187
    instance-of v0, v1, Landroid/widget/Chronometer;
    if-eqz v0, :L15
  .line 188
    const/4 v0, 0
    invoke-virtual { v1, v0 }, Landroid/view/View;->setVisibility(I)V
    move-object v0, v1
  .line 189
    check-cast v0, Landroid/widget/Chronometer;
    iget-wide v4, v5, Landroid/app/Notification;->when:J
    invoke-static { }, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v6
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v8
    sub-long/2addr v6, v8
    add-long/2addr v4, v6
    invoke-virtual { v0, v4, v5 }, Landroid/widget/Chronometer;->setBase(J)V
  .line 190
    check-cast v1, Landroid/widget/Chronometer;
    invoke-virtual { v1 }, Landroid/widget/Chronometer;->start()V
  :L15
  .line 202
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->line1:I
    invoke-virtual { p1, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
  .line 203
    if-eqz v1, :L17
  .line 204
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->themed:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v4
    if-eqz v2, :L32
    if-eqz v3, :L32
  .line 205
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->notification_top_pad_narrow:I
  :L16
  .line 204
    invoke-virtual { v4, v0 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
  .line 206
    const/4 v2, 0
    const/4 v4, 0
    const/4 v5, 0
    invoke-virtual { v1, v2, v0, v4, v5 }, Landroid/view/View;->setPadding(IIII)V
  :L17
  .line 208
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->line3:I
    invoke-virtual { p1, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
  .line 209
    if-eqz v1, :L19
  .line 210
    if-eqz v3, :L33
    const/4 v0, 0
  :L18
    invoke-virtual { v1, v0 }, Landroid/view/View;->setVisibility(I)V
  :L19
  .line 212
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->overflow_divider:I
    invoke-virtual { p1, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
  .line 213
    if-eqz v1, :L21
  .line 214
    if-eqz v3, :L34
    const/4 v0, 0
  :L20
    invoke-virtual { v1, v0 }, Landroid/view/View;->setVisibility(I)V
  :L21
  .line 216
    return-void
  :L22
  .line 123
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->themed:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$color;->notification_icon_bg_color:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getColor(I)I
    move-result v0
    move v2, v0
    goto/16 :L3
  :L23
  .line 136
    invoke-virtual { v0, v3 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 137
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->themed:Landroid/content/Context;
    invoke-virtual { v1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    sget v3, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->notification_large_icon_circle_padding:I
    invoke-virtual { v1, v3 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v1
    invoke-direct { p0, v0, v2, v1 }, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->legacyBackground(Landroid/widget/ImageView;II)V
    goto/16 :L4
  :L24
  .line 148
    move-exception v0
  .line 149
    invoke-virtual { p2 }, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;
    move-result-object v0
    goto/16 :L7
  :L25
  .line 165
    const-string v1, "android.progressMax"
    const/4 v2, 0
    invoke-virtual { v6, v1, v2 }, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I
    move-result v1
    move v4, v1
    goto/16 :L11
  :L26
  .line 166
    const/4 v1, 0
    move v2, v1
    goto/16 :L12
  :L27
  .line 174
    if-nez v4, :L28
    if-eqz v2, :L36
  :L28
  .line 175
    const v1, 16908301
    invoke-direct { p0, p1, v1 }, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->stubbed(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
  .line 176
    instance-of v7, v1, Landroid/widget/ProgressBar;
    if-eqz v7, :L36
  .line 177
    const/4 v0, 0
    invoke-virtual { v1, v0 }, Landroid/view/View;->setVisibility(I)V
    move-object v0, v1
  .line 178
    check-cast v0, Landroid/widget/ProgressBar;
    invoke-virtual { v0, v2 }, Landroid/widget/ProgressBar;->setIndeterminate(Z)V
    move-object v0, v1
  .line 179
    check-cast v0, Landroid/widget/ProgressBar;
    invoke-virtual { v0, v4 }, Landroid/widget/ProgressBar;->setMax(I)V
  .line 180
    check-cast v1, Landroid/widget/ProgressBar;
    const-string v0, "android.progress"
    const/4 v2, 0
    invoke-virtual { v6, v0, v2 }, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I
    move-result v0
    invoke-virtual { v1, v0 }, Landroid/widget/ProgressBar;->setProgress(I)V
  .line 181
    const/4 v0, 1
    move v2, v0
    goto/16 :L13
  :L29
  .line 192
    iget-wide v0, v5, Landroid/app/Notification;->when:J
    const-wide/16 v6, 0
    cmp-long v0, v0, v6
    if-eqz v0, :L15
  .line 193
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->time:I
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->stubbed(Landroid/view/View;I)Landroid/view/View;
    move-result-object v0
  .line 194
    instance-of v1, v0, Landroid/widget/TextView;
    if-eqz v1, :L15
  .line 195
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  .line 196
    iget-wide v6, v5, Landroid/app/Notification;->when:J
    invoke-static { v6, v7 }, Landroid/text/format/DateUtils;->isToday(J)Z
    move-result v1
  .line 197
    check-cast v0, Landroid/widget/TextView;
    if-eqz v1, :L31
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->themed:Landroid/content/Context;
    invoke-static { v1 }, Landroid/text/format/DateFormat;->getTimeFormat(Landroid/content/Context;)Ljava/text/DateFormat;
    move-result-object v1
    new-instance v4, Ljava/util/Date;
    iget-wide v6, v5, Landroid/app/Notification;->when:J
    invoke-direct { v4, v6, v7 }, Ljava/util/Date;-><init>(J)V
    invoke-virtual { v1, v4 }, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;
    move-result-object v1
  :L30
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    goto/16 :L15
  :L31
  .line 198
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->themed:Landroid/content/Context;
    invoke-static { v1 }, Landroid/text/format/DateFormat;->getDateFormat(Landroid/content/Context;)Ljava/text/DateFormat;
    move-result-object v1
    new-instance v4, Ljava/util/Date;
    iget-wide v6, v5, Landroid/app/Notification;->when:J
    invoke-direct { v4, v6, v7 }, Ljava/util/Date;-><init>(J)V
    invoke-virtual { v1, v4 }, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;
    move-result-object v1
    goto :L30
  :L32
  .line 205
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->notification_top_pad:I
    goto/16 :L16
  :L33
  .line 210
    const/16 v0, 8
    goto/16 :L18
  :L34
  .line 214
    const/16 v0, 8
    goto/16 :L20
  :L35
  .line 117
    move-exception v1
    goto/16 :L2
  :L36
    move v2, v0
    goto/16 :L13
  :L37
    move v2, v0
    move v3, v1
    goto/16 :L13
.end method

.method private static gone(Landroid/view/View;I)V
  .registers 4
  .prologue
  .line 301
    invoke-virtual { p0, p1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
  .line 302
    if-eqz v0, :L0
  .line 303
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  :L0
  .line 305
    return-void
.end method

.method private static image(Landroid/view/View;ILandroid/graphics/Bitmap;)V
  .registers 5
  .prologue
  .line 294
    invoke-virtual { p0, p1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
  .line 295
    instance-of v1, v0, Landroid/widget/ImageView;
    if-eqz v1, :L0
  .line 296
    check-cast v0, Landroid/widget/ImageView;
    invoke-virtual { v0, p2 }, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V
  :L0
  .line 298
    return-void
.end method

.method private legacyBackground(Landroid/widget/ImageView;II)V
  .registers 6
  .prologue
  .line 261
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->themed:Landroid/content/Context;
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$drawable;->notification_icon_legacy_bg:I
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object v0
  .line 262
    sget-object v1, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;
    invoke-virtual { v0, p2, v1 }, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V
  .line 263
    invoke-virtual { p1, v0 }, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 264
    invoke-virtual { p1, p3, p3, p3, p3 }, Landroid/widget/ImageView;->setPadding(IIII)V
  .line 265
    return-void
.end method

.method private load(Landroid/graphics/drawable/Icon;Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
  .catch Ljava/lang/Throwable; { :L1 .. :L2 } :L3
  .registers 5
  .prologue
    const/4 v0, 0
  .line 269
    if-nez p1, :L1
  :L0
  .line 271
    return-object v0
  :L1
  .line 269
    invoke-virtual { p1, p2 }, Landroid/graphics/drawable/Icon;->loadDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
  :L2
    move-result-object v0
    goto :L0
  :L3
  .line 270
    move-exception v1
    goto :L0
.end method

.method private static show(Landroid/view/View;I)V
  .registers 4
  .prologue
  .line 308
    invoke-virtual { p0, p1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
  .line 309
    if-eqz v0, :L0
  .line 310
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  :L0
  .line 312
    return-void
.end method

.method private stubbed(Landroid/view/View;I)Landroid/view/View;
  .registers 5
  .prologue
  .line 277
    invoke-virtual { p1, p2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
  .line 278
    instance-of v0, v1, Landroid/view/ViewStub;
    if-eqz v0, :L0
    move-object v0, v1
  .line 279
    check-cast v0, Landroid/view/ViewStub;
    invoke-virtual { v0, p2 }, Landroid/view/ViewStub;->setInflatedId(I)V
  .line 280
    check-cast v1, Landroid/view/ViewStub;
    invoke-virtual { v1 }, Landroid/view/ViewStub;->inflate()Landroid/view/View;
    move-result-object v1
  :L0
  .line 282
    return-object v1
.end method

.method private static text(Landroid/view/View;ILjava/lang/CharSequence;)V
  .registers 5
  .prologue
  .line 286
    invoke-virtual { p0, p1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
  .line 287
    instance-of v0, v1, Landroid/widget/TextView;
    if-eqz v0, :L0
    move-object v0, v1
  .line 288
    check-cast v0, Landroid/widget/TextView;
    invoke-virtual { v0, p2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 289
    const/4 v0, 0
    invoke-virtual { v1, v0 }, Landroid/view/View;->setVisibility(I)V
  :L0
  .line 291
    return-void
.end method

.method public contracted(Landroid/service/notification/StatusBarNotification;Landroid/view/ViewGroup;)Landroid/view/View;
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 6
  .prologue
  .line 43
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v0
  .line 44
    iget-object v1, v0, Landroid/app/Notification;->contentView:Landroid/widget/RemoteViews;
    if-eqz v1, :L4
  :L0
  .line 46
    iget-object v0, v0, Landroid/app/Notification;->contentView:Landroid/widget/RemoteViews;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->themed:Landroid/content/Context;
    invoke-virtual { v0, v1, p2 }, Landroid/widget/RemoteViews;->apply(Landroid/content/Context;Landroid/view/ViewGroup;)Landroid/view/View;
  :L1
    move-result-object v0
  :L2
  .line 53
    return-object v0
  :L3
  .line 47
    move-exception v0
  :L4
  .line 51
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->themed:Landroid/content/Context;
    invoke-static { v0 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$layout;->notification_template_material_base:I
    const/4 v2, 0
    invoke-virtual { v0, v1, p2, v2 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object v0
  .line 52
    invoke-direct { p0, v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->fill(Landroid/view/View;Landroid/service/notification/StatusBarNotification;)V
    goto :L2
.end method

.method public expanded(Landroid/service/notification/StatusBarNotification;Landroid/view/ViewGroup;)Landroid/view/View;
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L23
  .registers 13
  .prologue
    const/4 v4, 1
    const/4 v2, 0
    const/4 v5, 0
  .line 57
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v3
  .line 58
    iget-object v0, v3, Landroid/app/Notification;->bigContentView:Landroid/widget/RemoteViews;
    if-eqz v0, :L3
  :L0
  .line 60
    iget-object v0, v3, Landroid/app/Notification;->bigContentView:Landroid/widget/RemoteViews;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->themed:Landroid/content/Context;
    invoke-virtual { v0, v1, p2 }, Landroid/widget/RemoteViews;->apply(Landroid/content/Context;Landroid/view/ViewGroup;)Landroid/view/View;
  :L1
    move-result-object v2
  :L2
  .line 108
    return-object v2
  :L3
  .line 64
    iget-object v0, v3, Landroid/app/Notification;->contentView:Landroid/widget/RemoteViews;
    if-nez v0, :L2
  :L4
  .line 67
    iget-object v7, v3, Landroid/app/Notification;->extras:Landroid/os/Bundle;
  .line 68
    if-nez v7, :L13
    move-object v0, v2
  :L5
  .line 69
    if-nez v7, :L14
    move-object v1, v2
  :L6
  .line 70
    const-string v6, "android.bigText"
    invoke-static { v7, v6 }, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->cs(Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/CharSequence;
    move-result-object v8
  .line 71
    iget-object v6, v3, Landroid/app/Notification;->actions:[Landroid/app/Notification$Action;
    if-eqz v6, :L15
    iget-object v3, v3, Landroid/app/Notification;->actions:[Landroid/app/Notification$Action;
    array-length v3, v3
    if-lez v3, :L15
    move v3, v4
  :L7
  .line 72
    instance-of v6, v0, Landroid/graphics/Bitmap;
    if-eqz v6, :L16
    sget v6, Lcom/techno/technoui/themes/lollipop/panel/R$layout;->notification_template_material_big_picture:I
  :L8
  .line 76
    if-eqz v6, :L2
  .line 79
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->themed:Landroid/content/Context;
    invoke-static { v2 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v2
    invoke-virtual { v2, v6, p2, v5 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object v2
  .line 80
    invoke-direct { p0, v2, p1 }, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->fill(Landroid/view/View;Landroid/service/notification/StatusBarNotification;)V
  .line 81
    instance-of v9, v0, Landroid/graphics/Bitmap;
    if-eqz v9, :L9
  .line 82
    sget v9, Lcom/techno/technoui/themes/lollipop/panel/R$id;->big_picture:I
    check-cast v0, Landroid/graphics/Bitmap;
    invoke-static { v2, v9, v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->image(Landroid/view/View;ILandroid/graphics/Bitmap;)V
  :L9
  .line 84
    const-string v0, "android.title.big"
    invoke-static { v7, v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->cs(Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/CharSequence;
    move-result-object v0
  .line 85
    if-eqz v0, :L10
  .line 86
    sget v9, Lcom/techno/technoui/themes/lollipop/panel/R$id;->title:I
    invoke-static { v2, v9, v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->text(Landroid/view/View;ILjava/lang/CharSequence;)V
  :L10
  .line 88
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$layout;->notification_template_material_big_text:I
    if-ne v6, v0, :L20
  .line 89
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->big_text:I
    invoke-static { v2, v0, v8 }, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->text(Landroid/view/View;ILjava/lang/CharSequence;)V
  .line 90
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->text:I
    invoke-static { v2, v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->gone(Landroid/view/View;I)V
  :L11
  .line 99
    const-string v0, "android.summaryText"
    invoke-static { v7, v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->cs(Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/CharSequence;
    move-result-object v0
  .line 100
    if-eqz v0, :L12
  .line 101
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$id;->text:I
    invoke-static { v2, v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->text(Landroid/view/View;ILjava/lang/CharSequence;)V
  .line 102
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->line3:I
    invoke-static { v2, v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->show(Landroid/view/View;I)V
  .line 103
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->overflow_divider:I
    invoke-static { v2, v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->show(Landroid/view/View;I)V
  :L12
  .line 105
    if-eqz v3, :L2
  .line 106
    invoke-direct { p0, v2, p1 }, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->actions(Landroid/view/View;Landroid/service/notification/StatusBarNotification;)V
    goto :L2
  :L13
  .line 68
    const-string v0, "android.picture"
    invoke-virtual { v7, v0 }, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    goto :L5
  :L14
  .line 69
    const-string v1, "android.textLines"
    invoke-virtual { v7, v1 }, Landroid/os/Bundle;->getCharSequenceArray(Ljava/lang/String;)[Ljava/lang/CharSequence;
    move-result-object v1
    goto :L6
  :L15
    move v3, v5
  .line 71
    goto :L7
  :L16
  .line 73
    if-eqz v1, :L17
    array-length v6, v1
    if-lez v6, :L17
    sget v6, Lcom/techno/technoui/themes/lollipop/panel/R$layout;->notification_template_material_inbox:I
    goto :L8
  :L17
  .line 74
    if-eqz v8, :L18
    sget v6, Lcom/techno/technoui/themes/lollipop/panel/R$layout;->notification_template_material_big_text:I
    goto :L8
  :L18
  .line 75
    if-eqz v3, :L19
    sget v6, Lcom/techno/technoui/themes/lollipop/panel/R$layout;->notification_template_material_big_base:I
    goto :L8
  :L19
    move v6, v5
    goto :L8
  :L20
  .line 91
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$layout;->notification_template_material_inbox:I
    if-ne v6, v0, :L11
  .line 92
    const/4 v0, 7
    new-array v0, v0, [I
    sget v6, Lcom/techno/technoui/themes/lollipop/panel/R$id;->inbox_text0:I
    aput v6, v0, v5
    sget v6, Lcom/techno/technoui/themes/lollipop/panel/R$id;->inbox_text1:I
    aput v6, v0, v4
    const/4 v4, 2
    sget v6, Lcom/techno/technoui/themes/lollipop/panel/R$id;->inbox_text2:I
    aput v6, v0, v4
    const/4 v4, 3
    sget v6, Lcom/techno/technoui/themes/lollipop/panel/R$id;->inbox_text3:I
    aput v6, v0, v4
    const/4 v4, 4
    sget v6, Lcom/techno/technoui/themes/lollipop/panel/R$id;->inbox_text4:I
    aput v6, v0, v4
    const/4 v4, 5
    sget v6, Lcom/techno/technoui/themes/lollipop/panel/R$id;->inbox_text5:I
    aput v6, v0, v4
    const/4 v4, 6
    sget v6, Lcom/techno/technoui/themes/lollipop/panel/R$id;->inbox_text6:I
    aput v6, v0, v4
  :L21
  .line 94
    array-length v4, v0
    if-ge v5, v4, :L22
    array-length v4, v1
    if-ge v5, v4, :L22
  .line 95
    aget v4, v0, v5
    aget-object v6, v1, v5
    invoke-static { v2, v4, v6 }, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->text(Landroid/view/View;ILjava/lang/CharSequence;)V
  .line 94
    add-int/lit8 v5, v5, 1
    goto :L21
  :L22
  .line 97
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->text:I
    invoke-static { v2, v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->gone(Landroid/view/View;I)V
    goto :L11
  :L23
  .line 61
    move-exception v0
    goto/16 :L4
.end method
