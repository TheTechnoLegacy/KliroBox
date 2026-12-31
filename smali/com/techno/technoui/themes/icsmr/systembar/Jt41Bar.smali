.class public final Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;
.super Landroid/widget/FrameLayout;
.source "Jt41Bar.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Host;,
    Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Nav;,
    Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;,
    Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$TriggerTouch;
  }
.end annotation

.field private final area:Landroid/widget/LinearLayout;

.field private final back:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;

.field private dnd:Z

.field private final feedback:Landroid/widget/LinearLayout;

.field private final host:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Host;

.field private final icons:Landroid/widget/LinearLayout;

.field private iconsOff:Z

.field private final ime:Landroid/widget/ImageView;

.field private imeShown:Z

.field private last:[Landroid/service/notification/StatusBarNotification;

.field private layoutW:I

.field private final status:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status;

.field private final sv:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;

.field private final svc:Landroid/accessibilityservice/AccessibilityService;

.field private final trigger:Landroid/widget/LinearLayout;

.method constructor <init>(Landroid/accessibilityservice/AccessibilityService;Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Host;Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status;ZZ)V
  .registers 14
  .prologue
    const/4 v7, 1
    const/high16 v4, 0x41000000
    const/4 v6, -1
    const/4 v1, 0
    const/4 v5, -2
  .line 193
    invoke-direct { p0, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 42
    new-instance v0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;
    invoke-direct { v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->sv:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;
  .line 194
    iput-object p1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->svc:Landroid/accessibilityservice/AccessibilityService;
  .line 195
    iput-object p2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->host:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Host;
  .line 196
    iput-object p3, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->status:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status;
  .line 197
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->setClipChildren(Z)V
  .line 199
    new-instance v2, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Nav;
    invoke-direct { v2, p1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Nav;-><init>(Landroid/content/Context;)V
  .line 200
    const-string v0, "ic_sysbar_back"
    invoke-direct { p0, v2, v0, v7 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->key(Landroid/widget/LinearLayout;Ljava/lang/String;I)Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->back:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;
  .line 201
    const-string v0, "ic_sysbar_home"
    const/4 v3, 2
    invoke-direct { p0, v2, v0, v3 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->key(Landroid/widget/LinearLayout;Ljava/lang/String;I)Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;
  .line 202
    const-string v0, "ic_sysbar_recent"
    const/4 v3, 3
    invoke-direct { p0, v2, v0, v3 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->key(Landroid/widget/LinearLayout;Ljava/lang/String;I)Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;
  .line 203
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v3, 3
    invoke-direct { v0, v5, v6, v3 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
    invoke-virtual { p0, v2, v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 204
    if-eqz p4, :L2
    move v0, v1
  :L0
    invoke-virtual { v2, v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Nav;->setVisibility(I)V
  .line 206
    new-instance v0, Landroid/widget/LinearLayout;
    invoke-direct { v0, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->area:Landroid/widget/LinearLayout;
  .line 207
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->area:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v7 }, Landroid/widget/LinearLayout;->setClickable(Z)V
  .line 208
    new-instance v0, Landroid/widget/LinearLayout;
    invoke-direct { v0, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->feedback:Landroid/widget/LinearLayout;
  .line 209
    new-instance v0, Landroid/widget/ImageView;
    invoke-direct { v0, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->ime:Landroid/widget/ImageView;
  .line 210
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->ime:Landroid/widget/ImageView;
    sget-object v2, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v0, v2 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 211
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->ime:Landroid/widget/ImageView;
    const-string v2, "ic_sysbar_ime_default"
    invoke-static { p1, v2 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R;->d(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v2
    invoke-virtual { v0, v2 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 212
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->ime:Landroid/widget/ImageView;
    const/16 v2, 8
    invoke-virtual { v0, v2 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 213
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->ime:Landroid/widget/ImageView;
    new-instance v2, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$1;
    invoke-direct { v2, p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$1;-><init>(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;)V
    invoke-virtual { v0, v2 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 223
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v0, v5, v6 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 224
    invoke-static { p1, v4 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R;->dp(Landroid/content/Context;F)I
    move-result v2
    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I
  .line 225
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->feedback:Landroid/widget/LinearLayout;
    iget-object v3, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->ime:Landroid/widget/ImageView;
    invoke-virtual { v2, v3, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 226
    new-instance v0, Landroid/widget/LinearLayout;
    invoke-direct { v0, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->icons:Landroid/widget/LinearLayout;
  .line 227
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->icons:Landroid/widget/LinearLayout;
    const/16 v2, 16
    invoke-virtual { v0, v2 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 228
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->icons:Landroid/widget/LinearLayout;
    const v2, 1053609165
    invoke-virtual { v0, v2 }, Landroid/widget/LinearLayout;->setAlpha(F)V
  .line 229
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v0, v5, v6 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 230
    invoke-static { p1, v4 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R;->dp(Landroid/content/Context;F)I
    move-result v2
    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I
  .line 231
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->feedback:Landroid/widget/LinearLayout;
    iget-object v3, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->icons:Landroid/widget/LinearLayout;
    invoke-virtual { v2, v3, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 232
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->area:Landroid/widget/LinearLayout;
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->feedback:Landroid/widget/LinearLayout;
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v3, v5, v6 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v2, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 234
    new-instance v0, Landroid/widget/LinearLayout;
    invoke-direct { v0, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->trigger:Landroid/widget/LinearLayout;
  .line 235
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->trigger:Landroid/widget/LinearLayout;
    const/16 v2, 17
    invoke-virtual { v0, v2 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 236
    new-instance v0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R$Clock;
    invoke-direct { v0, p1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R$Clock;-><init>(Landroid/content/Context;)V
  .line 237
    const/high16 v2, 0x41f00000
    invoke-virtual { v0, v7, v2 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R$Clock;->setTextSize(IF)V
  .line 238
    const v2, -13388315
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R$Clock;->setTextColor(I)V
  .line 239
    const/16 v2, 19
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R$Clock;->setGravity(I)V
  .line 240
    const/high16 v2, 0x40c00000
    invoke-static { p1, v2 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R;->dp(Landroid/content/Context;F)I
    move-result v2
    invoke-virtual { v0, v2, v1, v1, v1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R$Clock;->setPadding(IIII)V
  .line 241
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v2, v5, v6 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 242
    invoke-static { p1, v4 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R;->dp(Landroid/content/Context;F)I
    move-result v3
    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I
  .line 243
    iget-object v3, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->trigger:Landroid/widget/LinearLayout;
    invoke-virtual { v3, v0, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 245
    new-instance v0, Landroid/widget/LinearLayout;
    invoke-direct { v0, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 246
    const/16 v2, 17
    invoke-virtual { v0, v2 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 248
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->sv:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;
    new-instance v3, Landroid/widget/ImageView;
    invoke-direct { v3, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v3, v2, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;->wifi:Landroid/widget/ImageView;
  .line 249
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->sv:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;
    iget-object v3, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->sv:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;
    iget-object v3, v3, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;->wifi:Landroid/widget/ImageView;
    iput-object v3, v2, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;->wifiGroup:Landroid/view/View;
  .line 250
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v2, v5, v5 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 251
    const/high16 v3, 0x40c00000
    invoke-static { p1, v3 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R;->dp(Landroid/content/Context;F)I
    move-result v3
    neg-int v3, v3
    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I
  .line 252
    iget-object v3, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->sv:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;
    iget-object v3, v3, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;->wifi:Landroid/widget/ImageView;
    invoke-virtual { v0, v3, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 253
    new-instance v2, Landroid/widget/FrameLayout;
    invoke-direct { v2, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 254
    iget-object v3, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->sv:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;
    new-instance v4, Landroid/widget/ImageView;
    invoke-direct { v4, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v4, v3, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;->mobile:Landroid/widget/ImageView;
  .line 255
    iget-object v3, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->sv:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;
    new-instance v4, Landroid/widget/ImageView;
    invoke-direct { v4, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v4, v3, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;->type:Landroid/widget/ImageView;
  .line 256
    iget-object v3, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->sv:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;
    iget-object v3, v3, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;->mobile:Landroid/widget/ImageView;
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v4, v5, v5 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v2, v3, v4 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 257
    iget-object v3, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->sv:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;
    iget-object v3, v3, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;->type:Landroid/widget/ImageView;
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v4, v5, v5 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v2, v3, v4 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 258
    iget-object v3, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->sv:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;
    iput-object v2, v3, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;->mobileGroup:Landroid/view/View;
  .line 259
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v3, v5, v5 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v2, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 260
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->sv:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;
    new-instance v3, Landroid/widget/ImageView;
    invoke-direct { v3, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v3, v2, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;->airplane:Landroid/widget/ImageView;
  .line 261
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->sv:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;
    iget-object v2, v2, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;->airplane:Landroid/widget/ImageView;
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v3, v5, v5 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v2, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 262
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->sv:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;
    new-instance v3, Landroid/widget/ImageView;
    invoke-direct { v3, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v3, v2, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;->bluetooth:Landroid/widget/ImageView;
  .line 263
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->sv:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;
    iget-object v2, v2, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;->bluetooth:Landroid/widget/ImageView;
    const/high16 v3, 0x40800000
    invoke-static { p1, v3 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R;->dp(Landroid/content/Context;F)I
    move-result v3
    invoke-virtual { v2, v3, v1, v1, v1 }, Landroid/widget/ImageView;->setPadding(IIII)V
  .line 264
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->sv:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;
    iget-object v2, v2, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;->bluetooth:Landroid/widget/ImageView;
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v3, v5, v5 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v2, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 265
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->sv:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;
    new-instance v3, Landroid/widget/ImageView;
    invoke-direct { v3, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v3, v2, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;->battery:Landroid/widget/ImageView;
  .line 266
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->sv:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;
    iget-object v2, v2, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;->battery:Landroid/widget/ImageView;
    const/high16 v3, 0x40800000
    invoke-static { p1, v3 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R;->dp(Landroid/content/Context;F)I
    move-result v3
    invoke-virtual { v2, v3, v1, v1, v1 }, Landroid/widget/ImageView;->setPadding(IIII)V
  .line 267
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->sv:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;
    iget-object v2, v2, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;->battery:Landroid/widget/ImageView;
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v3, v5, v5 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v2, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 268
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v2, v5, v6 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 269
    const/high16 v3, 0x41800000
    invoke-static { p1, v3 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R;->dp(Landroid/content/Context;F)I
    move-result v3
    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I
  .line 270
    iget-object v3, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->trigger:Landroid/widget/LinearLayout;
    invoke-virtual { v3, v0, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 271
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->area:Landroid/widget/LinearLayout;
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->trigger:Landroid/widget/LinearLayout;
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v3, v5, v6 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v2, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 273
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v2, 5
    invoke-direct { v0, v5, v6, v2 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
  .line 274
    const/high16 v2, 0x3f800000
    invoke-static { p1, v2 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R;->dp(Landroid/content/Context;F)I
    move-result v2
    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I
  .line 275
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->area:Landroid/widget/LinearLayout;
    invoke-virtual { p0, v2, v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 276
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->area:Landroid/widget/LinearLayout;
    if-eqz p5, :L3
  :L1
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 277
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->area:Landroid/widget/LinearLayout;
    new-instance v1, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$TriggerTouch;
    const/4 v2, 0
    invoke-direct { v1, p0, v2 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$TriggerTouch;-><init>(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$1;)V
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V
  .line 278
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->status:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status;
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->sv:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status;->bind(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;)Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;
  .line 279
    return-void
  :L2
  .line 204
    const/16 v0, 8
    goto/16 :L0
  :L3
  .line 276
    const/16 v1, 8
    goto :L1
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;)Landroid/accessibilityservice/AccessibilityService;
  .registers 2
  .prologue
  .line 32
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->svc:Landroid/accessibilityservice/AccessibilityService;
    return-object v0
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;)Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Host;
  .registers 2
  .prologue
  .line 32
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->host:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Host;
    return-object v0
.end method

.method static synthetic access$300(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;)Landroid/widget/LinearLayout;
  .registers 2
  .prologue
  .line 32
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->area:Landroid/widget/LinearLayout;
    return-object v0
.end method

.method private addIcon(Landroid/graphics/drawable/Drawable;)V
  .registers 8
  .prologue
    const/4 v4, 0
    const/high16 v5, 0x42400000
    const/high16 v3, 0x41400000
  .line 459
    new-instance v0, Landroid/widget/ImageView;
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v0, v1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
  .line 460
    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 461
    invoke-virtual { v0, p1 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 462
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v1, v3 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R;->dp(Landroid/content/Context;F)I
    move-result v1
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v2, v3 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R;->dp(Landroid/content/Context;F)I
    move-result v2
    invoke-virtual { v0, v1, v4, v2, v4 }, Landroid/widget/ImageView;->setPadding(IIII)V
  .line 463
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->icons:Landroid/widget/LinearLayout;
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    iget-object v3, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v3, v5 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R;->dp(Landroid/content/Context;F)I
    move-result v3
    iget-object v4, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v4, v5 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R;->dp(Landroid/content/Context;F)I
    move-result v4
    invoke-direct { v2, v3, v4 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v0, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 464
    return-void
.end method

.method static height(Landroid/content/Context;)I
  .registers 2
  .prologue
  .line 375
    const/4 v0, 0
    invoke-static { p0, v0 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->navBarThicknessPx(Landroid/content/Context;Z)I
    move-result v0
    return v0
.end method

.method private key(Landroid/widget/LinearLayout;Ljava/lang/String;I)Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;
  .registers 8
  .prologue
  .line 282
    new-instance v0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v0, v1, p2 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;-><init>(Landroid/content/Context;Ljava/lang/String;)V
  .line 283
    new-instance v1, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$2;
    invoke-direct { v1, p0, p3 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$2;-><init>(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;I)V
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 292
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->svc:Landroid/accessibilityservice/AccessibilityService;
    const/high16 v3, 0x42a00000
    invoke-static { v2, v3 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R;->dp(Landroid/content/Context;F)I
    move-result v2
    const/4 v3, -1
    invoke-direct { v1, v2, v3 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { p1, v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 293
    return-object v0
.end method

.method private maxIcons()I
  .registers 5
  .prologue
    const/4 v3, 1
  .line 410
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v0 }, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I
    int-to-float v0, v0
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v1 }, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v1
    iget v1, v1, Landroid/util/DisplayMetrics;->density:F
    div-float/2addr v0, v1
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->scale()F
    move-result v1
    div-float/2addr v0, v1
  .line 411
    const/4 v1, 5
    const/high16 v2, 0x43700000
    sub-float/2addr v0, v2
    const/high16 v2, 0x435c0000
    sub-float/2addr v0, v2
    const/high16 v2, 0x42400000
    div-float/2addr v0, v2
    float-to-int v0, v0
    invoke-static { v1, v0 }, Ljava/lang/Math;->min(II)I
    move-result v0
    invoke-static { v3, v0 }, Ljava/lang/Math;->max(II)I
    move-result v0
  .line 412
    iget-boolean v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->imeShown:Z
    if-eqz v1, :L0
    add-int/lit8 v0, v0, -1
    invoke-static { v3, v0 }, Ljava/lang/Math;->max(II)I
    move-result v0
  :L0
    return v0
.end method

.method private scale()F
  .registers 4
  .prologue
  .line 379
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->height(Landroid/content/Context;)I
    move-result v0
    int-to-float v0, v0
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->svc:Landroid/accessibilityservice/AccessibilityService;
    const/high16 v2, 0x42400000
    invoke-static { v1, v2 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R;->dp(Landroid/content/Context;F)I
    move-result v1
    int-to-float v1, v1
    div-float/2addr v0, v1
    return v0
.end method

.method static smallIcon(Landroid/content/Context;Landroid/service/notification/StatusBarNotification;)Landroid/graphics/drawable/Drawable;
  .catch Ljava/lang/Throwable; { :L0 .. :L4 } :L5
  .registers 5
  :L0
  .prologue
  .line 446
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;
    move-result-object v0
    const/4 v1, 2
    invoke-virtual { p0, v0, v1 }, Landroid/content/Context;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;
    move-result-object v0
  .line 447
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v1
  .line 448
    invoke-virtual { v1 }, Landroid/app/Notification;->getSmallIcon()Landroid/graphics/drawable/Icon;
    move-result-object v2
    if-eqz v2, :L3
    invoke-virtual { v1 }, Landroid/app/Notification;->getSmallIcon()Landroid/graphics/drawable/Icon;
    move-result-object v2
    invoke-virtual { v2, v0 }, Landroid/graphics/drawable/Icon;->loadDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
  :L1
  .line 449
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object v0
  .line 450
    iget v1, v1, Landroid/app/Notification;->iconLevel:I
    invoke-virtual { v0, v1 }, Landroid/graphics/drawable/Drawable;->setLevel(I)Z
  .line 451
    const/4 v1, -1
    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;
    invoke-virtual { v0, v1, v2 }, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V
  :L2
  .line 454
    return-object v0
  :L3
  .line 448
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    iget v2, v1, Landroid/app/Notification;->icon:I
    invoke-virtual { v0, v2 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
  :L4
    move-result-object v0
    goto :L1
  :L5
  .line 453
    move-exception v0
  .line 454
    const/4 v0, 0
    goto :L2
.end method

.method destroy()V
  .registers 3
  .prologue
  .line 467
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->status:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status;
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->sv:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status;->unbind(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;)V
  .line 468
    return-void
.end method

.method protected onLayout(ZIIII)V
  .registers 12
  .prologue
    const/4 v2, 0
  .line 396
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->svc:Landroid/accessibilityservice/AccessibilityService;
    const/high16 v1, 0x42400000
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R;->dp(Landroid/content/Context;F)I
    move-result v5
  .line 397
    iget v4, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->layoutW:I
    move-object v0, p0
    move v1, p1
    move v3, v2
    invoke-super/range { v0 .. v5 }, Landroid/widget/FrameLayout;->onLayout(ZIIII)V
  .line 398
    sub-int v0, p5, p3
    int-to-float v0, v0
    int-to-float v1, v5
    div-float/2addr v0, v1
  :L0
  .line 399
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->getChildCount()I
    move-result v1
    if-ge v2, v1, :L1
  .line 400
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->getChildAt(I)Landroid/view/View;
    move-result-object v1
  .line 401
    invoke-virtual { v1 }, Landroid/view/View;->getLeft()I
    move-result v3
    neg-int v3, v3
    int-to-float v3, v3
    invoke-virtual { v1, v3 }, Landroid/view/View;->setPivotX(F)V
  .line 402
    invoke-virtual { v1 }, Landroid/view/View;->getTop()I
    move-result v3
    neg-int v3, v3
    int-to-float v3, v3
    invoke-virtual { v1, v3 }, Landroid/view/View;->setPivotY(F)V
  .line 403
    invoke-virtual { v1, v0 }, Landroid/view/View;->setScaleX(F)V
  .line 404
    invoke-virtual { v1, v0 }, Landroid/view/View;->setScaleY(F)V
  .line 399
    add-int/lit8 v2, v2, 1
    goto :L0
  :L1
  .line 406
    return-void
.end method

.method protected onMeasure(II)V
  .registers 9
  .prologue
    const/high16 v5, 0x40000000
  .line 387
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v0
    invoke-static { p2 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v1
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->svc:Landroid/accessibilityservice/AccessibilityService;
    const/high16 v3, 0x42400000
    invoke-static { v2, v3 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R;->dp(Landroid/content/Context;F)I
    move-result v2
  .line 388
    int-to-float v3, v0
    int-to-float v4, v2
    mul-float/2addr v3, v4
    int-to-float v4, v1
    div-float/2addr v3, v4
    invoke-static { v3 }, Ljava/lang/Math;->round(F)I
    move-result v3
    iput v3, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->layoutW:I
  .line 389
    iget v3, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->layoutW:I
    invoke-static { v3, v5 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v3
  .line 390
    invoke-static { v2, v5 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v2
  .line 389
    invoke-super { p0, v3, v2 }, Landroid/widget/FrameLayout;->onMeasure(II)V
  .line 391
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->setMeasuredDimension(II)V
  .line 392
    return-void
.end method

.method setImeVisible(Z)V
  .registers 5
  .prologue
  .line 356
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->imeShown:Z
    if-ne p1, v0, :L1
  :L0
  .line 363
    return-void
  :L1
  .line 359
    iput-boolean p1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->imeShown:Z
  .line 360
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->back:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->svc:Landroid/accessibilityservice/AccessibilityService;
    if-eqz p1, :L4
    const-string v0, "ic_sysbar_back_ime"
  :L2
    invoke-static { v2, v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R;->d(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 361
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->ime:Landroid/widget/ImageView;
    if-eqz p1, :L5
    const/4 v0, 0
  :L3
    invoke-virtual { v1, v0 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 362
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->last:[Landroid/service/notification/StatusBarNotification;
    iget-boolean v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->dnd:Z
    iget-boolean v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->iconsOff:Z
    invoke-virtual { p0, v0, v1, v2 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->setNotifications([Landroid/service/notification/StatusBarNotification;ZZ)V
    goto :L0
  :L4
  .line 360
    const-string v0, "ic_sysbar_back"
    goto :L2
  :L5
  .line 361
    const/16 v0, 8
    goto :L3
.end method

.method setNotifications([Landroid/service/notification/StatusBarNotification;ZZ)V
  .registers 8
  .prologue
  .line 417
    iput-object p1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->last:[Landroid/service/notification/StatusBarNotification;
  .line 418
    iput-boolean p2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->dnd:Z
  .line 419
    iput-boolean p3, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->iconsOff:Z
  .line 420
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->icons:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->removeAllViews()V
  .line 421
    if-eqz p3, :L1
  :L0
  .line 442
    return-void
  :L1
  .line 424
    if-eqz p2, :L2
  .line 425
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->svc:Landroid/accessibilityservice/AccessibilityService;
    const-string v1, "ic_notification_dnd"
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R;->d(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->addIcon(Landroid/graphics/drawable/Drawable;)V
    goto :L0
  :L2
  .line 428
    if-eqz p1, :L0
  .line 431
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->maxIcons()I
    move-result v1
  .line 432
    array-length v0, p1
    add-int/lit8 v0, v0, -1
  :L3
    if-ltz v0, :L0
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->icons:Landroid/widget/LinearLayout;
    invoke-virtual { v2 }, Landroid/widget/LinearLayout;->getChildCount()I
    move-result v2
    if-ge v2, v1, :L0
  .line 433
    aget-object v2, p1, v0
    invoke-virtual { v2 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v2
  .line 434
    iget v2, v2, Landroid/app/Notification;->priority:I
    const/4 v3, -2
    if-gt v2, v3, :L5
  :L4
  .line 432
    add-int/lit8 v0, v0, -1
    goto :L3
  :L5
  .line 437
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->svc:Landroid/accessibilityservice/AccessibilityService;
    aget-object v3, p1, v0
    invoke-static { v2, v3 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->smallIcon(Landroid/content/Context;Landroid/service/notification/StatusBarNotification;)Landroid/graphics/drawable/Drawable;
    move-result-object v2
  .line 438
    if-eqz v2, :L4
  .line 439
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->addIcon(Landroid/graphics/drawable/Drawable;)V
    goto :L4
.end method

.method setTickerShowing(Z)V
  .registers 4
  .prologue
  .line 366
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->feedback:Landroid/widget/LinearLayout;
    if-eqz p1, :L1
    const/16 v0, 8
  :L0
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 367
    return-void
  :L1
  .line 366
    const/4 v0, 0
    goto :L0
.end method

.method setTriggerVisible(Z)V
  .registers 4
  .prologue
  .line 370
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->area:Landroid/widget/LinearLayout;
    if-eqz p1, :L1
    const/high16 v0, 0x3f800000
  :L0
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->setAlpha(F)V
  .line 371
    return-void
  :L1
  .line 370
    const/4 v0, 0
    goto :L0
.end method
