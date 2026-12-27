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
  .line 35
    invoke-direct { p0, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 29
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->inService:Z
  .line 63
    new-instance v0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal$1;-><init>(Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->rx:Landroid/content/BroadcastReceiver;
  .line 70
    new-instance v0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal$2;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal$2;-><init>(Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->psl:Landroid/telephony/PhoneStateListener;
  .line 36
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->setOrientation(I)V
  .line 37
    const/16 v0, 16
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->setGravity(I)V
  .line 38
    const/high16 v0, 0x40e00000
    invoke-static { p1, v0 }, Lcom/techno/technoui/themes/lollipop/L51Res;->dp(Landroid/content/Context;F)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->endPad:I
  .line 39
    new-instance v0, Landroid/widget/ImageView;
    invoke-direct { v0, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->wifi:Landroid/widget/ImageView;
  .line 40
    new-instance v0, Landroid/widget/FrameLayout;
    invoke-direct { v0, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 41
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->wifi:Landroid/widget/ImageView;
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v2, v4, v4 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v1, v2 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 42
    new-instance v1, Landroid/view/View;
    invoke-direct { v1, p1 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->wifiSpacer:Landroid/view/View;
  .line 43
    new-instance v1, Landroid/widget/ImageView;
    invoke-direct { v1, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->mobile:Landroid/widget/ImageView;
  .line 44
    new-instance v1, Landroid/widget/ImageView;
    invoke-direct { v1, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->type:Landroid/widget/ImageView;
  .line 45
    new-instance v1, Landroid/widget/FrameLayout;
    invoke-direct { v1, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->mobileCombo:Landroid/widget/FrameLayout;
  .line 46
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->mobileCombo:Landroid/widget/FrameLayout;
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->mobile:Landroid/widget/ImageView;
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v3, v4, v4 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v2, v3 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 47
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->mobileCombo:Landroid/widget/FrameLayout;
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->type:Landroid/widget/ImageView;
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v3, v4, v4 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v2, v3 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 48
    new-instance v1, Landroid/widget/ImageView;
    invoke-direct { v1, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->noSims:Landroid/widget/ImageView;
  .line 49
    new-instance v1, Landroid/view/View;
    invoke-direct { v1, p1 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->airSpacer:Landroid/view/View;
  .line 50
    new-instance v1, Landroid/widget/ImageView;
    invoke-direct { v1, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->airplane:Landroid/widget/ImageView;
  .line 51
    const/high16 v1, 0x40800000
    invoke-static { p1, v1 }, Lcom/techno/technoui/themes/lollipop/L51Res;->dp(Landroid/content/Context;F)I
    move-result v1
  .line 52
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v2, v4, v4 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { p0, v0, v2 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 53
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->wifiSpacer:Landroid/view/View;
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v2, v1, v1 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { p0, v0, v2 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 54
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->mobileCombo:Landroid/widget/FrameLayout;
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v2, v4, v4 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { p0, v0, v2 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 55
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->noSims:Landroid/widget/ImageView;
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v2, v4, v4 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { p0, v0, v2 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 56
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->airSpacer:Landroid/view/View;
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v2, v1, v1 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { p0, v0, v2 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 57
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->airplane:Landroid/widget/ImageView;
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v1, v4, v4 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 58
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->noSims:Landroid/widget/ImageView;
    const-string v1, "stat_sys_no_sims"
    invoke-static { p1, v1 }, Lcom/techno/technoui/themes/lollipop/L51Res;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 59
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->airplane:Landroid/widget/ImageView;
    const-string v1, "stat_sys_airplane_mode"
    invoke-static { p1, v1 }, Lcom/techno/technoui/themes/lollipop/L51Res;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 60
    const-string v0, "phone"
    invoke-virtual { p1, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/telephony/TelephonyManager;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->tm:Landroid/telephony/TelephonyManager;
  .line 61
    return-void
.end method

.method static typeIcon(I)I
  .registers 2
  .prologue
  .line 132
    const/4 v0, 0
    return v0
.end method

.method apply()V
  .registers 11
  .prologue
    const/4 v3, 1
    const/16 v2, 8
    const/4 v1, 0
  .line 187
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->getContext()Landroid/content/Context;
    move-result-object v6
  .line 188
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->wifiEnabled:Z
    if-eqz v0, :L0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->airplaneOn:Z
    if-eqz v0, :L1
  :L0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->wifiConnected:Z
    if-eqz v0, :L21
  :L1
    move v5, v3
  :L2
  .line 189
    if-eqz v5, :L5
  .line 190
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->wifiConnected:Z
    if-eqz v0, :L22
  .line 191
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
  .line 193
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->wifi:Landroid/widget/ImageView;
    invoke-static { v6, v0 }, Lcom/techno/technoui/themes/lollipop/L51Res;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v4, v0 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  :L5
  .line 195
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->wifi:Landroid/widget/ImageView;
    if-eqz v5, :L23
    move v0, v1
  :L6
    invoke-virtual { v4, v0 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 196
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->airplaneOn:Z
    if-nez v0, :L24
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->noSim:Z
    if-nez v0, :L24
    move v4, v3
  :L7
  .line 197
    if-eqz v4, :L10
  .line 198
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->inService:Z
    if-nez v0, :L25
  .line 199
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->mobile:Landroid/widget/ImageView;
    const-string v7, "stat_sys_signal_null"
    invoke-static { v6, v7 }, Lcom/techno/technoui/themes/lollipop/L51Res;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v7
    invoke-virtual { v0, v7 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  :L8
  .line 203
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->dataConnected:Z
    if-eqz v0, :L28
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->mobileActive:Z
    if-eqz v0, :L28
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->inService:Z
    if-eqz v0, :L28
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->dataIcon()Ljava/lang/String;
    move-result-object v0
  :L9
  .line 204
    if-eqz v0, :L29
  .line 205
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
  .line 206
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->type:Landroid/widget/ImageView;
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setVisibility(I)V
  :L10
  .line 211
    iget-object v7, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->mobileCombo:Landroid/widget/FrameLayout;
    if-eqz v4, :L30
    move v0, v1
  :L11
    invoke-virtual { v7, v0 }, Landroid/widget/FrameLayout;->setVisibility(I)V
  .line 212
    iget-object v7, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->noSims:Landroid/widget/ImageView;
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->noSim:Z
    if-eqz v0, :L31
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->airplaneOn:Z
    if-nez v0, :L31
    move v0, v1
  :L12
    invoke-virtual { v7, v0 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 213
    iget-object v7, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->airplane:Landroid/widget/ImageView;
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->airplaneOn:Z
    if-eqz v0, :L32
    move v0, v1
  :L13
    invoke-virtual { v7, v0 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 214
    iget-object v7, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->airSpacer:Landroid/view/View;
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->airplaneOn:Z
    if-eqz v0, :L33
    if-eqz v5, :L33
    move v0, v1
  :L14
    invoke-virtual { v7, v0 }, Landroid/view/View;->setVisibility(I)V
  .line 215
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->wifiSpacer:Landroid/view/View;
    if-eqz v4, :L15
    iget-object v7, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->type:Landroid/widget/ImageView;
    invoke-virtual { v7 }, Landroid/widget/ImageView;->getVisibility()I
    move-result v7
    if-eqz v7, :L16
  :L15
    iget-boolean v7, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->noSim:Z
    if-eqz v7, :L17
    iget-boolean v7, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->airplaneOn:Z
    if-nez v7, :L17
  :L16
    if-eqz v5, :L17
    move v2, v1
  :L17
    invoke-virtual { v0, v2 }, Landroid/view/View;->setVisibility(I)V
  .line 217
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->noSim:Z
    if-nez v0, :L18
    if-nez v5, :L18
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->airplaneOn:Z
    if-nez v0, :L18
    if-eqz v4, :L34
  :L18
    move v0, v3
  :L19
  .line 218
    if-eqz v0, :L35
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->endPad:I
  :L20
    invoke-virtual { p0, v1, v1, v0, v1 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->setPaddingRelative(IIII)V
  .line 219
    return-void
  :L21
    move v5, v1
  .line 188
    goto/16 :L2
  :L22
  .line 192
    const-string v0, "stat_sys_wifi_signal_null"
    goto/16 :L4
  :L23
    move v0, v2
  .line 195
    goto/16 :L6
  :L24
    move v4, v1
  .line 196
    goto/16 :L7
  :L25
  .line 201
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
    if-eqz v0, :L27
    const-string v0, "_fully"
  :L26
    invoke-virtual { v8, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v6, v0 }, Lcom/techno/technoui/themes/lollipop/L51Res;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v7, v0 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    goto/16 :L8
  :L27
    const-string v0, ""
    goto :L26
  :L28
  .line 203
    const/4 v0, 0
    goto/16 :L9
  :L29
  .line 208
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->type:Landroid/widget/ImageView;
    invoke-virtual { v0, v2 }, Landroid/widget/ImageView;->setVisibility(I)V
    goto/16 :L10
  :L30
    move v0, v2
  .line 211
    goto/16 :L11
  :L31
    move v0, v2
  .line 212
    goto/16 :L12
  :L32
    move v0, v2
  .line 213
    goto/16 :L13
  :L33
    move v0, v2
  .line 214
    goto :L14
  :L34
    move v0, v1
  .line 217
    goto :L19
  :L35
  .line 218
    const/high16 v0, 0x40400000
    invoke-static { v6, v0 }, Lcom/techno/technoui/themes/lollipop/L51Res;->dp(Landroid/content/Context;F)I
    move-result v0
    goto :L20
.end method

.method dataIcon()Ljava/lang/String;
  .registers 2
  .prologue
  .line 161
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->netType:I
    packed-switch v0, :L7
  :L0
  .line 182
    const/4 v0, 0
  :L1
    return-object v0
  :L2
  .line 163
    const-string v0, "g"
    goto :L1
  :L3
  .line 165
    const-string v0, "e"
    goto :L1
  :L4
  .line 168
    const-string v0, "1x"
    goto :L1
  :L5
  .line 178
    const-string v0, "3g"
    goto :L1
  :L6
  .line 180
    const-string v0, "lte"
    goto :L1
  .line 161
  :L7
  .packed-switch 1
    :L2
    :L3
    :L5
    :L4
    :L5
    :L5
    :L4
    :L5
    :L5
    :L5
    :L0
    :L5
    :L6
    :L5
    :L5
  .end packed-switch
.end method

.method protected onAttachedToWindow()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 4
  .prologue
  .line 100
    invoke-super { p0 }, Landroid/widget/LinearLayout;->onAttachedToWindow()V
  .line 101
    new-instance v0, Landroid/content/IntentFilter;
    invoke-direct { v0 }, Landroid/content/IntentFilter;-><init>()V
  .line 102
    const-string v1, "android.intent.action.AIRPLANE_MODE"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 103
    const-string v1, "android.net.wifi.STATE_CHANGE"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 104
    const-string v1, "android.net.wifi.WIFI_STATE_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 105
    const-string v1, "android.net.wifi.RSSI_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 106
    const-string v1, "android.net.conn.CONNECTIVITY_CHANGE"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 107
    const-string v1, "android.intent.action.SIM_STATE_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 108
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->getContext()Landroid/content/Context;
    move-result-object v1
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->rx:Landroid/content/BroadcastReceiver;
    invoke-virtual { v1, v2, v0 }, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
  :L0
  .line 110
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->tm:Landroid/telephony/TelephonyManager;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->psl:Landroid/telephony/PhoneStateListener;
    const/16 v2, 321
    invoke-virtual { v0, v1, v2 }, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V
  :L1
  .line 115
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->registered:Z
  .line 116
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->refresh()V
  .line 117
    return-void
  :L2
  .line 112
    move-exception v0
    goto :L1
.end method

.method protected onDetachedFromWindow()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 5
  .prologue
    const/4 v3, 0
  .line 121
    invoke-super { p0 }, Landroid/widget/LinearLayout;->onDetachedFromWindow()V
  :L0
  .line 123
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->getContext()Landroid/content/Context;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->rx:Landroid/content/BroadcastReceiver;
    invoke-virtual { v0, v1 }, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
  .line 124
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->tm:Landroid/telephony/TelephonyManager;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->psl:Landroid/telephony/PhoneStateListener;
    const/4 v2, 0
    invoke-virtual { v0, v1, v2 }, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V
  :L1
  .line 128
    iput-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->registered:Z
  .line 129
    return-void
  :L2
  .line 125
    move-exception v0
    goto :L1
.end method

.method refresh()V
  .catch Ljava/lang/Throwable; { :L0 .. :L6 } :L11
  .registers 7
  .prologue
    const/4 v3, 0
    const/4 v2, 1
  .line 136
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->getContext()Landroid/content/Context;
    move-result-object v1
  :L0
  .line 138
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
  .line 139
    invoke-virtual { v1 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object v0
    const-string v4, "wifi"
    invoke-virtual { v0, v4 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/net/wifi/WifiManager;
  .line 140
    invoke-virtual { v0 }, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z
    move-result v4
    iput-boolean v4, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->wifiEnabled:Z
  .line 141
    const-string v4, "connectivity"
    invoke-virtual { v1, v4 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/net/ConnectivityManager;
  .line 142
    const/4 v4, 1
    invoke-virtual { v1, v4 }, Landroid/net/ConnectivityManager;->getNetworkInfo(I)Landroid/net/NetworkInfo;
    move-result-object v4
  .line 143
    if-eqz v4, :L8
    invoke-virtual { v4 }, Landroid/net/NetworkInfo;->isConnected()Z
    move-result v4
    if-eqz v4, :L8
    move v4, v2
  :L2
    iput-boolean v4, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->wifiConnected:Z
  .line 144
    invoke-virtual { v1 }, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;
    move-result-object v1
  .line 145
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
  .line 146
    iget-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->wifiConnected:Z
    if-eqz v1, :L4
  .line 147
    invoke-virtual { v0 }, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;
    move-result-object v0
  .line 148
    invoke-virtual { v0 }, Landroid/net/wifi/WifiInfo;->getRssi()I
    move-result v0
    const/4 v1, 5
    invoke-static { v0, v1 }, Landroid/net/wifi/WifiManager;->calculateSignalLevel(II)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->wifiLevel:I
  :L4
  .line 150
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->tm:Landroid/telephony/TelephonyManager;
    invoke-virtual { v0 }, Landroid/telephony/TelephonyManager;->getSimState()I
    move-result v0
    if-ne v0, v2, :L10
    move v0, v2
  :L5
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->noSim:Z
  .line 151
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->netType:I
    if-nez v0, :L6
  .line 152
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->tm:Landroid/telephony/TelephonyManager;
    invoke-virtual { v0 }, Landroid/telephony/TelephonyManager;->getNetworkType()I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->netType:I
  :L6
  .line 157
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->apply()V
  .line 158
    return-void
  :L7
    move v0, v3
  .line 138
    goto :L1
  :L8
    move v4, v3
  .line 143
    goto :L2
  :L9
    move v1, v3
  .line 145
    goto :L3
  :L10
    move v0, v3
  .line 150
    goto :L5
  :L11
  .line 154
    move-exception v0
    goto :L6
.end method
