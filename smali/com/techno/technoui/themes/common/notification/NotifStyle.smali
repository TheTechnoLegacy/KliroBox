.class public final Lcom/techno/technoui/themes/common/notification/NotifStyle;
.super Ljava/lang/Object;
.source "NotifStyle.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/techno/technoui/themes/common/notification/NotifStyle$OptionView;,
        Lcom/techno/technoui/themes/common/notification/NotifStyle$Pick;
    }
.end annotation


# static fields
.field static d:F

.field static open:Landroid/app/Dialog;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static build(Landroid/content/Context;Landroid/service/notification/StatusBarNotification;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    .locals 13

    .prologue
    .line 98
    sget-object v1, Lcom/techno/technoui/themes/common/notification/NotifStyle;->open:Landroid/app/Dialog;

    if-eqz v1, :cond_0

    .line 100
    :try_start_0
    sget-object v1, Lcom/techno/technoui/themes/common/notification/NotifStyle;->open:Landroid/app/Dialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->dismiss()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_3

    .line 105
    :cond_0
    :goto_0
    new-instance v7, Landroid/view/ContextThemeWrapper;

    const v1, 0x1030071

    invoke-direct {v7, p0, v1}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    .line 106
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    sput v1, Lcom/techno/technoui/themes/common/notification/NotifStyle;->d:F

    .line 107
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 108
    sget-object v8, Lcom/techno/technoui/UiNotificationListener;->instance:Lcom/techno/technoui/UiNotificationListener;

    .line 109
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    .line 111
    const/4 v1, 0x0

    .line 113
    const/4 v2, 0x0

    :try_start_1
    invoke-virtual {v4, v3, v2}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v2

    invoke-virtual {v4, v2}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    move-result-object v2

    .line 114
    :try_start_2
    invoke-virtual {v4, v3}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_2

    move-result-object v1

    .line 118
    :goto_1
    invoke-virtual/range {p5 .. p5}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_2

    .line 122
    :goto_2
    new-instance v9, Landroid/app/Dialog;

    const v4, 0x1030071

    invoke-direct {v9, v7, v4}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 123
    sput-object v9, Lcom/techno/technoui/themes/common/notification/NotifStyle;->open:Landroid/app/Dialog;

    .line 124
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 125
    const/4 v4, 0x1

    invoke-virtual {v10, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 126
    const/high16 v4, 0x41800000    # 16.0f

    invoke-static {v4}, Lcom/techno/technoui/themes/common/notification/NotifStyle;->dp(F)I

    move-result v4

    const/high16 v5, 0x41800000    # 16.0f

    invoke-static {v5}, Lcom/techno/technoui/themes/common/notification/NotifStyle;->dp(F)I

    move-result v5

    const/high16 v6, 0x41800000    # 16.0f

    invoke-static {v6}, Lcom/techno/technoui/themes/common/notification/NotifStyle;->dp(F)I

    move-result v6

    const/high16 v11, 0x41000000    # 8.0f

    invoke-static {v11}, Lcom/techno/technoui/themes/common/notification/NotifStyle;->dp(F)I

    move-result v11

    invoke-virtual {v10, v4, v5, v6, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 129
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 130
    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 131
    const/16 v5, 0x10

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 132
    new-instance v5, Landroid/widget/ImageView;

    invoke-direct {v5, v7}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 133
    invoke-virtual {v5, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 134
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42400000    # 48.0f

    invoke-static {v6}, Lcom/techno/technoui/themes/common/notification/NotifStyle;->dp(F)I

    move-result v6

    const/high16 v11, 0x42400000    # 48.0f

    invoke-static {v11}, Lcom/techno/technoui/themes/common/notification/NotifStyle;->dp(F)I

    move-result v11

    invoke-direct {v1, v6, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 135
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 136
    const/4 v5, 0x1

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 137
    const/high16 v5, 0x41400000    # 12.0f

    invoke-static {v5}, Lcom/techno/technoui/themes/common/notification/NotifStyle;->dp(F)I

    move-result v5

    const/4 v6, 0x0

    const/high16 v11, 0x41000000    # 8.0f

    invoke-static {v11}, Lcom/techno/technoui/themes/common/notification/NotifStyle;->dp(F)I

    move-result v11

    const/4 v12, 0x0

    invoke-virtual {v1, v5, v6, v11, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 138
    const/16 v5, 0x12

    const/4 v6, -0x1

    invoke-static {v7, p2, v5, v6}, Lcom/techno/technoui/themes/common/notification/NotifStyle;->text(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v5

    .line 139
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 140
    if-eqz p5, :cond_1

    .line 141
    const/16 v5, 0xe

    const v6, -0x666667

    move-object/from16 v0, p5

    invoke-static {v7, v0, v5, v6}, Lcom/techno/technoui/themes/common/notification/NotifStyle;->text(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 143
    :cond_1
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const/16 v5, 0xe

    const v6, -0x666667

    invoke-static {v7, v2, v5, v6}, Lcom/techno/technoui/themes/common/notification/NotifStyle;->text(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 144
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, 0x0

    const/4 v6, -0x2

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v2, v5, v6, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 145
    new-instance v1, Landroid/widget/ImageView;

    invoke-direct {v1, v7}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 146
    const v2, 0x1080049

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 147
    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {v2}, Lcom/techno/technoui/themes/common/notification/NotifStyle;->dp(F)I

    move-result v2

    const/high16 v5, 0x41000000    # 8.0f

    invoke-static {v5}, Lcom/techno/technoui/themes/common/notification/NotifStyle;->dp(F)I

    move-result v5

    const/high16 v6, 0x41000000    # 8.0f

    invoke-static {v6}, Lcom/techno/technoui/themes/common/notification/NotifStyle;->dp(F)I

    move-result v6

    const/high16 v11, 0x41000000    # 8.0f

    invoke-static {v11}, Lcom/techno/technoui/themes/common/notification/NotifStyle;->dp(F)I

    move-result v11

    invoke-virtual {v1, v2, v5, v6, v11}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 148
    new-instance v2, Lcom/techno/technoui/themes/common/notification/NotifStyle$3;

    invoke-direct {v2, v3, p1, v9, p0}, Lcom/techno/technoui/themes/common/notification/NotifStyle$3;-><init>(Ljava/lang/String;Landroid/service/notification/StatusBarNotification;Landroid/app/Dialog;Landroid/content/Context;)V

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 164
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42200000    # 40.0f

    invoke-static {v3}, Lcom/techno/technoui/themes/common/notification/NotifStyle;->dp(F)I

    move-result v3

    const/high16 v5, 0x42200000    # 40.0f

    invoke-static {v5}, Lcom/techno/technoui/themes/common/notification/NotifStyle;->dp(F)I

    move-result v5

    invoke-direct {v2, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 165
    invoke-virtual {v10, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 168
    const/4 v1, 0x2

    move/from16 v0, p4

    if-gt v0, v1, :cond_3

    const/4 v1, 0x1

    .line 169
    :goto_3
    const/4 v2, 0x2

    new-array v5, v2, [Lcom/techno/technoui/themes/common/notification/NotifStyle$OptionView;

    .line 170
    const/4 v2, 0x0

    new-instance v3, Lcom/techno/technoui/themes/common/notification/NotifStyle$OptionView;

    const v4, 0x1080032

    const-string v6, "Default"

    const-string v11, "Sound or vibration"

    invoke-direct {v3, v7, v4, v6, v11}, Lcom/techno/technoui/themes/common/notification/NotifStyle$OptionView;-><init>(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)V

    aput-object v3, v5, v2

    .line 171
    const/4 v2, 0x1

    new-instance v3, Lcom/techno/technoui/themes/common/notification/NotifStyle$OptionView;

    const v4, 0x1080031

    const-string v6, "Silent"

    const-string v11, "No sound or vibration"

    invoke-direct {v3, v7, v4, v6, v11}, Lcom/techno/technoui/themes/common/notification/NotifStyle$OptionView;-><init>(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)V

    aput-object v3, v5, v2

    .line 172
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 173
    const/high16 v3, 0x41400000    # 12.0f

    invoke-static {v3}, Lcom/techno/technoui/themes/common/notification/NotifStyle;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 174
    const/4 v3, 0x0

    aget-object v3, v5, v3

    iget-object v3, v3, Lcom/techno/technoui/themes/common/notification/NotifStyle$OptionView;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v10, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 175
    const/4 v3, 0x1

    aget-object v3, v5, v3

    iget-object v3, v3, Lcom/techno/technoui/themes/common/notification/NotifStyle$OptionView;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v10, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 176
    const/4 v2, 0x0

    aget-object v3, v5, v2

    if-nez v1, :cond_4

    const/4 v2, 0x1

    :goto_4
    invoke-virtual {v3, v2}, Lcom/techno/technoui/themes/common/notification/NotifStyle$OptionView;->select(Z)V

    .line 177
    const/4 v2, 0x1

    aget-object v2, v5, v2

    invoke-virtual {v2, v1}, Lcom/techno/technoui/themes/common/notification/NotifStyle$OptionView;->select(Z)V

    .line 178
    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Runnable;

    .line 179
    const/4 v1, 0x0

    aget-object v1, v5, v1

    iget-object v11, v1, Lcom/techno/technoui/themes/common/notification/NotifStyle$OptionView;->root:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/techno/technoui/themes/common/notification/NotifStyle$Pick;

    const/4 v4, 0x3

    const/4 v6, 0x0

    move-object v2, p0

    move-object v3, p1

    invoke-direct/range {v1 .. v6}, Lcom/techno/technoui/themes/common/notification/NotifStyle$Pick;-><init>(Landroid/content/Context;Landroid/service/notification/StatusBarNotification;I[Lcom/techno/technoui/themes/common/notification/NotifStyle$OptionView;I)V

    invoke-virtual {v11, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 180
    const/4 v1, 0x1

    aget-object v1, v5, v1

    iget-object v11, v1, Lcom/techno/technoui/themes/common/notification/NotifStyle$OptionView;->root:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/techno/technoui/themes/common/notification/NotifStyle$Pick;

    const/4 v4, 0x2

    const/4 v6, 0x1

    move-object v2, p0

    move-object v3, p1

    invoke-direct/range {v1 .. v6}, Lcom/techno/technoui/themes/common/notification/NotifStyle$Pick;-><init>(Landroid/content/Context;Landroid/service/notification/StatusBarNotification;I[Lcom/techno/technoui/themes/common/notification/NotifStyle$OptionView;I)V

    invoke-virtual {v11, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 183
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 184
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 185
    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 186
    const-string v2, "Dismiss"

    invoke-static {v7, v2}, Lcom/techno/technoui/themes/common/notification/NotifStyle;->button(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v2

    .line 187
    const-string v3, "Turn off"

    invoke-static {v7, v3}, Lcom/techno/technoui/themes/common/notification/NotifStyle;->button(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v3

    .line 188
    const-string v4, "Done"

    invoke-static {v7, v4}, Lcom/techno/technoui/themes/common/notification/NotifStyle;->button(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v4

    .line 189
    new-instance v5, Lcom/techno/technoui/themes/common/notification/NotifStyle$4;

    invoke-direct {v5, v8, p1, v9}, Lcom/techno/technoui/themes/common/notification/NotifStyle$4;-><init>(Lcom/techno/technoui/UiNotificationListener;Landroid/service/notification/StatusBarNotification;Landroid/app/Dialog;)V

    invoke-virtual {v2, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 200
    new-instance v5, Lcom/techno/technoui/themes/common/notification/NotifStyle$5;

    invoke-direct {v5, p0, p1, v8, v9}, Lcom/techno/technoui/themes/common/notification/NotifStyle$5;-><init>(Landroid/content/Context;Landroid/service/notification/StatusBarNotification;Lcom/techno/technoui/UiNotificationListener;Landroid/app/Dialog;)V

    invoke-virtual {v3, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 212
    new-instance v5, Lcom/techno/technoui/themes/common/notification/NotifStyle$6;

    invoke-direct {v5, v9}, Lcom/techno/technoui/themes/common/notification/NotifStyle$6;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 218
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 219
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 220
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, v7}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 221
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v3, v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 222
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 223
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 224
    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {v3}, Lcom/techno/technoui/themes/common/notification/NotifStyle;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 225
    invoke-virtual {v10, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 227
    const/4 v1, 0x1

    invoke-virtual {v9, v1}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 228
    invoke-virtual {v9, v10}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 229
    const/4 v1, 0x1

    invoke-virtual {v9, v1}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 230
    invoke-virtual {v9}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    .line 231
    const/16 v2, 0x7f0

    invoke-virtual {v1, v2}, Landroid/view/Window;->setType(I)V

    .line 232
    invoke-virtual {v1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    .line 233
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 234
    const/high16 v4, 0x43be0000    # 380.0f

    invoke-static {v4}, Lcom/techno/technoui/themes/common/notification/NotifStyle;->dp(F)I

    move-result v4

    int-to-float v3, v3

    const v5, 0x3f6b851f    # 0.92f

    mul-float/2addr v3, v5

    float-to-int v3, v3

    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 235
    const v3, 0x3f19999a    # 0.6f

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->dimAmount:F

    .line 236
    invoke-virtual {v1, v2}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 237
    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroid/view/Window;->addFlags(I)V

    .line 239
    :try_start_3
    invoke-virtual {v9}, Landroid/app/Dialog;->show()V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_0

    .line 243
    :goto_5
    return-void

    .line 118
    :cond_2
    const/16 p5, 0x0

    goto/16 :goto_2

    .line 168
    :cond_3
    const/4 v1, 0x0

    goto/16 :goto_3

    .line 176
    :cond_4
    const/4 v2, 0x0

    goto/16 :goto_4

    .line 240
    :catch_0
    move-exception v1

    .line 241
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Can\'t show the style card: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {p0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    goto :goto_5

    .line 115
    :catch_1
    move-exception v2

    move-object v2, v3

    goto/16 :goto_1

    :catch_2
    move-exception v4

    goto/16 :goto_1

    .line 101
    :catch_3
    move-exception v1

    goto/16 :goto_0
.end method

.method static button(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;
    .locals 3

    .prologue
    .line 256
    new-instance v0, Landroid/widget/Button;

    const/4 v1, 0x0

    const v2, 0x101032b

    invoke-direct {v0, p0, v1, v2}, Landroid/widget/Button;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 257
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 258
    const v1, -0xcc4a1b

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextColor(I)V

    .line 259
    return-object v0
.end method

.method static dp(F)I
    .locals 1

    .prologue
    .line 33
    sget v0, Lcom/techno/technoui/themes/common/notification/NotifStyle;->d:F

    mul-float/2addr v0, p0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method static root(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;I)Ljava/lang/String;
    .locals 6

    .prologue
    .line 38
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CLASSPATH=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageCodePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\' app_process /system/bin com.techno.technoui.themes.common.notification.RootCh "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " 2>&1"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 40
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v1

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "su"

    aput-object v4, v2, v3

    const/4 v3, 0x1

    const-string v4, "-c"

    aput-object v4, v2, v3

    const/4 v3, 0x2

    aput-object v0, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/Runtime;->exec([Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v0

    .line 41
    invoke-virtual {v0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    .line 42
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 43
    const/16 v3, 0x800

    new-array v3, v3, [B

    .line 45
    :goto_0
    invoke-virtual {v1, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_0

    .line 46
    const/4 v5, 0x0

    invoke-virtual {v2, v3, v5, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 50
    :catch_0
    move-exception v0

    .line 51
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ERR "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_1
    return-object v0

    .line 48
    :cond_0
    :try_start_1
    invoke-virtual {v0}, Ljava/lang/Process;->waitFor()I

    .line 49
    const-string v0, "UTF-8"

    invoke-virtual {v2, v0}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    move-result-object v0

    goto :goto_1
.end method

.method static setImportance(Landroid/content/Context;Landroid/service/notification/StatusBarNotification;I)V
    .locals 2

    .prologue
    .line 79
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/techno/technoui/themes/common/notification/NotifStyle$2;

    invoke-direct {v1, p1, p0, p2}, Lcom/techno/technoui/themes/common/notification/NotifStyle$2;-><init>(Landroid/service/notification/StatusBarNotification;Landroid/content/Context;I)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 93
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 94
    return-void
.end method

.method public static show(Landroid/content/Context;Landroid/service/notification/StatusBarNotification;)V
    .locals 3

    .prologue
    .line 56
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 57
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/techno/technoui/themes/common/notification/NotifStyle$1;

    invoke-direct {v2, p1, p0, v0}, Lcom/techno/technoui/themes/common/notification/NotifStyle$1;-><init>(Landroid/service/notification/StatusBarNotification;Landroid/content/Context;Landroid/os/Handler;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 75
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 76
    return-void
.end method

.method static text(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;
    .locals 3

    .prologue
    .line 246
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 247
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 248
    const/4 v1, 0x2

    int-to-float v2, p2

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 249
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 250
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 251
    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 252
    return-object v0
.end method
