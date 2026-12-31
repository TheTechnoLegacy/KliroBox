.class public final Lcom/techno/technoui/themes/common/lockscreen/PatternGate;
.super Landroid/widget/FrameLayout;
.source "PatternGate.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/common/lockscreen/PatternGate$Result;
  }
.end annotation

.field private final static FAILED_ATTEMPTS_BEFORE_TIMEOUT:I = 5

.field private final static PATTERN_CLEAR_TIMEOUT_MS:J = 2000L

.field private final static TIMEOUT_MS:J = 30000L

.field private static failed:I

.field private static lockoutUntil:J

.field private final clear:Ljava/lang/Runnable;

.field private final d:F

.field private message:Landroid/widget/TextView;

.field private pv42:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;

.field private pv51:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;

.field private final result:Lcom/techno/technoui/themes/common/lockscreen/PatternGate$Result;

.field private final style:Ljava/lang/String;

.field private timer:Landroid/os/CountDownTimer;

.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Lcom/techno/technoui/themes/common/lockscreen/PatternGate$Result;)V
  .catch Ljava/lang/Throwable; { :L1 .. :L3 } :L6
  .registers 8
  .prologue
    const/4 v1, 1
  .line 61
    invoke-direct { p0, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 49
    new-instance v0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate$1;-><init>(Lcom/techno/technoui/themes/common/lockscreen/PatternGate;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->clear:Ljava/lang/Runnable;
  .line 62
    if-nez p2, :L0
    const-string p2, "android_42"
  :L0
    iput-object p2, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->style:Ljava/lang/String;
  .line 63
    iput-object p3, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->result:Lcom/techno/technoui/themes/common/lockscreen/PatternGate$Result;
  .line 64
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    iput v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->d:F
  .line 65
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->setClickable(Z)V
  .line 66
    const/4 v0, 0
  :L1
  .line 68
    const-string v2, "android_42"
    iget-object v3, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->style:Ljava/lang/String;
    invoke-virtual { v2, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :L2
    const-string v2, "android_44"
    iget-object v3, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->style:Ljava/lang/String;
    invoke-virtual { v2, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L4
  :L2
  .line 69
    const-string v2, "android_44"
    iget-object v3, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->style:Ljava/lang/String;
    invoke-virtual { v2, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    invoke-direct { p0, p1, v2 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->buildKeyguard(Landroid/content/Context;Z)V
  :L3
    move v0, v1
  :L4
  .line 76
    if-nez v0, :L5
  .line 77
    const-string v0, "android_51"
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->style:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L7
  .line 78
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->build51(Landroid/content/Context;)V
  :L5
  .line 85
    return-void
  :L6
  .line 72
    move-exception v1
  .line 73
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->removeAllViews()V
  .line 74
    const/4 v1, 0
    iput-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->pv42:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
    goto :L4
  :L7
  .line 79
    const-string v0, "android_40"
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->style:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L8
    const-string v0, "android_41"
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->style:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L9
  :L8
  .line 80
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->build40(Landroid/content/Context;)V
    goto :L5
  :L9
  .line 82
    const-string v0, "android_32"
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->style:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->build2x(Landroid/content/Context;Z)V
    goto :L5
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/common/lockscreen/PatternGate;)Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
  .registers 2
  .prologue
  .line 28
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->pv42:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
    return-object v0
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/common/lockscreen/PatternGate;)Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;
  .registers 2
  .prologue
  .line 28
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->pv51:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;
    return-object v0
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/common/lockscreen/PatternGate;)V
  .registers 1
  .prologue
  .line 28
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->started()V
    return-void
.end method

.method static synthetic access$300(Lcom/techno/technoui/themes/common/lockscreen/PatternGate;[I)V
  .registers 2
  .prologue
  .line 28
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->detected([I)V
    return-void
.end method

.method static synthetic access$400(Lcom/techno/technoui/themes/common/lockscreen/PatternGate;)Landroid/widget/TextView;
  .registers 2
  .prologue
  .line 28
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->message:Landroid/widget/TextView;
    return-object v0
.end method

.method static synthetic access$500(Lcom/techno/technoui/themes/common/lockscreen/PatternGate;Z)V
  .registers 2
  .prologue
  .line 28
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->setPatternEnabled(Z)V
    return-void
.end method

.method static synthetic access$602(I)I
  .registers 1
  .prologue
  .line 28
    sput p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->failed:I
    return p0
.end method

.method private build2x(Landroid/content/Context;Z)V
  .registers 13
  .prologue
  .line 165
    if-eqz p2, :L4
    const/4 v0, 0
  :L0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->setBackgroundColor(I)V
  .line 166
    new-instance v6, Landroid/widget/LinearLayout;
    invoke-direct { v6, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 167
    const/4 v0, 1
    invoke-virtual { v6, v0 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 168
    const/4 v0, 1
    invoke-virtual { v6, v0 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 169
    new-instance v7, Landroid/widget/RelativeLayout;
    invoke-direct { v7, p1 }, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V
  .line 170
    const/high16 v0, 0x41900000
    const/4 v1, -1
    invoke-direct { p0, p1, v0, v1 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->tv(Landroid/content/Context;FI)Landroid/widget/TextView;
    move-result-object v0
  .line 171
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setId(I)V
  .line 172
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setSingleLine(Z)V
  .line 173
    const/16 v1, 85
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setGravity(I)V
  .line 174
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->carrier(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 175
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;
    const/4 v2, -2
    const/4 v3, -2
    invoke-direct { v1, v2, v3 }, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V
  .line 176
    const/16 v2, 10
    invoke-virtual { v1, v2 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
  .line 177
    const/16 v2, 11
    invoke-virtual { v1, v2 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
  .line 178
    const/high16 v2, 0x40c00000
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->dp(F)I
    move-result v2
    iput v2, v1, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I
  .line 179
    const/high16 v2, 0x41000000
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->dp(F)I
    move-result v2
    iput v2, v1, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I
  .line 180
    invoke-virtual { v7, v0, v1 }, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 181
    new-instance v8, Landroid/widget/FrameLayout;
    invoke-direct { v8, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 182
    const/4 v0, 2
    invoke-virtual { v8, v0 }, Landroid/widget/FrameLayout;->setId(I)V
  .line 183
    invoke-static { p1 }, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L5
    const-string v2, "kk:mm"
  :L1
  .line 184
    if-eqz p2, :L6
  .line 185
    const-string v0, "fonts/l40_AndroidClock.ttf"
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->font(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Typeface;
    move-result-object v5
  .line 186
    const-string v0, "fonts/l40_AndroidClock_Highlight.ttf"
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->font(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Typeface;
    move-result-object v9
  .line 187
    const/high16 v3, 0x42600000
    const v4, -1275068417
    move-object v0, p0
    move-object v1, p1
    invoke-direct/range { v0 .. v5 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->clockText(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;
    move-result-object v0
    invoke-virtual { v8, v0 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V
  .line 188
    const/high16 v3, 0x42600000
    const v4, 2063597567
    move-object v0, p0
    move-object v1, p1
    move-object v5, v9
    invoke-direct/range { v0 .. v5 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->clockText(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;
    move-result-object v0
    invoke-virtual { v8, v0 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V
  :L2
  .line 194
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;
    const/4 v1, -2
    const/4 v2, -2
    invoke-direct { v0, v1, v2 }, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V
  .line 195
    const/16 v1, 9
    invoke-virtual { v0, v1 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
  .line 196
    const/16 v1, 10
    invoke-virtual { v0, v1 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
  .line 197
    const/high16 v1, 0x41700000
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->dp(F)I
    move-result v1
    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I
  .line 198
    const/high16 v1, 0x41a00000
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->dp(F)I
    move-result v1
    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I
  .line 199
    invoke-virtual { v7, v8, v0 }, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 200
    new-instance v0, Landroid/widget/TextClock;
    invoke-direct { v0, p1 }, Landroid/widget/TextClock;-><init>(Landroid/content/Context;)V
  .line 201
    const-string v1, "EEE, MMM d"
    invoke-virtual { v0, v1 }, Landroid/widget/TextClock;->setFormat12Hour(Ljava/lang/CharSequence;)V
  .line 202
    const-string v1, "EEE, MMM d"
    invoke-virtual { v0, v1 }, Landroid/widget/TextClock;->setFormat24Hour(Ljava/lang/CharSequence;)V
  .line 203
    const/high16 v1, 0x41900000
    invoke-virtual { v0, v1 }, Landroid/widget/TextClock;->setTextSize(F)V
  .line 204
    const/4 v1, -1
    invoke-virtual { v0, v1 }, Landroid/widget/TextClock;->setTextColor(I)V
  .line 205
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;
    const/4 v2, -2
    const/4 v3, -2
    invoke-direct { v1, v2, v3 }, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V
  .line 206
    const/4 v2, 3
    const/4 v3, 2
    invoke-virtual { v1, v2, v3 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V
  .line 207
    const/high16 v2, 0x41c00000
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->dp(F)I
    move-result v2
    iput v2, v1, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I
  .line 208
    invoke-virtual { v7, v0, v1 }, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 209
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v1, -1
    const/4 v2, -2
    invoke-direct { v0, v1, v2 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v6, v7, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 210
    new-instance v0, Landroid/view/View;
    invoke-direct { v0, p1 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
  .line 211
    const v1, 872415231
    invoke-virtual { v0, v1 }, Landroid/view/View;->setBackgroundColor(I)V
  .line 212
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v2, -1
    const/4 v3, 1
    const/high16 v4, 0x3f800000
    invoke-direct { p0, v4 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->dp(F)I
    move-result v4
    invoke-static { v3, v4 }, Ljava/lang/Math;->max(II)I
    move-result v3
    invoke-direct { v1, v2, v3 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 213
    const/high16 v2, 0x41000000
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->dp(F)I
    move-result v2
    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I
  .line 214
    const/high16 v2, 0x41000000
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->dp(F)I
    move-result v2
    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I
  .line 215
    invoke-virtual { v6, v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 216
    const/high16 v0, 0x41900000
    const/4 v1, -1
    invoke-direct { p0, p1, v0, v1 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->tv(Landroid/content/Context;FI)Landroid/widget/TextView;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->message:Landroid/widget/TextView;
  .line 217
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->message:Landroid/widget/TextView;
    const-string v1, "Draw pattern to unlock"
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 218
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v1, -2
    const/4 v2, -2
    invoke-direct { v0, v1, v2 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 219
    const/high16 v1, 0x41400000
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->dp(F)I
    move-result v1
    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I
  .line 220
    const/4 v1, 3
    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->gravity:I
  .line 221
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->message:Landroid/widget/TextView;
    invoke-virtual { v6, v1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 222
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v0, -1
    const/4 v2, 0
    const/high16 v3, 0x3f800000
    invoke-direct { v1, v0, v2, v3 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
  .line 223
    const/high16 v0, 0x40000000
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->dp(F)I
    move-result v0
    iput v0, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I
  .line 224
    if-eqz p2, :L7
    const-string v0, "ip32"
  :L3
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->pattern42(Landroid/content/Context;Ljava/lang/String;)Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
    move-result-object v0
    invoke-virtual { v6, v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 225
    new-instance v0, Landroid/widget/FrameLayout;
    invoke-direct { v0, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 226
    const/4 v1, -1
    invoke-direct { p0, p1, v1 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->emergency(Landroid/content/Context;I)Landroid/widget/Button;
    move-result-object v1
  .line 227
    const/high16 v2, 0x41000000
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->dp(F)I
    move-result v2
    invoke-virtual { v1, v2 }, Landroid/widget/Button;->setCompoundDrawablePadding(I)V
  .line 228
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v3, -2
    const/4 v4, -2
    const/16 v5, 17
    invoke-direct { v2, v3, v4, v5 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
    invoke-virtual { v0, v1, v2 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 229
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v2, -1
    const/4 v3, -2
    invoke-direct { v1, v2, v3 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v6, v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 230
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v1, -1
    const/4 v2, -1
    invoke-direct { v0, v1, v2 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { p0, v6, v0 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 231
    return-void
  :L4
  .line 165
    const/high16 v0, 0x70000000
    goto/16 :L0
  :L5
  .line 183
    const-string v2, "h:mm"
    goto/16 :L1
  :L6
  .line 190
    const/high16 v3, 0x42600000
    const/4 v4, -1
    const/4 v5, 0
    move-object v0, p0
    move-object v1, p1
    invoke-direct/range { v0 .. v5 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->clockText(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;
    move-result-object v0
  .line 191
    const/high16 v1, 0x40400000
    const/4 v2, 0
    const/4 v3, 0
    const/high16 v4, 0xc0000000
    invoke-virtual { v0, v1, v2, v3, v4 }, Landroid/widget/TextView;->setShadowLayer(FFFI)V
  .line 192
    invoke-virtual { v8, v0 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V
    goto/16 :L2
  :L7
  .line 224
    const-string v0, "android_1x"
    iget-object v2, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->style:Ljava/lang/String;
    invoke-virtual { v0, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L8
    const-string v0, "android_20"
    iget-object v2, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->style:Ljava/lang/String;
    invoke-virtual { v0, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L9
  :L8
    const-string v0, "ip21"
    goto :L3
  :L9
    const-string v0, "ip23"
    goto :L3
.end method

.method private build40(Landroid/content/Context;)V
  .registers 14
  .prologue
    const/high16 v11, 0x42280000
    const/4 v10, 1
    const/high16 v9, 0x41600000
    const/4 v4, -1
    const/4 v8, -2
  .line 257
    new-instance v6, Landroid/widget/LinearLayout;
    invoke-direct { v6, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 258
    invoke-virtual { v6, v10 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 259
    invoke-virtual { v6, v10 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 260
    new-instance v7, Landroid/widget/FrameLayout;
    invoke-direct { v7, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 261
    invoke-static { p1 }, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L1
    const-string v2, "kk:mm"
  :L0
  .line 262
    const/high16 v3, 0x42a00000
    const-string v0, "fonts/l40_AndroidClock.ttf"
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->font(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Typeface;
    move-result-object v5
    move-object v0, p0
    move-object v1, p1
    invoke-direct/range { v0 .. v5 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->clockText(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;
    move-result-object v0
    invoke-virtual { v7, v0 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V
  .line 263
    const/high16 v3, 0x42a00000
    const-string v0, "fonts/l40_AndroidClock_Highlight.ttf"
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->font(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Typeface;
    move-result-object v5
    move-object v0, p0
    move-object v1, p1
    invoke-direct/range { v0 .. v5 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->clockText(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;
    move-result-object v0
    invoke-virtual { v7, v0 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V
  .line 264
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v0, v8, v8 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 265
    const/4 v1, 5
    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->gravity:I
  .line 266
    const/high16 v1, 0x41b00000
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->dp(F)I
    move-result v1
    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I
  .line 267
    const/high16 v1, 0x41400000
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->dp(F)I
    move-result v1
    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I
  .line 268
    invoke-direct { p0, v11 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->dp(F)I
    move-result v1
    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I
  .line 269
    invoke-virtual { v6, v7, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 270
    new-instance v0, Landroid/widget/TextClock;
    invoke-direct { v0, p1 }, Landroid/widget/TextClock;-><init>(Landroid/content/Context;)V
  .line 271
    const-string v1, "EEE, MMM d"
    invoke-virtual { v0, v1 }, Landroid/widget/TextClock;->setFormat12Hour(Ljava/lang/CharSequence;)V
  .line 272
    const-string v1, "EEE, MMM d"
    invoke-virtual { v0, v1 }, Landroid/widget/TextClock;->setFormat24Hour(Ljava/lang/CharSequence;)V
  .line 273
    invoke-virtual { v0, v9 }, Landroid/widget/TextClock;->setTextSize(F)V
  .line 274
    invoke-virtual { v0, v4 }, Landroid/widget/TextClock;->setTextColor(I)V
  .line 275
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v1, v8, v8 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 276
    const/4 v2, 5
    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->gravity:I
  .line 277
    invoke-direct { p0, v11 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->dp(F)I
    move-result v2
    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I
  .line 278
    invoke-virtual { v6, v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 279
    invoke-direct { p0, p1, v9, v4 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->tv(Landroid/content/Context;FI)Landroid/widget/TextView;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->message:Landroid/widget/TextView;
  .line 280
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->message:Landroid/widget/TextView;
    const-string v1, "Draw pattern to unlock"
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 281
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v0, v8, v8 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 282
    const/4 v1, 5
    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->gravity:I
  .line 283
    invoke-direct { p0, v11 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->dp(F)I
    move-result v1
    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I
  .line 284
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->message:Landroid/widget/TextView;
    invoke-virtual { v6, v1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 285
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v1, 0
    const/high16 v2, 0x3f800000
    invoke-direct { v0, v4, v1, v2 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
  .line 286
    const/high16 v1, 0x41000000
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->dp(F)I
    move-result v1
    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I
    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I
  .line 287
    const/high16 v1, 0x40800000
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->dp(F)I
    move-result v1
    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I
  .line 288
    const-string v1, "ipt"
    invoke-direct { p0, p1, v1 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->pattern42(Landroid/content/Context;Ljava/lang/String;)Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
    move-result-object v1
    invoke-virtual { v6, v1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 289
    invoke-direct { p0, p1, v9, v4 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->tv(Landroid/content/Context;FI)Landroid/widget/TextView;
    move-result-object v0
  .line 290
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->carrier(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 291
    invoke-virtual { v0, v10 }, Landroid/widget/TextView;->setSingleLine(Z)V
  .line 292
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v1, v8, v8 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 293
    iput v10, v1, Landroid/widget/LinearLayout$LayoutParams;->gravity:I
  .line 294
    invoke-virtual { v6, v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 295
    new-instance v0, Landroid/widget/LinearLayout;
    invoke-direct { v0, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 296
    const/16 v1, 17
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 297
    invoke-direct { p0, p1, v4 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->emergency(Landroid/content/Context;I)Landroid/widget/Button;
    move-result-object v1
  .line 298
    invoke-virtual { v1, v9 }, Landroid/widget/Button;->setTextSize(F)V
  .line 299
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v3, 0
    const/high16 v5, 0x3f800000
    invoke-direct { v2, v3, v8, v5 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual { v0, v1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 300
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v1, v4, v8 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v6, v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 301
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v0, v4, v4 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { p0, v6, v0 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 302
    return-void
  :L1
  .line 261
    const-string v2, "h:mm"
    goto/16 :L0
.end method

.method private build51(Landroid/content/Context;)V
  .registers 12
  .prologue
    const v9, -1275068417
    const/high16 v8, 0x41600000
    const/4 v7, -2
    const/4 v6, 1
    const/4 v5, -1
  .line 350
    const/high16 v0, 0x9e000000
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->setBackgroundColor(I)V
  .line 351
    new-instance v0, Landroid/widget/LinearLayout;
    invoke-direct { v0, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 352
    invoke-virtual { v0, v6 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 353
    invoke-virtual { v0, v6 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 354
    invoke-direct { p0, p1, v8, v9 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->tv(Landroid/content/Context;FI)Landroid/widget/TextView;
    move-result-object v1
    iput-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->message:Landroid/widget/TextView;
  .line 355
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->message:Landroid/widget/TextView;
    const/16 v2, 17
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setGravity(I)V
  .line 356
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->message:Landroid/widget/TextView;
    const-string v2, "Draw your pattern to unlock"
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 357
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->message:Landroid/widget/TextView;
    invoke-virtual { v1, v6 }, Landroid/widget/TextView;->setSingleLine(Z)V
  .line 358
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->message:Landroid/widget/TextView;
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v2, v5, v7 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 359
    new-instance v1, Landroid/widget/FrameLayout;
    invoke-direct { v1, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 360
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v2, v5, v5, v6 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
  .line 361
    const/high16 v3, 0x41000000
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->dp(F)I
    move-result v3
    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I
    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I
  .line 362
    const/high16 v3, 0x40800000
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->dp(F)I
    move-result v3
    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I
  .line 363
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->pattern51(Landroid/content/Context;)Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;
    move-result-object v3
    invoke-virtual { v1, v3, v2 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 364
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v3, 0
    const/high16 v4, 0x3f800000
    invoke-direct { v2, v5, v3, v4 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual { v0, v1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 365
    invoke-direct { p0, p1, v9 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->emergency(Landroid/content/Context;I)Landroid/widget/Button;
    move-result-object v1
  .line 366
    invoke-virtual { v1, v6 }, Landroid/widget/Button;->setAllCaps(Z)V
  .line 367
    invoke-virtual { v1, v8 }, Landroid/widget/Button;->setTextSize(F)V
  .line 368
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v2, v7, v7 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 369
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v2
    iget v2, v2, Landroid/util/DisplayMetrics;->heightPixels:I
    int-to-float v2, v2
    const v3, 1058977874
    mul-float/2addr v2, v3
    float-to-int v2, v2
    const/16 v3, 80
    invoke-direct { v1, v5, v2, v3 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
  .line 370
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 371
    return-void
.end method

.method private buildKeyguard(Landroid/content/Context;Z)V
  .registers 16
  .prologue
    const/high16 v12, 0x3f800000
    const/4 v11, -2
    const/4 v10, 1
    const/4 v9, 0
    const/4 v8, -1
  .line 306
    invoke-static { p1 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v6
  .line 308
    if-eqz p2, :L2
  .line 309
    invoke-static { p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->init(Landroid/content/Context;)V
  .line 310
    invoke-static { p1 }, Lcom/techno/technoui/themes/common/lockscreen/K;->init(Landroid/content/Context;)V
  .line 311
    const-string v0, "keyguard_status_view"
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->layout(Ljava/lang/String;)I
    move-result v5
  .line 312
    const-string v0, "keyguard_message_area"
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->layout(Ljava/lang/String;)I
    move-result v4
  .line 313
    const-string v0, "keyguard_emergency_carrier_area"
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->layout(Ljava/lang/String;)I
    move-result v1
  .line 314
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v2, "i44_kg_bouncer_bg_white"
    const-string v3, "drawable"
    invoke-virtual { p1 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v7
    invoke-virtual { v0, v2, v3, v7 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    move v2, v0
    move v3, v1
  :L0
  .line 322
    new-instance v7, Landroid/widget/LinearLayout;
    invoke-direct { v7, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 323
    invoke-virtual { v7, v10 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 324
    invoke-virtual { v6, v5, v7, v9 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object v0
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v1, v8, v11 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v7, v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 325
    new-instance v5, Landroid/widget/LinearLayout;
    invoke-direct { v5, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 326
    invoke-virtual { v5, v10 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 327
    invoke-virtual { v5, v10 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 328
    invoke-virtual { v6, v4, v5, v9 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object v1
    move-object v0, v1
  .line 329
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->message:Landroid/widget/TextView;
  .line 330
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->message:Landroid/widget/TextView;
    const-string v4, "Draw pattern to unlock"
    invoke-virtual { v0, v4 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 331
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v0, v8, v11 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v5, v1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 332
    new-instance v0, Landroid/widget/FrameLayout;
    invoke-direct { v0, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 333
    if-eqz v2, :L1
  .line 334
    invoke-virtual { v0, v2 }, Landroid/widget/FrameLayout;->setBackgroundResource(I)V
  :L1
  .line 336
    const-string v1, "ipt"
    invoke-direct { p0, p1, v1 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->pattern42(Landroid/content/Context;Ljava/lang/String;)Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
    move-result-object v1
  .line 337
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v2, v8, v8, v10 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
  .line 338
    const/high16 v4, 0x41000000
    invoke-direct { p0, v4 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->dp(F)I
    move-result v4
    iput v4, v2, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I
    iput v4, v2, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I
  .line 339
    const/high16 v4, 0x40800000
    invoke-direct { p0, v4 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->dp(F)I
    move-result v4
    iput v4, v2, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I
  .line 340
    invoke-virtual { v0, v1, v2 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 341
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v1, v8, v9, v12 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual { v5, v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 342
    invoke-virtual { v6, v3, v5, v9 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object v0
  .line 343
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v1, v8, v11 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v5, v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 344
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v0, v8, v9, v12 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual { v7, v5, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 345
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v0, v8, v8 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { p0, v7, v0 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 346
    return-void
  :L2
  .line 316
    invoke-static { p1 }, Lcom/techno/technoui/themes/common/lockscreen/K;->init(Landroid/content/Context;)V
  .line 317
    const-string v0, "keyguard_status_view"
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/lockscreen/K;->layout(Ljava/lang/String;)I
    move-result v5
  .line 318
    const-string v0, "keyguard_message_area"
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/lockscreen/K;->layout(Ljava/lang/String;)I
    move-result v4
  .line 319
    const-string v0, "keyguard_emergency_carrier_area"
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/lockscreen/K;->layout(Ljava/lang/String;)I
    move-result v1
  .line 320
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v2, "i42_kg_bouncer_bg_white"
    const-string v3, "drawable"
    invoke-virtual { p1 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v7
    invoke-virtual { v0, v2, v3, v7 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    move v2, v0
    move v3, v1
    goto/16 :L0
.end method

.method private carrier(Landroid/content/Context;)Ljava/lang/String;
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .prologue
  .line 101
    const-string v0, "phone"
    invoke-virtual { p1, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/telephony/TelephonyManager;
    invoke-virtual { v0 }, Landroid/telephony/TelephonyManager;->getNetworkOperatorName()Ljava/lang/String;
    move-result-object v0
  .line 102
    if-nez v0, :L1
    const-string v0, ""
  :L1
  .line 104
    return-object v0
  :L2
  .line 103
    move-exception v0
  .line 104
    const-string v0, ""
    goto :L1
.end method

.method private clockText(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;
  .registers 8
  .prologue
  .line 242
    new-instance v0, Landroid/widget/TextClock;
    invoke-direct { v0, p1 }, Landroid/widget/TextClock;-><init>(Landroid/content/Context;)V
  .line 243
    invoke-virtual { v0, p2 }, Landroid/widget/TextClock;->setFormat12Hour(Ljava/lang/CharSequence;)V
  .line 244
    invoke-virtual { v0, p2 }, Landroid/widget/TextClock;->setFormat24Hour(Ljava/lang/CharSequence;)V
  .line 245
    invoke-virtual { v0, p3 }, Landroid/widget/TextClock;->setTextSize(F)V
  .line 246
    invoke-virtual { v0, p4 }, Landroid/widget/TextClock;->setTextColor(I)V
  .line 247
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/widget/TextClock;->setSingleLine(Z)V
  .line 248
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/widget/TextClock;->setIncludeFontPadding(Z)V
  .line 249
    if-eqz p5, :L0
  .line 250
    invoke-virtual { v0, p5 }, Landroid/widget/TextClock;->setTypeface(Landroid/graphics/Typeface;)V
  :L0
  .line 252
    return-object v0
.end method

.method private detected([I)V
  .registers 6
  .prologue
    const-wide/16 v2, 30000
  .line 432
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0, p1 }, Lcom/techno/technoui/themes/common/lockscreen/PatternStore;->check(Landroid/content/Context;[I)Z
    move-result v0
    if-eqz v0, :L1
  .line 433
    const/4 v0, 0
    sput v0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->failed:I
  .line 434
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->result:Lcom/techno/technoui/themes/common/lockscreen/PatternGate$Result;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate$Result;->onUnlocked()V
  :L0
  .line 455
    return-void
  :L1
  .line 437
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->pv42:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
    if-eqz v0, :L2
  .line 438
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->pv42:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
    sget-object v1, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;->Wrong:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->setDisplayMode(Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;)V
  :L2
  .line 440
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->pv51:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;
    if-eqz v0, :L3
  .line 441
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->pv51:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;
    sget-object v1, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$DisplayMode;->Wrong:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$DisplayMode;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->setDisplayMode(Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$DisplayMode;)V
  :L3
  .line 443
    array-length v0, p1
    const/4 v1, 4
    if-lt v0, v1, :L4
  .line 444
    sget v0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->failed:I
    add-int/lit8 v0, v0, 1
    sput v0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->failed:I
  :L4
  .line 446
    sget v0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->failed:I
    const/4 v1, 5
    if-lt v0, v1, :L5
  .line 447
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
    add-long/2addr v0, v2
    sput-wide v0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->lockoutUntil:J
  .line 448
    invoke-direct { p0, v2, v3 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->startLockout(J)V
    goto :L0
  :L5
  .line 450
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->message:Landroid/widget/TextView;
  .line 451
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->style:Ljava/lang/String;
    const-string v2, "android_40"
  .line 450
    invoke-virtual { v0, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L6
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->style:Ljava/lang/String;
    const-string v2, "android_41"
    invoke-virtual { v0, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L6
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->style:Ljava/lang/String;
    const-string v2, "android_32"
    invoke-virtual { v0, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L6
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->style:Ljava/lang/String;
    const-string v2, "android_1x"
    invoke-virtual { v0, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L6
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->style:Ljava/lang/String;
    const-string v2, "android_20"
  .line 451
    invoke-virtual { v0, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L6
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->style:Ljava/lang/String;
    const-string v2, "android_22"
    invoke-virtual { v0, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L6
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->style:Ljava/lang/String;
    const-string v2, "android_23"
    invoke-virtual { v0, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L8
  :L6
  .line 452
    const-string v0, "Sorry, try again"
  :L7
  .line 450
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 453
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->clear:Ljava/lang/Runnable;
    const-wide/16 v2, 2000
    invoke-virtual { p0, v0, v2, v3 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->postDelayed(Ljava/lang/Runnable;J)Z
    goto/16 :L0
  :L8
  .line 452
    const-string v0, "Wrong Pattern"
    goto :L7
.end method

.method private dp(F)I
  .registers 3
  .prologue
  .line 89
    iget v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->d:F
    mul-float/2addr v0, p1
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
    return v0
.end method

.method private emergency(Landroid/content/Context;I)Landroid/widget/Button;
  .registers 5
  .prologue
  .line 109
    new-instance v0, Landroid/widget/Button;
    invoke-direct { v0, p1 }, Landroid/widget/Button;-><init>(Landroid/content/Context;)V
  .line 110
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/widget/Button;->setBackgroundColor(I)V
  .line 111
    const-string v1, "Emergency call"
    invoke-virtual { v0, v1 }, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V
  .line 112
    invoke-virtual { v0, p2 }, Landroid/widget/Button;->setTextColor(I)V
  .line 113
    new-instance v1, Lcom/techno/technoui/themes/common/lockscreen/PatternGate$2;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate$2;-><init>(Lcom/techno/technoui/themes/common/lockscreen/PatternGate;)V
    invoke-virtual { v0, v1 }, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 124
    return-object v0
.end method

.method private font(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Typeface;
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 4
  :L0
  .prologue
  .line 235
    invoke-virtual { p1 }, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;
    move-result-object v0
    invoke-static { v0, p2 }, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;
  :L1
    move-result-object v0
  :L2
  .line 237
    return-object v0
  :L3
  .line 236
    move-exception v0
  .line 237
    const/4 v0, 0
    goto :L2
.end method

.method private pattern42(Landroid/content/Context;Ljava/lang/String;)Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
  .registers 5
  .prologue
  .line 128
    new-instance v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
    invoke-direct { v0, p1, p2 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;-><init>(Landroid/content/Context;Ljava/lang/String;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->pv42:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
  .line 129
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->pv42:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
    new-instance v1, Lcom/techno/technoui/themes/common/lockscreen/PatternGate$3;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate$3;-><init>(Lcom/techno/technoui/themes/common/lockscreen/PatternGate;)V
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->setOnPatternListener(Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$OnPatternListener;)V
  .line 141
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->pv42:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->setTactileFeedbackEnabled(Z)V
  .line 142
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->pv42:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
    return-object v0
.end method

.method private pattern51(Landroid/content/Context;)Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;
  .registers 4
  .prologue
  .line 146
    new-instance v0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;
    invoke-direct { v0, p1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->pv51:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;
  .line 147
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->pv51:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;
    new-instance v1, Lcom/techno/technoui/themes/common/lockscreen/PatternGate$4;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate$4;-><init>(Lcom/techno/technoui/themes/common/lockscreen/PatternGate;)V
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->setOnPatternListener(Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$OnPatternListener;)V
  .line 159
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->pv51:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->setTactileFeedbackEnabled(Z)V
  .line 160
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->pv51:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;
    return-object v0
.end method

.method private setPatternEnabled(Z)V
  .registers 3
  .prologue
  .line 393
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->pv42:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
    if-eqz v0, :L0
  .line 394
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->pv42:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->setEnabled(Z)V
  .line 395
    if-eqz p1, :L2
  .line 396
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->pv42:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->enableInput()V
  :L0
  .line 401
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->pv51:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;
    if-eqz v0, :L1
  .line 402
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->pv51:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->setEnabled(Z)V
  .line 403
    if-eqz p1, :L3
  .line 404
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->pv51:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->enableInput()V
  :L1
  .line 409
    return-void
  :L2
  .line 398
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->pv42:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->disableInput()V
    goto :L0
  :L3
  .line 406
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->pv51:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->disableInput()V
    goto :L1
.end method

.method private startLockout(J)V
  .registers 10
  .prologue
  .line 412
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->clear:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  .line 413
    const/4 v0, 0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->setPatternEnabled(Z)V
  .line 414
    new-instance v0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate$5;
    const-wide/16 v4, 1000
    move-object v1, p0
    move-wide v2, p1
    invoke-direct/range { v0 .. v5 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate$5;-><init>(Lcom/techno/technoui/themes/common/lockscreen/PatternGate;JJ)V
  .line 423
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate$5;->start()Landroid/os/CountDownTimer;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->timer:Landroid/os/CountDownTimer;
  .line 424
    return-void
.end method

.method private started()V
  .registers 3
  .prologue
  .line 427
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->clear:Ljava/lang/Runnable;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->removeCallbacks(Ljava/lang/Runnable;)Z
  .line 428
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->message:Landroid/widget/TextView;
    const-string v1, "Draw pattern to unlock"
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 429
    return-void
.end method

.method private tv(Landroid/content/Context;FI)Landroid/widget/TextView;
  .registers 5
  .prologue
  .line 93
    new-instance v0, Landroid/widget/TextView;
    invoke-direct { v0, p1 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 94
    invoke-virtual { v0, p2 }, Landroid/widget/TextView;->setTextSize(F)V
  .line 95
    invoke-virtual { v0, p3 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 96
    return-object v0
.end method

.method cancel()V
  .registers 2
  .prologue
  .line 458
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->result:Lcom/techno/technoui/themes/common/lockscreen/PatternGate$Result;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate$Result;->onCancelled()V
  .line 459
    return-void
.end method

.method protected onAttachedToWindow()V
  .registers 5
  .prologue
  .line 376
    invoke-super { p0 }, Landroid/widget/FrameLayout;->onAttachedToWindow()V
  .line 377
    sget-wide v0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->lockoutUntil:J
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v2
    sub-long/2addr v0, v2
  .line 378
    const-wide/16 v2, 0
    cmp-long v2, v0, v2
    if-lez v2, :L0
  .line 379
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->startLockout(J)V
  :L0
  .line 381
    return-void
.end method

.method protected onDetachedFromWindow()V
  .registers 2
  .prologue
  .line 385
    invoke-super { p0 }, Landroid/widget/FrameLayout;->onDetachedFromWindow()V
  .line 386
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->clear:Ljava/lang/Runnable;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->removeCallbacks(Ljava/lang/Runnable;)Z
  .line 387
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->timer:Landroid/os/CountDownTimer;
    if-eqz v0, :L0
  .line 388
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->timer:Landroid/os/CountDownTimer;
    invoke-virtual { v0 }, Landroid/os/CountDownTimer;->cancel()V
  :L0
  .line 390
    return-void
.end method
