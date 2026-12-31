.class public final Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;
.super Landroid/view/View;
.source "CapacitiveKeys.java"

.field private final static BACK:I = 0

.field private final static BALL:I = 6

.field private final static CALL:I = 4

.field public final static DREAM:I = 1

.field private final static END:I = 5

.field private final static HOME:I = 2

.field public final static KEY:Ljava/lang/String; = "nav_bar_capacitive"

.field private final static MENU:I = 1

.field public final static NONE:I = 0

.field public final static ONE:I = 2

.field public final static S:I = 3

.field private final static SEARCH:I = 3

.field private final art:Landroid/graphics/Bitmap;

.field private ballMoved:Z

.field private ballX:F

.field private ballY:F

.field private final d:F

.field private down:I

.field private final dst:Landroid/graphics/RectF;

.field private final ids:[I

.field private final interceptor:Ljava/lang/Object;

.field private final keys:[Landroid/graphics/RectF;

.field private longDone:Z

.field private final longPress:Ljava/lang/Runnable;

.field private final model:I

.field private final paint:Landroid/graphics/Paint;

.field private scale:F

.field private final svc:Landroid/accessibilityservice/AccessibilityService;

.method public constructor <init>(Landroid/accessibilityservice/AccessibilityService;Ljava/lang/Object;)V
  .registers 14
  .prologue
    const/4 v10, 4
    const/4 v8, 2
    const/4 v9, 1
    const/high16 v7, 0x42880000
    const/high16 v6, 0x41e80000
  .line 98
    invoke-direct { p0, p1 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
  .line 84
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0, v8 }, Landroid/graphics/Paint;-><init>(I)V
    iput-object v0, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->paint:Landroid/graphics/Paint;
  .line 90
    new-instance v0, Landroid/graphics/RectF;
    invoke-direct { v0 }, Landroid/graphics/RectF;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->dst:Landroid/graphics/RectF;
  .line 91
    const/high16 v0, 0x3f800000
    iput v0, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->scale:F
  .line 92
    const/4 v0, -1
    iput v0, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->down:I
  .line 180
    new-instance v0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys$1;-><init>(Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->longPress:Ljava/lang/Runnable;
  .line 99
    iput-object p1, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->svc:Landroid/accessibilityservice/AccessibilityService;
  .line 100
    iput-object p2, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->interceptor:Ljava/lang/Object;
  .line 101
    invoke-static { p1 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->model(Landroid/content/Context;)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->model:I
  .line 102
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    iput v0, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->d:F
  .line 103
    iget v0, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->model:I
    if-ne v0, v9, :L4
    const-string v0, "dream"
  :L0
    invoke-static { p1, v0 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->load(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->art:Landroid/graphics/Bitmap;
  .line 104
    iget v0, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->model:I
    if-ne v0, v9, :L6
  .line 106
    const/4 v0, 6
    new-array v0, v0, [I
    fill-array-data v0, :L11
    iput-object v0, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->ids:[I
  .line 107
    const/4 v0, 6
    new-array v0, v0, [Landroid/graphics/RectF;
    const/4 v1, 0
    new-instance v2, Landroid/graphics/RectF;
    const/high16 v3, 0x42980000
    const/4 v4, 0
    const/high16 v5, 0x430d0000
    invoke-direct { v2, v3, v4, v5, v6 }, Landroid/graphics/RectF;-><init>(FFFF)V
    aput-object v2, v0, v1
    new-instance v1, Landroid/graphics/RectF;
    const/4 v2, 0
    const/high16 v3, 0x42200000
    invoke-direct { v1, v2, v6, v3, v7 }, Landroid/graphics/RectF;-><init>(FFFF)V
    aput-object v1, v0, v9
    new-instance v1, Landroid/graphics/RectF;
    const/high16 v2, 0x42200000
    const/high16 v3, 0x42aa0000
    invoke-direct { v1, v2, v6, v3, v7 }, Landroid/graphics/RectF;-><init>(FFFF)V
    aput-object v1, v0, v8
    const/4 v1, 3
    new-instance v2, Landroid/graphics/RectF;
    const/high16 v3, 0x42aa0000
    const/high16 v4, 0x43040000
    invoke-direct { v2, v3, v6, v4, v7 }, Landroid/graphics/RectF;-><init>(FFFF)V
    aput-object v2, v0, v1
    new-instance v1, Landroid/graphics/RectF;
    const/high16 v2, 0x43040000
    const/high16 v3, 0x43310000
    invoke-direct { v1, v2, v6, v3, v7 }, Landroid/graphics/RectF;-><init>(FFFF)V
    aput-object v1, v0, v10
    const/4 v1, 5
    new-instance v2, Landroid/graphics/RectF;
    const/high16 v3, 0x43310000
    const/high16 v4, 0x43580000
    invoke-direct { v2, v3, v6, v4, v7 }, Landroid/graphics/RectF;-><init>(FFFF)V
    aput-object v2, v0, v1
    iput-object v0, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->keys:[Landroid/graphics/RectF;
  :L1
  .line 119
    iget-object v0, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->art:Landroid/graphics/Bitmap;
    invoke-virtual { v0 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v0
    int-to-float v1, v0
    iget v0, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->model:I
    if-ne v0, v9, :L8
    const/high16 v0, 0x43580000
  :L2
    div-float/2addr v1, v0
  .line 120
    iget-object v2, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->keys:[Landroid/graphics/RectF;
    array-length v3, v2
    const/4 v0, 0
  :L3
    if-ge v0, v3, :L10
    aget-object v4, v2, v0
  .line 121
    iget v5, v4, Landroid/graphics/RectF;->left:F
    mul-float/2addr v5, v1
    iget v6, v4, Landroid/graphics/RectF;->top:F
    mul-float/2addr v6, v1
    iget v7, v4, Landroid/graphics/RectF;->right:F
    mul-float/2addr v7, v1
    iget v8, v4, Landroid/graphics/RectF;->bottom:F
    mul-float/2addr v8, v1
    invoke-virtual { v4, v5, v6, v7, v8 }, Landroid/graphics/RectF;->set(FFFF)V
  .line 120
    add-int/lit8 v0, v0, 1
    goto :L3
  :L4
  .line 103
    iget v0, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->model:I
    if-ne v0, v8, :L5
    const-string v0, "one"
    goto/16 :L0
  :L5
    const-string v0, "s"
    goto/16 :L0
  :L6
  .line 109
    iget v0, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->model:I
    if-ne v0, v8, :L7
  .line 111
    new-array v0, v10, [I
    fill-array-data v0, :L12
    iput-object v0, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->ids:[I
  .line 112
    const/16 v0, 42
    const/4 v1, 5
    new-array v1, v1, [I
    fill-array-data v1, :L13
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->columns(I[I)[Landroid/graphics/RectF;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->keys:[Landroid/graphics/RectF;
    goto :L1
  :L7
  .line 115
    new-array v0, v10, [I
    fill-array-data v0, :L14
    iput-object v0, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->ids:[I
  .line 116
    const/16 v0, 92
    const/4 v1, 5
    new-array v1, v1, [I
    fill-array-data v1, :L15
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->columns(I[I)[Landroid/graphics/RectF;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->keys:[Landroid/graphics/RectF;
    goto :L1
  :L8
  .line 119
    iget v0, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->model:I
    if-ne v0, v8, :L9
    const/high16 v0, 0x43af0000
    goto :L2
  :L9
    const/high16 v0, 0x44250000
    goto :L2
  :L10
  .line 123
    invoke-virtual { p0, v9 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->setHapticFeedbackEnabled(Z)V
  .line 124
    return-void
  .line 106
  .line 111
  .line 112
  .line 115
  .line 116
  :L11
  .array-data 4
    0x1
    0x4
    0x2
    0x6
    0x0
    0x5
  .end array-data
  :L12
  .array-data 4
    0x0
    0x1
    0x2
    0x3
  .end array-data
  :L13
  .array-data 4
    0x0
    0x53
    0xb0
    0x10e
    0x15e
  .end array-data
  :L14
  .array-data 4
    0x0
    0x1
    0x3
    0x2
  .end array-data
  :L15
  .array-data 4
    0x0
    0x86
    0x148
    0x209
    0x294
  .end array-data
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;)I
  .registers 2
  .prologue
  .line 30
    iget v0, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->down:I
    return v0
.end method

.method static synthetic access$102(Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;Z)Z
  .registers 2
  .prologue
  .line 30
    iput-boolean p1, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->longDone:Z
    return p1
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;)[I
  .registers 2
  .prologue
  .line 30
    iget-object v0, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->ids:[I
    return-object v0
.end method

.method static synthetic access$300(Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;I)V
  .registers 2
  .prologue
  .line 30
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->longKey(I)V
    return-void
.end method

.method static synthetic access$400(Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;)V
  .registers 1
  .prologue
  .line 30
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->overflow()V
    return-void
.end method

.method public static active(Landroid/content/Context;)I
  .registers 4
  .prologue
    const/4 v0, 0
  .line 54
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    const-string v2, "nav_bar_capacitive"
    invoke-interface { v1, v2, v0 }, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v1
    if-eqz v1, :L0
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->model(Landroid/content/Context;)I
    move-result v0
  :L0
    return v0
.end method

.method private static varargs columns(I[I)[Landroid/graphics/RectF;
  .registers 9
  .prologue
  .line 138
    array-length v0, p1
    add-int/lit8 v0, v0, -1
    new-array v1, v0, [Landroid/graphics/RectF;
  .line 139
    const/4 v0, 0
  :L0
    array-length v2, v1
    if-ge v0, v2, :L1
  .line 140
    new-instance v2, Landroid/graphics/RectF;
    aget v3, p1, v0
    int-to-float v3, v3
    const/4 v4, 0
    add-int/lit8 v5, v0, 1
    aget v5, p1, v5
    int-to-float v5, v5
    int-to-float v6, p0
    invoke-direct { v2, v3, v4, v5, v6 }, Landroid/graphics/RectF;-><init>(FFFF)V
    aput-object v2, v1, v0
  .line 139
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
  .line 142
    return-object v1
.end method

.method private dpad(I)V
  .registers 4
  .prologue
  .line 305
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->locked()Z
    move-result v0
    if-eqz v0, :L1
  :L0
  .line 312
    return-void
  :L1
  .line 308
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 33
    if-lt v0, v1, :L2
    iget-object v0, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->svc:Landroid/accessibilityservice/AccessibilityService;
    add-int/lit8 v1, p1, -3
    invoke-virtual { v0, v1 }, Landroid/accessibilityservice/AccessibilityService;->performGlobalAction(I)Z
    move-result v0
    if-nez v0, :L0
  :L2
  .line 311
    const/4 v0, 0
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->shell(ILjava/lang/Runnable;)V
    goto :L0
.end method

.method private global(I)V
  .registers 3
  .prologue
  .line 259
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->intercepted(I)Z
    move-result v0
    if-nez v0, :L0
  .line 260
    iget-object v0, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v0, p1 }, Lcom/techno/technoui/themes/common/recents/Rc;->perform(Landroid/accessibilityservice/AccessibilityService;I)Z
  :L0
  .line 262
    return-void
.end method

.method private intercepted(I)Z
  .catch Ljava/lang/Throwable; { :L1 .. :L2 } :L3
  .registers 8
  .prologue
    const/4 v1, 0
  .line 246
    iget-object v0, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->interceptor:Ljava/lang/Object;
    if-nez v0, :L1
    move v0, v1
  :L0
  .line 254
    return v0
  :L1
  .line 250
    iget-object v0, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->interceptor:Ljava/lang/Object;
    invoke-virtual { v0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v0
    const-string v2, "onKeyAction"
    const/4 v3, 1
    new-array v3, v3, [Ljava/lang/Class;
    const/4 v4, 0
    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    aput-object v5, v3, v4
    invoke-virtual { v0, v2, v3 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v0
  .line 251
    const/4 v2, 1
    invoke-virtual { v0, v2 }, Ljava/lang/reflect/Method;->setAccessible(Z)V
  .line 252
    iget-object v2, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->interceptor:Ljava/lang/Object;
    const/4 v3, 1
    new-array v3, v3, [Ljava/lang/Object;
    const/4 v4, 0
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v5
    aput-object v5, v3, v4
    invoke-virtual { v0, v2, v3 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Boolean;
    invoke-virtual { v0 }, Ljava/lang/Boolean;->booleanValue()Z
  :L2
    move-result v0
    goto :L0
  :L3
  .line 253
    move-exception v0
    move v0, v1
  .line 254
    goto :L0
.end method

.method private key(I)V
  .registers 5
  .prologue
    const/4 v0, 2
    const/4 v1, 1
  .line 265
    if-nez p1, :L1
  .line 266
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->global(I)V
  :L0
  .line 298
    return-void
  :L1
  .line 267
    if-ne p1, v0, :L2
  .line 268
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->global(I)V
    goto :L0
  :L2
  .line 269
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->locked()Z
    move-result v0
    if-nez v0, :L0
  .line 271
    if-ne p1, v1, :L4
  .line 273
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 36
    if-lt v0, v1, :L3
    iget-object v0, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->svc:Landroid/accessibilityservice/AccessibilityService;
    const/16 v1, 21
    invoke-virtual { v0, v1 }, Landroid/accessibilityservice/AccessibilityService;->performGlobalAction(I)Z
    move-result v0
    if-nez v0, :L0
  :L3
  .line 276
    const/16 v0, 82
    new-instance v1, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys$2;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys$2;-><init>(Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;)V
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->shell(ILjava/lang/Runnable;)V
    goto :L0
  :L4
  .line 282
    const/4 v0, 3
    if-ne p1, v0, :L5
  .line 283
    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.search.action.GLOBAL_SEARCH"
    invoke-direct { v0, v1 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->start(Landroid/content/Intent;)Z
    move-result v0
    if-nez v0, :L0
  .line 284
    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.intent.action.ASSIST"
    invoke-direct { v0, v1 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->start(Landroid/content/Intent;)Z
    goto :L0
  :L5
  .line 286
    const/4 v0, 4
    if-ne p1, v0, :L6
  .line 287
    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.intent.action.DIAL"
    const-string v2, "tel:"
    invoke-static { v2 }, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v2
    invoke-direct { v0, v1, v2 }, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->start(Landroid/content/Intent;)Z
    goto :L0
  :L6
  .line 288
    const/4 v0, 5
    if-ne p1, v0, :L8
  .line 290
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 28
    if-lt v0, v1, :L7
  .line 291
    iget-object v0, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->svc:Landroid/accessibilityservice/AccessibilityService;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/accessibilityservice/AccessibilityService;->performGlobalAction(I)Z
    goto :L0
  :L7
  .line 293
    const/16 v0, 26
    const/4 v1, 0
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->shell(ILjava/lang/Runnable;)V
    goto :L0
  :L8
  .line 295
    const/4 v0, 6
    if-ne p1, v0, :L0
  .line 296
    const/16 v0, 23
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->dpad(I)V
    goto :L0
.end method

.method private layoutArt()V
  .registers 9
  .prologue
    const/high16 v7, 0x40000000
  .line 151
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->side()Z
    move-result v0
    if-eqz v0, :L2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->getHeight()I
    move-result v0
    int-to-float v0, v0
  :L0
  .line 152
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->side()Z
    move-result v1
    if-eqz v1, :L3
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->getWidth()I
    move-result v1
    int-to-float v1, v1
  :L1
  .line 153
    iget-object v2, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->art:Landroid/graphics/Bitmap;
    invoke-virtual { v2 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v2
    int-to-float v2, v2
    div-float v2, v1, v2
    iget-object v3, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->art:Landroid/graphics/Bitmap;
    invoke-virtual { v3 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v3
    int-to-float v3, v3
    div-float v3, v0, v3
    invoke-static { v2, v3 }, Ljava/lang/Math;->min(FF)F
    move-result v2
    iput v2, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->scale:F
  .line 154
    iget-object v2, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->art:Landroid/graphics/Bitmap;
    invoke-virtual { v2 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v2
    int-to-float v2, v2
    iget v3, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->scale:F
    mul-float/2addr v2, v3
    iget-object v3, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->art:Landroid/graphics/Bitmap;
    invoke-virtual { v3 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v3
    int-to-float v3, v3
    iget v4, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->scale:F
    mul-float/2addr v3, v4
  .line 155
    iget-object v4, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->dst:Landroid/graphics/RectF;
    sub-float v5, v0, v2
    div-float/2addr v5, v7
    sub-float v6, v1, v3
    div-float/2addr v6, v7
    add-float/2addr v0, v2
    div-float/2addr v0, v7
    add-float/2addr v1, v3
    div-float/2addr v1, v7
    invoke-virtual { v4, v5, v6, v0, v1 }, Landroid/graphics/RectF;->set(FFFF)V
  .line 156
    return-void
  :L2
  .line 151
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->getWidth()I
    move-result v0
    int-to-float v0, v0
    goto :L0
  :L3
  .line 152
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->getHeight()I
    move-result v1
    int-to-float v1, v1
    goto :L1
.end method

.method private static load(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L2
  .registers 5
  :L0
  .prologue
  .line 128
    invoke-virtual { p0 }, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;
    move-result-object v0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "keys/"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, ".png"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;
    move-result-object v0
  .line 129
    invoke-static { v0 }, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;
    move-result-object v1
  .line 130
    invoke-virtual { v0 }, Ljava/io/InputStream;->close()V
  :L1
  .line 131
    return-object v1
  :L2
  .line 132
    move-exception v0
  .line 133
    new-instance v1, Ljava/lang/RuntimeException;
    invoke-direct { v1, v0 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V
    throw v1
.end method

.method private locked()Z
  .registers 2
  .prologue
  .line 325
    invoke-static { }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->holding()Z
    move-result v0
    return v0
.end method

.method private longKey(I)V
  .registers 4
  .prologue
  .line 315
    const/4 v0, 2
    if-ne p1, v0, :L1
  .line 316
    const/4 v0, 3
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->global(I)V
  :L0
  .line 322
    return-void
  :L1
  .line 317
    const/4 v0, 5
    if-ne p1, v0, :L2
  .line 318
    iget-object v0, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->svc:Landroid/accessibilityservice/AccessibilityService;
    const/4 v1, 6
    invoke-virtual { v0, v1 }, Landroid/accessibilityservice/AccessibilityService;->performGlobalAction(I)Z
    goto :L0
  :L2
  .line 319
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->locked()Z
    move-result v0
    if-nez v0, :L0
  .line 320
    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.intent.action.VOICE_COMMAND"
    invoke-direct { v0, v1 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->start(Landroid/content/Intent;)Z
    goto :L0
.end method

.method public static model(Landroid/content/Context;)I
  .registers 6
  .prologue
    const/4 v0, 1
  .line 38
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
  .line 39
    const-string v2, "theme"
    const-string v3, "android_40"
    invoke-interface { v1, v2, v3 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
  .line 40
    const-string v3, "android_23"
    invoke-virtual { v3, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L1
  .line 41
    const/4 v0, 3
  :L0
  .line 49
    return v0
  :L1
  .line 43
    const-string v3, "android_10_11"
    invoke-virtual { v3, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L0
    const-string v3, "android_15_16"
    invoke-virtual { v3, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L0
  .line 46
    const-string v3, "android_10_22"
    invoke-virtual { v3, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L2
  .line 47
    const-string v2, "20"
    const-string v3, "classic_era"
    const-string v4, "20"
    invoke-interface { v1, v3, v4 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v2, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
    const/4 v0, 2
    goto :L0
  :L2
  .line 49
    const/4 v0, 0
    goto :L0
.end method

.method public static name(I)Ljava/lang/String;
  .registers 2
  .prologue
  .line 58
    const/4 v0, 1
    if-ne p0, v0, :L1
    const-string v0, "Dream"
  :L0
    return-object v0
  :L1
    const/4 v0, 2
    if-ne p0, v0, :L2
    const-string v0, "One"
    goto :L0
  :L2
    const-string v0, "S"
    goto :L0
.end method

.method private overflow()V
  .catch Ljava/lang/Throwable; { :L0 .. :L4 } :L5
  .registers 4
  :L0
  .prologue
  .line 364
    iget-object v0, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v0 }, Landroid/accessibilityservice/AccessibilityService;->getRootInActiveWindow()Landroid/view/accessibility/AccessibilityNodeInfo;
    move-result-object v0
  .line 365
    if-nez v0, :L2
  :L1
  .line 377
    return-void
  :L2
  .line 368
    const-string v1, "More options"
    invoke-virtual { v0, v1 }, Landroid/view/accessibility/AccessibilityNodeInfo;->findAccessibilityNodeInfosByText(Ljava/lang/String;)Ljava/util/List;
    move-result-object v0
  .line 369
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L3
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/accessibility/AccessibilityNodeInfo;
  .line 370
    const/16 v2, 16
    invoke-virtual { v0, v2 }, Landroid/view/accessibility/AccessibilityNodeInfo;->performAction(I)Z
  :L4
    move-result v0
    if-eqz v0, :L3
    goto :L1
  :L5
  .line 374
    move-exception v0
    goto :L1
.end method

.method public static prepPrefs(Landroid/preference/PreferenceActivity;)V
  .registers 5
  .prologue
  .line 63
    const-string v0, "nav_bar_capacitive"
    invoke-virtual { p0, v0 }, Landroid/preference/PreferenceActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;
    move-result-object v0
  .line 64
    if-nez v0, :L1
  :L0
  .line 74
    return-void
  :L1
  .line 67
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->model(Landroid/content/Context;)I
    move-result v1
  .line 68
    if-nez v1, :L2
  .line 69
    invoke-virtual { p0 }, Landroid/preference/PreferenceActivity;->getPreferenceScreen()Landroid/preference/PreferenceScreen;
    move-result-object v1
    invoke-virtual { v1, v0 }, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z
    goto :L0
  :L2
  .line 71
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "Capacitive Keys ("
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-static { v1 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->name(I)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, ")"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v2 }, Landroid/preference/Preference;->setTitle(Ljava/lang/CharSequence;)V
  .line 72
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "Replace the navigation bar with the keys of the "
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-static { v1 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->name(I)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V
    goto :L0
.end method

.method private shell(ILjava/lang/Runnable;)V
  .registers 6
  .prologue
  .line 339
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->locked()Z
    move-result v0
    if-eqz v0, :L1
  :L0
  .line 359
    return-void
  :L1
  .line 342
    iget-object v0, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/recents/Rc;->root(Landroid/content/Context;)Z
    move-result v0
  .line 343
    new-instance v1, Ljava/lang/Thread;
    new-instance v2, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys$3;
    invoke-direct { v2, p0, v0, p1, p2 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys$3;-><init>(Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;ZILjava/lang/Runnable;)V
    invoke-direct { v1, v2 }, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V
  .line 358
    invoke-virtual { v1 }, Ljava/lang/Thread;->start()V
    goto :L0
.end method

.method private side()Z
  .registers 3
  .prologue
  .line 146
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->getHeight()I
    move-result v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->getWidth()I
    move-result v1
    if-le v0, v1, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method private start(Landroid/content/Intent;)Z
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 4
  :L0
  .prologue
  .line 330
    iget-object v0, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->svc:Landroid/accessibilityservice/AccessibilityService;
    const/high16 v1, 0x10000000
    invoke-virtual { p1, v1 }, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/accessibilityservice/AccessibilityService;->startActivity(Landroid/content/Intent;)V
  :L1
  .line 331
    const/4 v0, 1
  :L2
  .line 333
    return v0
  :L3
  .line 332
    move-exception v0
  .line 333
    const/4 v0, 0
    goto :L2
.end method

.method public static thicknessDp(I)I
  .registers 2
  .prologue
  .line 77
    const/16 v0, 52
    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
  .registers 13
  .prologue
    const/high16 v10, 0x3f800000
    const/4 v9, 0
    const/4 v8, 0
  .line 160
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->layoutArt()V
  .line 161
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->side()Z
    move-result v0
    if-eqz v0, :L4
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->getHeight()I
    move-result v0
    int-to-float v0, v0
  :L0
  .line 162
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->side()Z
    move-result v1
    if-eqz v1, :L5
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->getWidth()I
    move-result v1
    int-to-float v1, v1
  :L1
  .line 163
    iget-object v2, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->art:Landroid/graphics/Bitmap;
    invoke-virtual { v2 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v2
    iget-object v3, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->art:Landroid/graphics/Bitmap;
    invoke-virtual { v3 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v3
  .line 164
    iget-object v4, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->art:Landroid/graphics/Bitmap;
    invoke-virtual { v4, v9, v9 }, Landroid/graphics/Bitmap;->getPixel(II)I
    move-result v4
    invoke-virtual { p1, v4 }, Landroid/graphics/Canvas;->drawColor(I)V
  .line 165
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->save()I
  .line 166
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->side()Z
    move-result v4
    if-eqz v4, :L2
  .line 168
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->getHeight()I
    move-result v4
    int-to-float v4, v4
    invoke-virtual { p1, v8, v4 }, Landroid/graphics/Canvas;->translate(FF)V
  .line 169
    const/high16 v4, 0xc2b40000
    invoke-virtual { p1, v4 }, Landroid/graphics/Canvas;->rotate(F)V
  :L2
  .line 171
    iget-object v4, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->dst:Landroid/graphics/RectF;
    iget v4, v4, Landroid/graphics/RectF;->left:F
    cmpl-float v4, v4, v8
    if-lez v4, :L3
  .line 173
    iget-object v4, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->art:Landroid/graphics/Bitmap;
    new-instance v5, Landroid/graphics/Rect;
    const/4 v6, 1
    invoke-direct { v5, v9, v9, v6, v3 }, Landroid/graphics/Rect;-><init>(IIII)V
    new-instance v6, Landroid/graphics/RectF;
    iget-object v7, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->dst:Landroid/graphics/RectF;
    iget v7, v7, Landroid/graphics/RectF;->left:F
    add-float/2addr v7, v10
    invoke-direct { v6, v8, v8, v7, v1 }, Landroid/graphics/RectF;-><init>(FFFF)V
    iget-object v7, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->paint:Landroid/graphics/Paint;
    invoke-virtual { p1, v4, v5, v6, v7 }, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V
  .line 174
    iget-object v4, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->art:Landroid/graphics/Bitmap;
    new-instance v5, Landroid/graphics/Rect;
    add-int/lit8 v6, v2, -1
    invoke-direct { v5, v6, v9, v2, v3 }, Landroid/graphics/Rect;-><init>(IIII)V
    new-instance v2, Landroid/graphics/RectF;
    iget-object v3, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->dst:Landroid/graphics/RectF;
    iget v3, v3, Landroid/graphics/RectF;->right:F
    sub-float/2addr v3, v10
    invoke-direct { v2, v3, v8, v0, v1 }, Landroid/graphics/RectF;-><init>(FFFF)V
    iget-object v0, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->paint:Landroid/graphics/Paint;
    invoke-virtual { p1, v4, v5, v2, v0 }, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V
  :L3
  .line 176
    iget-object v0, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->art:Landroid/graphics/Bitmap;
    const/4 v1, 0
    iget-object v2, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->dst:Landroid/graphics/RectF;
    iget-object v3, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->paint:Landroid/graphics/Paint;
    invoke-virtual { p1, v0, v1, v2, v3 }, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V
  .line 177
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->restore()V
  .line 178
    return-void
  :L4
  .line 161
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->getWidth()I
    move-result v0
    int-to-float v0, v0
    goto :L0
  :L5
  .line 162
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->getHeight()I
    move-result v1
    int-to-float v1, v1
    goto :L1
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 10
  .prologue
    const/4 v5, 2
    const/4 v7, 0
    const/4 v1, 0
    const/4 v4, -1
    const/4 v6, 1
  .line 193
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->layoutArt()V
  .line 194
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->side()Z
    move-result v0
    if-eqz v0, :L4
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->getHeight()I
    move-result v0
    int-to-float v0, v0
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v2
    sub-float/2addr v0, v2
  :L0
    iget-object v2, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->dst:Landroid/graphics/RectF;
    iget v2, v2, Landroid/graphics/RectF;->left:F
    sub-float/2addr v0, v2
    iget v2, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->scale:F
    div-float v2, v0, v2
  .line 195
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->side()Z
    move-result v0
    if-eqz v0, :L5
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
  :L1
    iget-object v3, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->dst:Landroid/graphics/RectF;
    iget v3, v3, Landroid/graphics/RectF;->top:F
    sub-float/2addr v0, v3
    iget v3, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->scale:F
    div-float v3, v0, v3
  .line 196
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v0
  .line 197
    if-nez v0, :L9
  .line 198
    iput v4, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->down:I
    move v0, v1
  :L2
  .line 199
    iget-object v4, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->keys:[Landroid/graphics/RectF;
    array-length v4, v4
    if-ge v0, v4, :L6
  .line 200
    iget-object v4, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->keys:[Landroid/graphics/RectF;
    aget-object v4, v4, v0
    invoke-virtual { v4, v2, v3 }, Landroid/graphics/RectF;->contains(FF)Z
    move-result v4
    if-eqz v4, :L3
  .line 201
    iput v0, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->down:I
  :L3
  .line 199
    add-int/lit8 v0, v0, 1
    goto :L2
  :L4
  .line 194
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
    goto :L0
  :L5
  .line 195
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v0
    goto :L1
  :L6
  .line 204
    iget v0, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->down:I
    if-ltz v0, :L8
  .line 205
    iput-boolean v1, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->longDone:Z
  .line 206
    iput-boolean v1, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->ballMoved:Z
  .line 207
    iput v2, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->ballX:F
  .line 208
    iput v3, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->ballY:F
  .line 209
    invoke-virtual { p0, v6 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->performHapticFeedback(I)Z
  .line 210
    iget-object v0, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->ids:[I
    iget v1, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->down:I
    aget v0, v0, v1
  .line 211
    if-eq v0, v5, :L7
    const/4 v1, 3
    if-eq v0, v1, :L7
    const/4 v1, 5
    if-eq v0, v1, :L7
    const/4 v1, 4
    if-ne v0, v1, :L8
  :L7
  .line 212
    iget-object v0, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->longPress:Ljava/lang/Runnable;
    const-wide/16 v2, 500
    invoke-virtual { p0, v0, v2, v3 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->postDelayed(Ljava/lang/Runnable;J)Z
  :L8
  .line 241
    return v6
  :L9
  .line 215
    iget v1, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->down:I
    if-ltz v1, :L8
  .line 217
    if-ne v0, v5, :L16
  .line 218
    iget-object v0, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->ids:[I
    iget v1, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->down:I
    aget v0, v0, v1
    const/4 v1, 6
    if-ne v0, v1, :L15
  .line 220
    iget v0, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->ballX:F
    sub-float v0, v2, v0
    iget v1, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->ballY:F
    sub-float v1, v3, v1
    const/high16 v4, 0x41900000
    iget v5, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->d:F
    mul-float/2addr v4, v5
    iget v5, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->scale:F
    div-float/2addr v4, v5
  .line 221
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v5
    cmpl-float v5, v5, v4
    if-gez v5, :L10
    invoke-static { v1 }, Ljava/lang/Math;->abs(F)F
    move-result v5
    cmpl-float v4, v5, v4
    if-ltz v4, :L8
  :L10
  .line 222
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v4
    invoke-static { v1 }, Ljava/lang/Math;->abs(F)F
    move-result v5
    cmpl-float v4, v4, v5
    if-lez v4, :L13
    cmpl-float v0, v0, v7
    if-lez v0, :L12
    const/16 v0, 22
  :L11
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->dpad(I)V
  .line 223
    iput v2, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->ballX:F
  .line 224
    iput v3, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->ballY:F
  .line 225
    iput-boolean v6, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->ballMoved:Z
    goto :L8
  :L12
  .line 222
    const/16 v0, 21
    goto :L11
  :L13
    cmpl-float v0, v1, v7
    if-lez v0, :L14
    const/16 v0, 20
    goto :L11
  :L14
    const/16 v0, 19
    goto :L11
  :L15
  .line 227
    iget-object v0, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->keys:[Landroid/graphics/RectF;
    iget v1, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->down:I
    aget-object v0, v0, v1
    invoke-virtual { v0, v2, v3 }, Landroid/graphics/RectF;->contains(FF)Z
    move-result v0
    if-nez v0, :L8
  .line 228
    iget-object v0, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->longPress:Ljava/lang/Runnable;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->removeCallbacks(Ljava/lang/Runnable;)Z
  .line 229
    iput v4, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->down:I
    goto :L8
  :L16
  .line 231
    if-ne v0, v6, :L19
  .line 232
    iget-object v0, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->longPress:Ljava/lang/Runnable;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->removeCallbacks(Ljava/lang/Runnable;)Z
  .line 233
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->longDone:Z
    if-nez v0, :L18
    iget-object v0, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->ids:[I
    iget v1, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->down:I
    aget v0, v0, v1
    const/4 v1, 6
    if-ne v0, v1, :L17
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->ballMoved:Z
    if-nez v0, :L18
  :L17
  .line 234
    iget-object v0, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->ids:[I
    iget v1, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->down:I
    aget v0, v0, v1
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->key(I)V
  :L18
  .line 236
    iput v4, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->down:I
    goto/16 :L8
  :L19
  .line 237
    const/4 v1, 3
    if-ne v0, v1, :L8
  .line 238
    iget-object v0, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->longPress:Ljava/lang/Runnable;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->removeCallbacks(Ljava/lang/Runnable;)Z
  .line 239
    iput v4, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->down:I
    goto/16 :L8
.end method
