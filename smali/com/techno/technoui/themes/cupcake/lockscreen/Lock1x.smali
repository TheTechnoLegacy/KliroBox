.class public final Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;
.super Landroid/widget/FrameLayout;
.source "Lock1x.java"

.field private alarmGroup:Landroid/view/View;

.field private alarmSpacer:Landroid/view/View;

.field private alarmText:Landroid/widget/TextView;

.field private batGroup:Landroid/view/View;

.field private batIcon:Landroid/widget/ImageView;

.field private batSpacer:Landroid/view/View;

.field private batText:Landroid/widget/TextView;

.field private final c:Landroid/content/Context;

.field private final d:F

.field private date:Landroid/widget/TextView;

.field private instr:Landroid/view/View;

.field private lockedGroup:Landroid/view/View;

.field private final ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;

.field private sim1:Landroid/widget/TextView;

.field private sim2:Landroid/widget/TextView;

.field private final tick:Landroid/content/BroadcastReceiver;

.field private time:Landroid/widget/TextView;

.field private v10:Z

.method public constructor <init>(Landroid/content/Context;Lcom/techno/technoui/themes/common/lockscreen/LockScreen;)V
  .catch Ljava/lang/Throwable; { :L2 .. :L3 } :L5
  .registers 10
  .prologue
    const/4 v2, 0
    const/4 v1, 1
  .line 40
    invoke-direct { p0, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 33
    new-instance v0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x$1;-><init>(Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->tick:Landroid/content/BroadcastReceiver;
  .line 41
    iput-object p1, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->c:Landroid/content/Context;
  .line 42
    iput-object p2, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
  .line 43
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    iput v0, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->d:F
  .line 44
    const-string v0, "android_10_22"
    invoke-virtual { p2 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->prefs()Landroid/content/SharedPreferences;
    move-result-object v3
    const-string v4, "theme"
    const-string v5, ""
    invoke-interface { v3, v4, v5 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v0, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L4
    const-string v0, "10"
  .line 45
    invoke-virtual { p2 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->prefs()Landroid/content/SharedPreferences;
    move-result-object v3
    const-string v4, "classic_era"
    const-string v5, "20"
    invoke-interface { v3, v4, v5 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v0, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L4
    move v0, v1
  :L0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->v10:Z
  .line 46
    invoke-direct { p0 }, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->build()V
  .line 47
    iget-boolean v0, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->v10:Z
    if-eqz v0, :L1
  .line 48
    const/high16 v0, 0xff000000
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->setBackgroundColor(I)V
  :L1
  .line 50
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->setFocusable(Z)V
  .line 51
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->setFocusableInTouchMode(Z)V
  .line 52
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v3, 26
    if-lt v0, v3, :L3
  :L2
  .line 54
    const-class v0, Landroid/view/View;
    const-string v3, "setDefaultFocusHighlightEnabled"
    const/4 v4, 1
    new-array v4, v4, [Ljava/lang/Class;
    const/4 v5, 0
    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;
    aput-object v6, v4, v5
    invoke-virtual { v0, v3, v4 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v0
    const/4 v3, 1
    new-array v3, v3, [Ljava/lang/Object;
    const/4 v4, 0
    const/4 v5, 0
    invoke-static { v5 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v5
    aput-object v5, v3, v4
    invoke-virtual { v0, p0, v3 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  :L3
  .line 59
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->setHapticFeedbackEnabled(Z)V
  .line 60
    new-instance v0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x$2;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x$2;-><init>(Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;)V
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
  .line 66
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->setLongClickable(Z)V
  .line 67
    return-void
  :L4
    move v0, v2
  .line 45
    goto :L0
  :L5
  .line 55
    move-exception v0
    goto :L3
.end method

.method private build()V
  .catch Ljava/lang/Throwable; { :L1 .. :L2 } :L5
  .registers 12
  .prologue
    const/16 v10, 8
    const/4 v1, 0
    const/16 v9, 17
    const/4 v8, -2
    const/4 v7, -1
  .line 108
    new-instance v2, Landroid/widget/LinearLayout;
    iget-object v0, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->c:Landroid/content/Context;
    invoke-direct { v2, v0 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 109
    const/4 v0, 1
    invoke-virtual { v2, v0 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 110
    const/16 v0, 80
    invoke-virtual { v2, v0 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 111
    new-instance v3, Landroid/widget/LinearLayout;
    iget-object v0, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->c:Landroid/content/Context;
    invoke-direct { v3, v0 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 112
    const/4 v0, 1
    invoke-virtual { v3, v0 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 113
    const-string v0, "l1x_popup_full_dark"
    const-string v4, "drawable"
    invoke-direct { p0, v0, v4 }, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->rid(Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    invoke-virtual { v3, v0 }, Landroid/widget/LinearLayout;->setBackgroundResource(I)V
  .line 114
    iget-boolean v0, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->v10:Z
    if-nez v0, :L0
  .line 115
    const/high16 v0, 0x41a00000
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->dp(F)I
    move-result v0
    const/high16 v4, 0x41a00000
    invoke-direct { p0, v4 }, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->dp(F)I
    move-result v4
    invoke-virtual { v3, v1, v0, v1, v4 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  :L0
  .line 117
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v0, v7, v8 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 118
    iput v9, v0, Landroid/widget/LinearLayout$LayoutParams;->gravity:I
  .line 119
    const/high16 v4, 0x41700000
    invoke-direct { p0, v4 }, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->dp(F)I
    move-result v4
    const/high16 v5, 0x41700000
    invoke-direct { p0, v5 }, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->dp(F)I
    move-result v5
    const/high16 v6, 0x41700000
    invoke-direct { p0, v6 }, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->dp(F)I
    move-result v6
    invoke-virtual { v0, v4, v1, v5, v6 }, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V
  .line 120
    invoke-virtual { v2, v3, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 122
    const/high16 v0, 0x42080000
    invoke-direct { p0, v0, v9 }, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->tv(FI)Landroid/widget/TextView;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->sim1:Landroid/widget/TextView;
  .line 123
    const/high16 v0, 0x42080000
    invoke-direct { p0, v0, v9 }, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->tv(FI)Landroid/widget/TextView;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->sim2:Landroid/widget/TextView;
  .line 124
    iget-object v0, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->sim1:Landroid/widget/TextView;
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v4, v7, v8 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v3, v0, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 125
    iget-object v0, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->sim2:Landroid/widget/TextView;
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v4, v7, v8 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v3, v0, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 126
    invoke-direct { p0, v10, v1 }, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->divider(II)Landroid/view/View;
    move-result-object v0
    invoke-virtual { v3, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 128
    const/high16 v0, 0x42080000
    invoke-direct { p0, v0, v9 }, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->tv(FI)Landroid/widget/TextView;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->time:Landroid/widget/TextView;
  .line 129
    const/high16 v0, 0x41900000
    invoke-direct { p0, v0, v9 }, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->tv(FI)Landroid/widget/TextView;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->date:Landroid/widget/TextView;
  .line 130
    iget-object v0, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->time:Landroid/widget/TextView;
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v4, v7, v8 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v3, v0, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 131
    iget-object v0, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->date:Landroid/widget/TextView;
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v4, v7, v8 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v3, v0, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 132
    invoke-direct { p0, v1, v10 }, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->divider(II)Landroid/view/View;
    move-result-object v0
    invoke-virtual { v3, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 134
    new-instance v0, Landroid/widget/ImageView;
    iget-object v4, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->c:Landroid/content/Context;
    invoke-direct { v0, v4 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->batIcon:Landroid/widget/ImageView;
  .line 135
    const/high16 v0, 0x41900000
    invoke-direct { p0, v0, v9 }, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->tv(FI)Landroid/widget/TextView;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->batText:Landroid/widget/TextView;
  .line 136
    iget-object v0, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->batIcon:Landroid/widget/ImageView;
    iget-object v4, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->batText:Landroid/widget/TextView;
    invoke-direct { p0, v0, v4 }, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->iconRow(Landroid/widget/ImageView;Landroid/widget/TextView;)Landroid/widget/LinearLayout;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->batGroup:Landroid/view/View;
  .line 137
    iget-object v0, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->batGroup:Landroid/view/View;
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v4, v7, v8 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v3, v0, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 138
    invoke-direct { p0, v10, v10 }, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->divider(II)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->batSpacer:Landroid/view/View;
  .line 139
    iget-object v0, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->batSpacer:Landroid/view/View;
    invoke-virtual { v3, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 141
    new-instance v0, Landroid/widget/ImageView;
    iget-object v4, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->c:Landroid/content/Context;
    invoke-direct { v0, v4 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
  .line 142
    const-string v4, "l1x_ic_lock_idle_alarm"
    const-string v5, "drawable"
    invoke-direct { p0, v4, v5 }, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->rid(Ljava/lang/String;Ljava/lang/String;)I
    move-result v4
    invoke-virtual { v0, v4 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 143
    const/high16 v4, 0x41900000
    invoke-direct { p0, v4, v9 }, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->tv(FI)Landroid/widget/TextView;
    move-result-object v4
    iput-object v4, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->alarmText:Landroid/widget/TextView;
  .line 144
    iget-object v4, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->alarmText:Landroid/widget/TextView;
    invoke-direct { p0, v0, v4 }, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->iconRow(Landroid/widget/ImageView;Landroid/widget/TextView;)Landroid/widget/LinearLayout;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->alarmGroup:Landroid/view/View;
  .line 145
    iget-object v0, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->alarmGroup:Landroid/view/View;
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v4, v7, v8 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v3, v0, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 146
    invoke-direct { p0, v10, v10 }, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->divider(II)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->alarmSpacer:Landroid/view/View;
  .line 147
    iget-object v0, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->alarmSpacer:Landroid/view/View;
    invoke-virtual { v3, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 149
    new-instance v0, Landroid/widget/ImageView;
    iget-object v4, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->c:Landroid/content/Context;
    invoke-direct { v0, v4 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
  .line 150
    const-string v4, "l1x_ic_lock_idle_lock"
    const-string v5, "drawable"
    invoke-direct { p0, v4, v5 }, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->rid(Ljava/lang/String;Ljava/lang/String;)I
    move-result v4
    invoke-virtual { v0, v4 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 151
    const/high16 v4, 0x41900000
    invoke-direct { p0, v4, v9 }, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->tv(FI)Landroid/widget/TextView;
    move-result-object v4
  .line 152
    const-string v5, "Screen locked."
    invoke-virtual { v4, v5 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 153
    invoke-direct { p0, v0, v4 }, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->iconRow(Landroid/widget/ImageView;Landroid/widget/TextView;)Landroid/widget/LinearLayout;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->lockedGroup:Landroid/view/View;
  .line 154
    iget-object v0, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->lockedGroup:Landroid/view/View;
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v4, v7, v8 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v3, v0, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 156
    const/high16 v0, 0x41600000
    invoke-direct { p0, v0, v9 }, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->tv(FI)Landroid/widget/TextView;
    move-result-object v4
  .line 157
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v5, v7, v8 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 158
    const/high16 v0, 0x40a00000
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->dp(F)I
    move-result v0
    iput v0, v5, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I
  :L1
  .line 161
    iget-object v0, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->c:Landroid/content/Context;
    const-string v6, "keyguard"
    invoke-virtual { v0, v6 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/KeyguardManager;
    invoke-virtual { v0 }, Landroid/app/KeyguardManager;->isKeyguardSecure()Z
  :L2
    move-result v0
  :L3
  .line 165
    if-eqz v0, :L6
    const-string v0, "Press Menu to unlock or place emergency call."
  :L4
    invoke-virtual { v4, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 166
    iput-object v4, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->instr:Landroid/view/View;
  .line 167
    invoke-virtual { v3, v4, v5 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 169
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v0, v7, v7 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { p0, v2, v0 }, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 170
    return-void
  :L5
  .line 162
    move-exception v0
    move v0, v1
    goto :L3
  :L6
  .line 165
    const-string v0, "Press Menu to unlock."
    goto :L4
.end method

.method private divider(II)Landroid/view/View;
  .registers 7
  .prologue
  .line 87
    new-instance v1, Landroid/view/View;
    iget-object v0, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->c:Landroid/content/Context;
    invoke-direct { v1, v0 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
  .line 88
    iget-boolean v0, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->v10:Z
    if-eqz v0, :L1
    const-string v0, "e10_divider_horizontal_bright"
  :L0
    const-string v2, "drawable"
    invoke-direct { p0, v0, v2 }, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->rid(Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    invoke-virtual { v1, v0 }, Landroid/view/View;->setBackgroundResource(I)V
  .line 89
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v2, -1
    const/high16 v3, 0x3f800000
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->dp(F)I
    move-result v3
    invoke-direct { v0, v2, v3 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 90
    int-to-float v2, p1
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->dp(F)I
    move-result v2
    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I
  .line 91
    int-to-float v2, p2
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->dp(F)I
    move-result v2
    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I
  .line 92
    invoke-virtual { v1, v0 }, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 93
    return-object v1
  :L1
  .line 88
    const-string v0, "l1x_divider_horizontal_dark"
    goto :L0
.end method

.method private dp(F)I
  .registers 3
  .prologue
  .line 70
    iget v0, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->d:F
    mul-float/2addr v0, p1
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
    return v0
.end method

.method private iconRow(Landroid/widget/ImageView;Landroid/widget/TextView;)Landroid/widget/LinearLayout;
  .registers 7
  .prologue
    const/4 v3, -2
  .line 97
    new-instance v0, Landroid/widget/LinearLayout;
    iget-object v1, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->c:Landroid/content/Context;
    invoke-direct { v0, v1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 98
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 99
    const/16 v1, 17
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 100
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v1, v3, v3 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 101
    const/high16 v2, 0x40c00000
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->dp(F)I
    move-result v2
    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I
  .line 102
    invoke-virtual { v0, p1, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 103
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v1, v3, v3 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v0, p2, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 104
    return-object v0
.end method

.method private rid(Ljava/lang/String;Ljava/lang/String;)I
  .registers 5
  .prologue
  .line 74
    iget-object v0, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->c:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->c:Landroid/content/Context;
    invoke-virtual { v1 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, p1, p2, v1 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    return v0
.end method

.method private tv(FI)Landroid/widget/TextView;
  .registers 5
  .prologue
  .line 78
    new-instance v0, Landroid/widget/TextView;
    iget-object v1, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->c:Landroid/content/Context;
    invoke-direct { v0, v1 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 79
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setTextSize(F)V
  .line 80
    const/4 v1, -1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 81
    invoke-virtual { v0, p2 }, Landroid/widget/TextView;->setGravity(I)V
  .line 82
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
  .line 83
    return-object v0
.end method

.method protected onAttachedToWindow()V
  .registers 4
  .prologue
  .line 254
    invoke-super { p0 }, Landroid/widget/FrameLayout;->onAttachedToWindow()V
  .line 255
    new-instance v0, Landroid/content/IntentFilter;
    invoke-direct { v0 }, Landroid/content/IntentFilter;-><init>()V
  .line 256
    const-string v1, "android.intent.action.TIME_TICK"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 257
    const-string v1, "android.intent.action.TIME_SET"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 258
    const-string v1, "android.intent.action.TIMEZONE_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 259
    const-string v1, "android.intent.action.BATTERY_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 260
    iget-object v1, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->c:Landroid/content/Context;
    iget-object v2, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->tick:Landroid/content/BroadcastReceiver;
    invoke-virtual { v1, v2, v0 }, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
  .line 261
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->refresh()V
  .line 262
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->requestFocus()Z
  .line 263
    return-void
.end method

.method protected onDetachedFromWindow()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 3
  .prologue
  .line 267
    invoke-super { p0 }, Landroid/widget/FrameLayout;->onDetachedFromWindow()V
  :L0
  .line 269
    iget-object v0, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->c:Landroid/content/Context;
    iget-object v1, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->tick:Landroid/content/BroadcastReceiver;
    invoke-virtual { v0, v1 }, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
  :L1
  .line 273
    return-void
  :L2
  .line 270
    move-exception v0
    goto :L1
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
  .registers 4
  .prologue
  .line 245
    const/16 v0, 82
    if-ne p1, v0, :L1
  .line 246
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->unlock()V
  .line 247
    const/4 v0, 1
  :L0
  .line 249
    return v0
  :L1
    invoke-super { p0, p1, p2 }, Landroid/widget/FrameLayout;->onKeyDown(ILandroid/view/KeyEvent;)Z
    move-result v0
    goto :L0
.end method

.method refresh()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L42
  .catch Ljava/lang/Throwable; { :L5 .. :L6 } :L40
  .catch Ljava/lang/Throwable; { :L8 .. :L10 } :L41
  .catch Ljava/lang/Throwable; { :L13 .. :L15 } :L39
  .catch Ljava/lang/Throwable; { :L20 .. :L21 } :L42
  .catch Ljava/lang/Throwable; { :L22 .. :L23 } :L43
  .catch Ljava/lang/Throwable; { :L24 .. :L25 } :L44
  .catch Ljava/lang/Throwable; { :L29 .. :L31 } :L41
  .catch Ljava/lang/Throwable; { :L33 .. :L35 } :L39
  .registers 11
  .prologue
    const/16 v9, 100
    const/4 v1, 0
    const/16 v3, 8
    const/4 v5, 1
    const/4 v4, 0
  .line 173
    new-instance v0, Ljava/util/Date;
    invoke-direct { v0 }, Ljava/util/Date;-><init>()V
  .line 174
    iget-object v2, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->time:Landroid/widget/TextView;
    iget-object v6, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->c:Landroid/content/Context;
    invoke-static { v6 }, Landroid/text/format/DateFormat;->getTimeFormat(Landroid/content/Context;)Ljava/text/DateFormat;
    move-result-object v6
    invoke-virtual { v6, v0 }, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;
    move-result-object v6
    invoke-virtual { v2, v6 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 175
    iget-object v2, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->date:Landroid/widget/TextView;
    iget-object v6, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->c:Landroid/content/Context;
    invoke-static { v6 }, Landroid/text/format/DateFormat;->getDateFormat(Landroid/content/Context;)Ljava/text/DateFormat;
    move-result-object v6
    invoke-virtual { v6, v0 }, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v2, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L0
  .line 179
    iget-object v0, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->c:Landroid/content/Context;
    const-string v2, "phone"
    invoke-virtual { v0, v2 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/telephony/TelephonyManager;
  .line 180
    invoke-virtual { v0 }, Landroid/telephony/TelephonyManager;->getSimState()I
    move-result v2
    if-ne v2, v5, :L20
  .line 181
    const-string v2, "No SIM card."
  :L1
    move-object v0, v1
  :L2
  .line 192
    iget-object v6, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->sim1:Landroid/widget/TextView;
    invoke-virtual { v6, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 193
    iget-object v6, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->sim1:Landroid/widget/TextView;
    invoke-static { v2 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v2
    if-eqz v2, :L26
    move v2, v3
  :L3
    invoke-virtual { v6, v2 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 194
    iget-object v2, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->sim2:Landroid/widget/TextView;
    invoke-virtual { v2, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 195
    iget-object v2, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->sim2:Landroid/widget/TextView;
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L27
    move v0, v3
  :L4
    invoke-virtual { v2, v0 }, Landroid/widget/TextView;->setVisibility(I)V
  :L5
  .line 199
    iget-object v0, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->c:Landroid/content/Context;
    const/4 v2, 0
    new-instance v6, Landroid/content/IntentFilter;
    const-string v7, "android.intent.action.BATTERY_CHANGED"
    invoke-direct { v6, v7 }, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, v2, v6 }, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    move-result-object v0
  .line 200
    if-eqz v0, :L45
  .line 201
    const-string v2, "level"
    const/4 v6, 0
    invoke-virtual { v0, v2, v6 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v2
    mul-int/lit8 v2, v2, 100
    const/4 v6, 1
    const-string v7, "scale"
    const/16 v8, 100
    invoke-virtual { v0, v7, v8 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v7
    invoke-static { v6, v7 }, Ljava/lang/Math;->max(II)I
    move-result v6
    div-int/2addr v2, v6
  .line 202
    const-string v6, "plugged"
    const/4 v7, 0
    invoke-virtual { v0, v6, v7 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
  :L6
    move-result v0
    if-eqz v0, :L28
    move v0, v5
  :L7
  .line 203
    if-eqz v0, :L30
  :L8
  .line 205
    iget-object v0, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->batIcon:Landroid/widget/ImageView;
    const-string v6, "l1x_ic_lock_idle_charging"
    const-string v7, "drawable"
    invoke-direct { p0, v6, v7 }, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->rid(Ljava/lang/String;Ljava/lang/String;)I
    move-result v6
    invoke-virtual { v0, v6 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 206
    iget-object v6, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->batText:Landroid/widget/TextView;
    if-lt v2, v9, :L29
    const-string v0, "Charged."
  :L9
    invoke-virtual { v6, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L10
    move v0, v5
  :L11
  .line 216
    if-eqz v0, :L32
    move v0, v4
  :L12
  .line 217
    iget-object v2, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->batGroup:Landroid/view/View;
    invoke-virtual { v2, v0 }, Landroid/view/View;->setVisibility(I)V
  .line 218
    iget-object v2, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->batSpacer:Landroid/view/View;
    invoke-virtual { v2, v0 }, Landroid/view/View;->setVisibility(I)V
  :L13
  .line 221
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v2, 21
    if-lt v0, v2, :L34
  .line 222
    iget-object v0, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->c:Landroid/content/Context;
    const-string v2, "alarm"
    invoke-virtual { v0, v2 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/AlarmManager;
  .line 223
    invoke-virtual { v0 }, Landroid/app/AlarmManager;->getNextAlarmClock()Landroid/app/AlarmManager$AlarmClockInfo;
    move-result-object v2
  .line 224
    if-eqz v2, :L16
  .line 225
    iget-object v0, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->c:Landroid/content/Context;
    invoke-static { v0 }, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L33
    const-string v0, "E kk:mm"
  :L14
    invoke-virtual { v2 }, Landroid/app/AlarmManager$AlarmClockInfo;->getTriggerTime()J
    move-result-wide v6
    invoke-static { v0, v6, v7 }, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;J)Ljava/lang/CharSequence;
    move-result-object v0
    invoke-interface { v0 }, Ljava/lang/CharSequence;->toString()Ljava/lang/String;
  :L15
    move-result-object v1
  :L16
  .line 233
    if-eqz v1, :L36
    invoke-virtual { v1 }, Ljava/lang/String;->length()I
    move-result v0
    if-lez v0, :L36
  :L17
  .line 234
    iget-object v0, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->alarmText:Landroid/widget/TextView;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 235
    iget-object v1, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->alarmGroup:Landroid/view/View;
    if-eqz v5, :L37
    move v0, v4
  :L18
    invoke-virtual { v1, v0 }, Landroid/view/View;->setVisibility(I)V
  .line 236
    iget-object v0, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->alarmSpacer:Landroid/view/View;
    if-eqz v5, :L38
  :L19
    invoke-virtual { v0, v4 }, Landroid/view/View;->setVisibility(I)V
  .line 237
    return-void
  :L20
  .line 183
    invoke-virtual { v0 }, Landroid/telephony/TelephonyManager;->getNetworkOperatorName()Ljava/lang/String;
  :L21
    move-result-object v2
  :L22
  .line 184
    invoke-virtual { v0 }, Landroid/telephony/TelephonyManager;->getSimOperatorName()Ljava/lang/String;
  :L23
    move-result-object v0
  .line 185
    if-eqz v0, :L2
  :L24
    invoke-interface { v0, v2 }, Ljava/lang/CharSequence;->equals(Ljava/lang/Object;)Z
  :L25
    move-result v6
    if-eqz v6, :L2
    move-object v0, v1
  .line 186
    goto/16 :L2
  :L26
    move v2, v4
  .line 193
    goto/16 :L3
  :L27
    move v0, v4
  .line 195
    goto/16 :L4
  :L28
    move v0, v4
  .line 202
    goto/16 :L7
  :L29
  .line 206
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v7, "Charging ("
    invoke-virtual { v0, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, "%)"
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto/16 :L9
  :L30
  .line 207
    const/16 v0, 20
    if-gt v2, v0, :L45
  .line 209
    iget-object v0, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->batIcon:Landroid/widget/ImageView;
    const-string v2, "l1x_ic_lock_idle_low_battery"
    const-string v6, "drawable"
    invoke-direct { p0, v2, v6 }, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->rid(Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
    invoke-virtual { v0, v2 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 210
    iget-object v0, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->batText:Landroid/widget/TextView;
    const-string v2, "Connect your charger."
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L31
    move v0, v5
    goto/16 :L11
  :L32
    move v0, v3
  .line 216
    goto/16 :L12
  :L33
  .line 225
    const-string v0, "E h:mm aa"
    goto :L14
  :L34
  .line 228
    iget-object v0, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->c:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    const-string v2, "next_alarm_formatted"
    invoke-static { v0, v2 }, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;
  :L35
    move-result-object v1
    goto/16 :L16
  :L36
    move v5, v4
  .line 233
    goto :L17
  :L37
    move v0, v3
  .line 235
    goto :L18
  :L38
    move v4, v3
  .line 236
    goto :L19
  :L39
  .line 230
    move-exception v0
    goto/16 :L16
  :L40
  .line 213
    move-exception v0
    move v0, v4
    goto/16 :L11
  :L41
    move-exception v0
    move v0, v5
    goto/16 :L11
  :L42
  .line 189
    move-exception v0
    move-object v0, v1
    move-object v2, v1
    goto/16 :L2
  :L43
    move-exception v0
    move-object v0, v1
    goto/16 :L2
  :L44
    move-exception v6
    goto/16 :L2
  :L45
    move v0, v4
    goto/16 :L11
.end method

.method unlock()V
  .registers 2
  .prologue
  .line 240
    iget-object v0, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->unlockHide()V
  .line 241
    return-void
.end method
