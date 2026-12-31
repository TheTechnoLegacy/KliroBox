.class public Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;
.super Landroid/widget/LinearLayout;
.source "L51Signal.java"

.field final airSpacer:Landroid/view/View;

.field final airplane:Landroid/widget/ImageView;

.field airplaneOn:Z

.field dataConnected:Z

.field final endPad:I

.field inService:Z

.field final mobile:Landroid/widget/ImageView;

.field mobileActive:Z

.field final mobileCombo:Landroid/widget/FrameLayout;

.field mobileLevel:I

.field netType:I

.field noSim:Z

.field final noSims:Landroid/widget/ImageView;

.field final psl:Landroid/telephony/PhoneStateListener;

.field registered:Z

.field final rx:Landroid/content/BroadcastReceiver;

.field tm:Landroid/telephony/TelephonyManager;

.field final type:Landroid/widget/ImageView;

.field final wifi:Landroid/widget/ImageView;

.field wifiConnected:Z

.field wifiEnabled:Z

.field wifiLevel:I

.field final wifiSpacer:Landroid/view/View;

.method public constructor <init>(Landroid/content/Context;)V
  .registers 7
  .prologue
    const/4 v4, -2
  .line 39
    invoke-direct { p0, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 33
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->inService:Z
  .line 67
    new-instance v0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal$1;-><init>(Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->rx:Landroid/content/BroadcastReceiver;
  .line 74
    new-instance v0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal$2;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal$2;-><init>(Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->psl:Landroid/telephony/PhoneStateListener;
  .line 40
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->setOrientation(I)V
  .line 41
    const/16 v0, 16
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->setGravity(I)V
  .line 42
    const/high16 v0, 0x40e00000
    invoke-static { p1, v0 }, Lcom/techno/technoui/themes/lollipop/L51Res;->dp(Landroid/content/Context;F)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->endPad:I
  .line 43
    new-instance v0, Landroid/widget/ImageView;
    invoke-direct { v0, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->wifi:Landroid/widget/ImageView;
  .line 44
    new-instance v0, Landroid/widget/FrameLayout;
    invoke-direct { v0, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 45
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->wifi:Landroid/widget/ImageView;
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v2, v4, v4 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v1, v2 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 46
    new-instance v1, Landroid/view/View;
    invoke-direct { v1, p1 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->wifiSpacer:Landroid/view/View;
  .line 47
    new-instance v1, Landroid/widget/ImageView;
    invoke-direct { v1, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->mobile:Landroid/widget/ImageView;
  .line 48
    new-instance v1, Landroid/widget/ImageView;
    invoke-direct { v1, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->type:Landroid/widget/ImageView;
  .line 49
    new-instance v1, Landroid/widget/FrameLayout;
    invoke-direct { v1, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->mobileCombo:Landroid/widget/FrameLayout;
  .line 50
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->mobileCombo:Landroid/widget/FrameLayout;
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->mobile:Landroid/widget/ImageView;
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v3, v4, v4 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v2, v3 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 51
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->mobileCombo:Landroid/widget/FrameLayout;
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->type:Landroid/widget/ImageView;
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v3, v4, v4 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v2, v3 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 52
    new-instance v1, Landroid/widget/ImageView;
    invoke-direct { v1, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->noSims:Landroid/widget/ImageView;
  .line 53
    new-instance v1, Landroid/view/View;
    invoke-direct { v1, p1 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->airSpacer:Landroid/view/View;
  .line 54
    new-instance v1, Landroid/widget/ImageView;
    invoke-direct { v1, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->airplane:Landroid/widget/ImageView;
  .line 55
    const/high16 v1, 0x40800000
    invoke-static { p1, v1 }, Lcom/techno/technoui/themes/lollipop/L51Res;->dp(Landroid/content/Context;F)I
    move-result v1
  .line 56
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v2, v4, v4 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { p0, v0, v2 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 57
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->wifiSpacer:Landroid/view/View;
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v2, v1, v1 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { p0, v0, v2 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 58
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->mobileCombo:Landroid/widget/FrameLayout;
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v2, v4, v4 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { p0, v0, v2 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 59
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->noSims:Landroid/widget/ImageView;
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v2, v4, v4 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { p0, v0, v2 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 60
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->airSpacer:Landroid/view/View;
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v2, v1, v1 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { p0, v0, v2 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 61
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->airplane:Landroid/widget/ImageView;
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v1, v4, v4 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 62
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->noSims:Landroid/widget/ImageView;
    const-string v1, "stat_sys_no_sims"
    invoke-static { p1, v1 }, Lcom/techno/technoui/themes/lollipop/L51Res;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 63
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->airplane:Landroid/widget/ImageView;
    const-string v1, "stat_sys_airplane_mode"
    invoke-static { p1, v1 }, Lcom/techno/technoui/themes/lollipop/L51Res;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 64
    const-string v0, "phone"
    invoke-virtual { p1, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/telephony/TelephonyManager;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->tm:Landroid/telephony/TelephonyManager;
  .line 65
    return-void
.end method

.method static typeIcon(I)I
  .registers 2
  .prologue
  .line 136
    const/4 v0, 0
    return v0
.end method

.method apply()V
  .registers 11
  .prologue
    const/4 v3, 1
    const/16 v2, 8
    const/4 v1, 0
  .line 200
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->getContext()Landroid/content/Context;
    move-result-object v6
  .line 201
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->wifiEnabled:Z
    if-eqz v0, :L0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->airplaneOn:Z
    if-eqz v0, :L1
  :L0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->wifiConnected:Z
    if-eqz v0, :L23
  :L1
    move v5, v3
  :L2
  .line 202
    if-eqz v5, :L5
  .line 203
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->wifiConnected:Z
    if-eqz v0, :L24
  .line 204
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "stat_sys_wifi_signal_"
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v4, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->wifiLevel:I
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-boolean v4, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->mobileActive:Z
    if-eqz v4, :L3
  :L3
    const-string v4, "_fully"
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L4
  .line 206
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->wifi:Landroid/widget/ImageView;
    invoke-static { v6, v0 }, Lcom/techno/technoui/themes/lollipop/L51Res;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v4, v0 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  :L5
  .line 208
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->wifi:Landroid/widget/ImageView;
    if-eqz v5, :L25
    move v0, v1
  :L6
    invoke-virtual { v4, v0 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 209
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->airplaneOn:Z
    if-nez v0, :L26
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->noSim:Z
    if-nez v0, :L26
    move v4, v3
  :L7
  .line 210
    if-eqz v4, :L13
  .line 211
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->inService:Z
    if-nez v0, :L27
  .line 212
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->mobile:Landroid/widget/ImageView;
    const-string v7, "stat_sys_signal_null"
    invoke-static { v6, v7 }, Lcom/techno/technoui/themes/lollipop/L51Res;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v7
    invoke-virtual { v0, v7 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  :L8
  .line 216
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->wifiConnected:Z
    if-eqz v0, :L30
    invoke-static { v6 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v7, "data_icon_wifi"
    invoke-interface { v0, v7, v1 }, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    if-eqz v0, :L30
    move v0, v3
  :L9
  .line 217
    iget-boolean v7, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->dataConnected:Z
    if-eqz v7, :L10
    iget-boolean v7, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->mobileActive:Z
    if-nez v7, :L11
  :L10
    if-eqz v0, :L31
  :L11
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->inService:Z
    if-eqz v0, :L31
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->dataIcon()Ljava/lang/String;
    move-result-object v0
  :L12
  .line 218
    if-eqz v0, :L32
  .line 219
    iget-object v7, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->type:Landroid/widget/ImageView;
    new-instance v8, Ljava/lang/StringBuilder;
    invoke-direct { v8 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v9, "stat_sys_data_fully_connected_"
    invoke-virtual { v8, v9 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v8
    invoke-virtual { v8, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v6, v0 }, Lcom/techno/technoui/themes/lollipop/L51Res;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v7, v0 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 220
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->type:Landroid/widget/ImageView;
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setVisibility(I)V
  :L13
  .line 225
    iget-object v7, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->mobileCombo:Landroid/widget/FrameLayout;
    if-eqz v4, :L33
    move v0, v1
  :L14
    invoke-virtual { v7, v0 }, Landroid/widget/FrameLayout;->setVisibility(I)V
  .line 226
    iget-object v7, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->noSims:Landroid/widget/ImageView;
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->noSim:Z
    if-eqz v0, :L34
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->airplaneOn:Z
    if-nez v0, :L34
    move v0, v1
  :L15
    invoke-virtual { v7, v0 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 227
    iget-object v7, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->airplane:Landroid/widget/ImageView;
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->airplaneOn:Z
    if-eqz v0, :L35
    move v0, v1
  :L16
    invoke-virtual { v7, v0 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 228
    iget-object v7, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->airSpacer:Landroid/view/View;
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->airplaneOn:Z
    if-eqz v0, :L36
    if-eqz v5, :L36
    move v0, v1
  :L17
    invoke-virtual { v7, v0 }, Landroid/view/View;->setVisibility(I)V
  .line 229
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->wifiSpacer:Landroid/view/View;
    if-eqz v4, :L18
    iget-object v7, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->type:Landroid/widget/ImageView;
    invoke-virtual { v7 }, Landroid/widget/ImageView;->getVisibility()I
    move-result v7
    if-eqz v7, :L19
  :L18
    iget-boolean v7, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->noSim:Z
    if-eqz v7, :L20
    iget-boolean v7, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->airplaneOn:Z
    if-nez v7, :L20
  :L19
    if-eqz v5, :L20
    move v2, v1
  :L20
    invoke-virtual { v0, v2 }, Landroid/view/View;->setVisibility(I)V
  .line 231
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->noSim:Z
    if-nez v0, :L21
    if-nez v5, :L21
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->airplaneOn:Z
    if-nez v0, :L21
    if-eqz v4, :L37
  :L21
  .line 232
    if-eqz v3, :L38
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->endPad:I
  :L22
    invoke-virtual { p0, v1, v1, v0, v1 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->setPaddingRelative(IIII)V
  .line 233
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->mobile:Landroid/widget/ImageView;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->type:Landroid/widget/ImageView;
    invoke-static { v6, v0, v1 }, Lcom/techno/technoui/themes/common/statusbar/ColorInd;->apply(Landroid/content/Context;Landroid/widget/ImageView;Landroid/widget/ImageView;)V
  .line 234
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->wifi:Landroid/widget/ImageView;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->airplane:Landroid/widget/ImageView;
    invoke-static { v6, v0, v1 }, Lcom/techno/technoui/themes/common/statusbar/ColorInd;->apply(Landroid/content/Context;Landroid/widget/ImageView;Landroid/widget/ImageView;)V
  .line 235
    return-void
  :L23
    move v5, v1
  .line 201
    goto/16 :L2
  :L24
  .line 205
    const-string v0, "stat_sys_wifi_signal_null"
    goto/16 :L4
  :L25
    move v0, v2
  .line 208
    goto/16 :L6
  :L26
    move v4, v1
  .line 209
    goto/16 :L7
  :L27
  .line 214
    iget-object v7, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->mobile:Landroid/widget/ImageView;
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v8, "stat_sys_signal_"
    invoke-virtual { v0, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v8, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->mobileLevel:I
    invoke-virtual { v0, v8 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v8
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->mobileActive:Z
    if-eqz v0, :L29
    const-string v0, "_fully"
  :L28
    invoke-virtual { v8, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v6, v0 }, Lcom/techno/technoui/themes/lollipop/L51Res;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v7, v0 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    goto/16 :L8
  :L29
    const-string v0, ""
    goto :L28
  :L30
    move v0, v1
  .line 216
    goto/16 :L9
  :L31
  .line 217
    const/4 v0, 0
    goto/16 :L12
  :L32
  .line 222
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->type:Landroid/widget/ImageView;
    invoke-virtual { v0, v2 }, Landroid/widget/ImageView;->setVisibility(I)V
    goto/16 :L13
  :L33
    move v0, v2
  .line 225
    goto/16 :L14
  :L34
    move v0, v2
  .line 226
    goto/16 :L15
  :L35
    move v0, v2
  .line 227
    goto/16 :L16
  :L36
    move v0, v2
  .line 228
    goto/16 :L17
  :L37
    move v3, v1
  .line 231
    goto :L21
  :L38
  .line 232
    const/high16 v0, 0x40400000
    invoke-static { v6, v0 }, Lcom/techno/technoui/themes/lollipop/L51Res;->dp(Landroid/content/Context;F)I
    move-result v0
    goto :L22
.end method

.method dataIcon()Ljava/lang/String;
  .registers 4
  .prologue
  .line 166
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "mock_signal"
    const-string v2, "default"
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 167
    const-string v1, "hplus"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L1
  .line 168
    const-string v0, "h"
  :L0
  .line 195
    return-object v0
  :L1
  .line 170
    const-string v1, "1x"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L0
    const-string v1, "g"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L0
    const-string v1, "e"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L0
    const-string v1, "3g"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L0
    const-string v1, "h"
  .line 171
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L0
    const-string v1, "4g"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L0
  .line 174
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->netType:I
    packed-switch v0, :L8
  :L2
  .line 195
    const/4 v0, 0
    goto :L0
  :L3
  .line 176
    const-string v0, "g"
    goto :L0
  :L4
  .line 178
    const-string v0, "e"
    goto :L0
  :L5
  .line 181
    const-string v0, "1x"
    goto :L0
  :L6
  .line 191
    const-string v0, "3g"
    goto :L0
  :L7
  .line 193
    const-string v0, "lte"
    goto :L0
  .line 174
  :L8
  .packed-switch 1
    :L3
    :L4
    :L6
    :L5
    :L6
    :L6
    :L5
    :L6
    :L6
    :L6
    :L2
    :L6
    :L7
    :L6
    :L6
  .end packed-switch
.end method

.method protected onAttachedToWindow()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 4
  .prologue
  .line 104
    invoke-super { p0 }, Landroid/widget/LinearLayout;->onAttachedToWindow()V
  .line 105
    new-instance v0, Landroid/content/IntentFilter;
    invoke-direct { v0 }, Landroid/content/IntentFilter;-><init>()V
  .line 106
    const-string v1, "android.intent.action.AIRPLANE_MODE"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 107
    const-string v1, "android.net.wifi.STATE_CHANGE"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 108
    const-string v1, "android.net.wifi.WIFI_STATE_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 109
    const-string v1, "android.net.wifi.RSSI_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 110
    const-string v1, "android.net.conn.CONNECTIVITY_CHANGE"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 111
    const-string v1, "android.intent.action.SIM_STATE_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 112
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->getContext()Landroid/content/Context;
    move-result-object v1
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->rx:Landroid/content/BroadcastReceiver;
    invoke-virtual { v1, v2, v0 }, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
  :L0
  .line 114
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->tm:Landroid/telephony/TelephonyManager;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->psl:Landroid/telephony/PhoneStateListener;
    const/16 v2, 321
    invoke-virtual { v0, v1, v2 }, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V
  :L1
  .line 119
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->registered:Z
  .line 120
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->refresh()V
  .line 121
    return-void
  :L2
  .line 116
    move-exception v0
    goto :L1
.end method

.method protected onDetachedFromWindow()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 5
  .prologue
    const/4 v3, 0
  .line 125
    invoke-super { p0 }, Landroid/widget/LinearLayout;->onDetachedFromWindow()V
  :L0
  .line 127
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->getContext()Landroid/content/Context;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->rx:Landroid/content/BroadcastReceiver;
    invoke-virtual { v0, v1 }, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
  .line 128
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->tm:Landroid/telephony/TelephonyManager;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->psl:Landroid/telephony/PhoneStateListener;
    const/4 v2, 0
    invoke-virtual { v0, v1, v2 }, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V
  :L1
  .line 132
    iput-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->registered:Z
  .line 133
    return-void
  :L2
  .line 129
    move-exception v0
    goto :L1
.end method

.method refresh()V
  .catch Ljava/lang/Throwable; { :L0 .. :L6 } :L11
  .registers 7
  .prologue
    const/4 v3, 0
    const/4 v2, 1
  .line 140
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->getContext()Landroid/content/Context;
    move-result-object v1
  :L0
  .line 142
    invoke-virtual { v1 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    const-string v4, "airplane_mode_on"
    const/4 v5, 0
    invoke-static { v0, v4, v5 }, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
    move-result v0
    if-eqz v0, :L7
    move v0, v2
  :L1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->airplaneOn:Z
  .line 143
    invoke-virtual { v1 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object v0
    const-string v4, "wifi"
    invoke-virtual { v0, v4 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/net/wifi/WifiManager;
  .line 144
    invoke-virtual { v0 }, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z
    move-result v4
    iput-boolean v4, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->wifiEnabled:Z
  .line 145
    const-string v4, "connectivity"
    invoke-virtual { v1, v4 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/net/ConnectivityManager;
  .line 146
    const/4 v4, 1
    invoke-virtual { v1, v4 }, Landroid/net/ConnectivityManager;->getNetworkInfo(I)Landroid/net/NetworkInfo;
    move-result-object v4
  .line 147
    if-eqz v4, :L8
    invoke-virtual { v4 }, Landroid/net/NetworkInfo;->isConnected()Z
    move-result v4
    if-eqz v4, :L8
    move v4, v2
  :L2
    iput-boolean v4, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->wifiConnected:Z
  .line 148
    invoke-virtual { v1 }, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;
    move-result-object v1
  .line 149
    if-eqz v1, :L9
    invoke-virtual { v1 }, Landroid/net/NetworkInfo;->isConnected()Z
    move-result v4
    if-eqz v4, :L9
    invoke-virtual { v1 }, Landroid/net/NetworkInfo;->getType()I
    move-result v1
    if-nez v1, :L9
    move v1, v2
  :L3
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->mobileActive:Z
  .line 150
    iget-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->wifiConnected:Z
    if-eqz v1, :L4
  .line 151
    invoke-virtual { v0 }, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;
    move-result-object v0
  .line 152
    invoke-virtual { v0 }, Landroid/net/wifi/WifiInfo;->getRssi()I
    move-result v0
    const/4 v1, 5
    invoke-static { v0, v1 }, Landroid/net/wifi/WifiManager;->calculateSignalLevel(II)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->wifiLevel:I
  :L4
  .line 154
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->tm:Landroid/telephony/TelephonyManager;
    invoke-virtual { v0 }, Landroid/telephony/TelephonyManager;->getSimState()I
    move-result v0
    if-ne v0, v2, :L10
    move v0, v2
  :L5
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->noSim:Z
  .line 155
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->netType:I
    if-nez v0, :L6
  .line 156
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->tm:Landroid/telephony/TelephonyManager;
    invoke-virtual { v0 }, Landroid/telephony/TelephonyManager;->getNetworkType()I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->netType:I
  :L6
  .line 161
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->apply()V
  .line 162
    return-void
  :L7
    move v0, v3
  .line 142
    goto :L1
  :L8
    move v4, v3
  .line 147
    goto :L2
  :L9
    move v1, v3
  .line 149
    goto :L3
  :L10
    move v0, v3
  .line 154
    goto :L5
  :L11
  .line 158
    move-exception v0
    goto :L6
.end method
