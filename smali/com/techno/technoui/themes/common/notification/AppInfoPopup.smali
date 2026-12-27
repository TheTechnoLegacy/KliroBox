.class public final Lcom/techno/technoui/themes/common/notification/AppInfoPopup;
.super Ljava/lang/Object;
.source "AppInfoPopup.java"

.field static open:Landroid/widget/PopupWindow;

.method constructor <init>()V
  .registers 1
  .prologue
  .line 24
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static collapse(Landroid/view/View;)V
  .catch Ljava/lang/Throwable; { :L1 .. :L2 } :L3
  .registers 5
  .prologue
  .line 118
    invoke-virtual { p0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
  :L0
  .line 119
    if-eqz v0, :L2
  :L1
  .line 121
    invoke-interface { v0 }, Landroid/view/ViewParent;->getClass()Ljava/lang/Class;
    move-result-object v1
    const-string v2, "collapse"
    const/4 v3, 0
    new-array v3, v3, [Ljava/lang/Class;
    invoke-virtual { v1, v2, v3 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v1
    const/4 v2, 0
    new-array v2, v2, [Ljava/lang/Object;
    invoke-virtual { v1, v0, v2 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  :L2
  .line 127
    return-void
  :L3
  .line 123
    move-exception v1
  .line 124
    invoke-interface { v0 }, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    goto :L0
.end method

.method static dismissOpen()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 1
  .prologue
  .line 28
    sget-object v0, Lcom/techno/technoui/themes/common/notification/AppInfoPopup;->open:Landroid/widget/PopupWindow;
    if-eqz v0, :L2
  :L0
  .line 30
    sget-object v0, Lcom/techno/technoui/themes/common/notification/AppInfoPopup;->open:Landroid/widget/PopupWindow;
    invoke-virtual { v0 }, Landroid/widget/PopupWindow;->dismiss()V
  :L1
  .line 34
    const/4 v0, 0
    sput-object v0, Lcom/techno/technoui/themes/common/notification/AppInfoPopup;->open:Landroid/widget/PopupWindow;
  :L2
  .line 36
    return-void
  :L3
  .line 31
    move-exception v0
    goto :L1
.end method

.method static show(Landroid/view/View;Landroid/service/notification/StatusBarNotification;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L4 } :L10
  .catch Ljava/lang/Throwable; { :L4 .. :L5 } :L11
  .catch Ljava/lang/Throwable; { :L7 .. :L9 } :L10
  .registers 12
  .prologue
    const/high16 v7, 0x41800000
    const/4 v0, 0
    const/4 v9, 1
  :L0
  .line 44
    sget-object v1, Lcom/techno/technoui/themes/common/notification/AppInfoPopup;->open:Landroid/widget/PopupWindow;
    if-eqz v1, :L1
  .line 45
    sget-object v1, Lcom/techno/technoui/themes/common/notification/AppInfoPopup;->open:Landroid/widget/PopupWindow;
    invoke-virtual { v1 }, Landroid/widget/PopupWindow;->dismiss()V
  .line 46
    const/4 v1, 0
    sput-object v1, Lcom/techno/technoui/themes/common/notification/AppInfoPopup;->open:Landroid/widget/PopupWindow;
  :L1
  .line 48
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;
    move-result-object v1
  .line 49
    if-eqz v1, :L2
    invoke-virtual { p0 }, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;
    move-result-object v2
    if-nez v2, :L3
  :L2
  .line 104
    return-void
  :L3
  .line 52
    invoke-virtual { p0 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v2
  .line 53
    invoke-virtual { v2 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v3
    invoke-virtual { v3 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v3
    iget v3, v3, Landroid/util/DisplayMetrics;->density:F
  .line 54
    new-instance v4, Landroid/widget/TextView;
    invoke-direct { v4, v2 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 55
    const-string v5, "App info"
    invoke-virtual { v4, v5 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 56
    const/4 v5, -1
    invoke-virtual { v4, v5 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 57
    const/high16 v5, 0x41900000
    invoke-virtual { v4, v5 }, Landroid/widget/TextView;->setTextSize(F)V
  .line 58
    const/16 v5, 16
    invoke-virtual { v4, v5 }, Landroid/widget/TextView;->setGravity(I)V
  .line 59
    const/high16 v5, 0x42400000
    mul-float/2addr v5, v3
    float-to-int v5, v5
    invoke-virtual { v4, v5 }, Landroid/widget/TextView;->setMinHeight(I)V
  .line 60
    const/high16 v5, 0x43340000
    mul-float/2addr v5, v3
    float-to-int v5, v5
    invoke-virtual { v4, v5 }, Landroid/widget/TextView;->setMinWidth(I)V
  .line 61
    mul-float v5, v7, v3
    float-to-int v5, v5
    const/4 v6, 0
    mul-float/2addr v3, v7
    float-to-int v3, v3
    const/4 v7, 0
    invoke-virtual { v4, v5, v6, v3, v7 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 62
    new-instance v3, Landroid/graphics/drawable/StateListDrawable;
    invoke-direct { v3 }, Landroid/graphics/drawable/StateListDrawable;-><init>()V
  .line 63
    const/4 v5, 1
    new-array v5, v5, [I
    const/4 v6, 0
    const v7, 16842919
    aput v7, v5, v6
    new-instance v6, Landroid/graphics/drawable/ColorDrawable;
    const v7, 1714664933
    invoke-direct { v6, v7 }, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V
    invoke-virtual { v3, v5, v6 }, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V
  .line 64
    const/4 v5, 0
    new-array v5, v5, [I
    new-instance v6, Landroid/graphics/drawable/ColorDrawable;
    const/4 v7, 0
    invoke-direct { v6, v7 }, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V
    invoke-virtual { v3, v5, v6 }, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V
  .line 65
    invoke-virtual { v4, v3 }, Landroid/widget/TextView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 66
    new-instance v3, Landroid/widget/PopupWindow;
    const/4 v5, -2
    const/4 v6, -2
    const/4 v7, 0
    invoke-direct { v3, v4, v5, v6, v7 }, Landroid/widget/PopupWindow;-><init>(Landroid/view/View;IIZ)V
  :L4
  .line 70
    invoke-static { }, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;
    move-result-object v5
    const-string v6, "menu_dropdown_panel_holo_dark"
    const-string v7, "drawable"
    const-string v8, "android"
    invoke-virtual { v5, v6, v7, v8 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v5
  .line 71
    if-eqz v5, :L6
  .line 72
    invoke-static { }, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;
    move-result-object v6
    invoke-virtual { v6, v5 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
  :L5
    move-result-object v0
  :L6
  .line 77
    if-nez v0, :L8
  :L7
  .line 78
    new-instance v0, Landroid/graphics/drawable/ColorDrawable;
    const v5, -13487566
    invoke-direct { v0, v5 }, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V
  :L8
  .line 80
    invoke-virtual { v3, v0 }, Landroid/widget/PopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 81
    const/4 v0, 1
    invoke-virtual { v3, v0 }, Landroid/widget/PopupWindow;->setOutsideTouchable(Z)V
  .line 82
    const/4 v0, 0
    invoke-virtual { v3, v0 }, Landroid/widget/PopupWindow;->setClippingEnabled(Z)V
  .line 83
    new-instance v0, Lcom/techno/technoui/themes/common/notification/AppInfoPopup$1;
    invoke-direct { v0, v3, v2, v1, p0 }, Lcom/techno/technoui/themes/common/notification/AppInfoPopup$1;-><init>(Landroid/widget/PopupWindow;Landroid/content/Context;Ljava/lang/String;Landroid/view/View;)V
    invoke-virtual { v4, v0 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 91
    new-instance v0, Lcom/techno/technoui/themes/common/notification/AppInfoPopup$2;
    invoke-direct { v0, v3 }, Lcom/techno/technoui/themes/common/notification/AppInfoPopup$2;-><init>(Landroid/widget/PopupWindow;)V
    invoke-virtual { v3, v0 }, Landroid/widget/PopupWindow;->setOnDismissListener(Landroid/widget/PopupWindow$OnDismissListener;)V
  .line 99
    sput-object v3, Lcom/techno/technoui/themes/common/notification/AppInfoPopup;->open:Landroid/widget/PopupWindow;
  .line 100
    const/4 v0, 0
    const/4 v1, 0
    invoke-virtual { v3, p0, v0, v1 }, Landroid/widget/PopupWindow;->showAsDropDown(Landroid/view/View;II)V
  :L9
    goto/16 :L2
  :L10
  .line 101
    move-exception v0
  .line 102
    invoke-virtual { p0 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "App info: "
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v1, v0, v9 }, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/widget/Toast;->show()V
    goto/16 :L2
  :L11
  .line 74
    move-exception v5
    goto :L6
.end method

.method static startDetails(Landroid/content/Context;Ljava/lang/String;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 6
  :L0
  .prologue
  .line 108
    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.settings.APPLICATION_DETAILS_SETTINGS"
    const-string v2, "package"
    const/4 v3, 0
    invoke-static { v2, p1, v3 }, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v2
    invoke-direct { v0, v1, v2 }, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V
  .line 109
    const v1, 268468224
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
  .line 110
    invoke-virtual { p0, v0 }, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
  :L1
  .line 114
    return-void
  :L2
  .line 111
    move-exception v0
  .line 112
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "App info: "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const/4 v1, 1
    invoke-static { p0, v0, v1 }, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/widget/Toast;->show()V
    goto :L1
.end method
