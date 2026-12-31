.class public final Lcom/techno/technoui/themes/lollipop/panel/P51Shade$Brightness;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/themes/lollipop/panel/settings/BrightnessController$Delegate;
.source "P51Shade.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 18
  name = "Brightness"
.end annotation

.field private listening:Z

.field private reading:Z

.field private final obs:Landroid/database/ContentObserver;

.field private slider:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;

.method private constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;)V
  .registers 5
  .prologue
  .line 183
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$Brightness;->this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 186
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$Brightness$1;
    new-instance v1, Landroid/os/Handler;
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v2
    invoke-direct { v1, v2 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    invoke-direct { v0, p0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$Brightness$1;-><init>(Lcom/techno/technoui/themes/lollipop/panel/P51Shade$Brightness;Landroid/os/Handler;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$Brightness;->obs:Landroid/database/ContentObserver;
    return-void
.end method

.method synthetic constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;Lcom/techno/technoui/themes/lollipop/panel/P51Shade$1;)V
  .registers 3
  .prologue
  .line 183
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$Brightness;-><init>(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;)V
    return-void
.end method

.method static synthetic access$800(Lcom/techno/technoui/themes/lollipop/panel/P51Shade$Brightness;)V
  .registers 1
  .prologue
  .line 183
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$Brightness;->read()V
    return-void
.end method

.method private read()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 5
  :L0
  .prologue
  .line 202
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$Brightness;->reading:Z
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$Brightness;->slider:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$Brightness;->this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    invoke-static { v1 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->access$900(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;)Landroid/accessibilityservice/AccessibilityService;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/accessibilityservice/AccessibilityService;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v1
    const-string v2, "screen_brightness"
    const/16 v3, 128
    invoke-static { v1, v2, v3 }, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->setValue(I)V
  :L1
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$Brightness;->reading:Z
  .line 206
    return-void
  :L2
  .line 203
    move-exception v0
    goto :L1
.end method

.method public changed(ZZI)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 7
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$Brightness;->reading:Z
    if-eqz v0, :L0
    return-void
  :L0
  .prologue
  .line 226
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$Brightness;->this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->access$900(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;)Landroid/accessibilityservice/AccessibilityService;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/accessibilityservice/AccessibilityService;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    const-string v1, "screen_brightness_mode"
    const/4 v2, 0
    invoke-static { v0, v1, v2 }, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
  .line 227
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$Brightness;->this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->access$900(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;)Landroid/accessibilityservice/AccessibilityService;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/accessibilityservice/AccessibilityService;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    const-string v1, "screen_brightness"
    const/4 v2, 1
    invoke-static { v2, p3 }, Ljava/lang/Math;->max(II)I
    move-result v2
    invoke-static { v0, v1, v2 }, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
  :L1
  .line 231
    return-void
  :L2
  .line 228
    move-exception v0
    goto :L1
.end method

.method public init(Landroid/widget/ImageView;Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;)V
  .registers 4
  .prologue
  .line 195
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$Brightness;->slider:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
  .line 196
    const/16 v0, 255
    invoke-virtual { p2, v0 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->setMax(I)V
  .line 197
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$Brightness;->read()V
  .line 198
    return-void
.end method

.method public listen(Z)V
  .registers 6
  .prologue
  .line 210
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$Brightness;->listening:Z
    if-ne p1, v0, :L1
  :L0
  .line 221
    return-void
  :L1
  .line 213
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$Brightness;->listening:Z
  .line 214
    if-eqz p1, :L2
  .line 215
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$Brightness;->this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->access$900(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;)Landroid/accessibilityservice/AccessibilityService;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/accessibilityservice/AccessibilityService;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    const-string v1, "screen_brightness"
  .line 216
    invoke-static { v1 }, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v1
    const/4 v2, 0
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$Brightness;->obs:Landroid/database/ContentObserver;
  .line 215
    invoke-virtual { v0, v1, v2, v3 }, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
  .line 217
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$Brightness;->read()V
    goto :L0
  :L2
  .line 219
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$Brightness;->this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->access$900(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;)Landroid/accessibilityservice/AccessibilityService;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/accessibilityservice/AccessibilityService;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$Brightness;->obs:Landroid/database/ContentObserver;
    invoke-virtual { v0, v1 }, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V
    goto :L0
.end method
