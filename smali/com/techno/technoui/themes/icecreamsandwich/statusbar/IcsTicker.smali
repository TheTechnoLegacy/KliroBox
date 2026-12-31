.class public Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;
.super Ljava/lang/Object;
.source "IcsTicker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Listener;,
        Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Segment;
    }
.end annotation


# static fields
.field private static final ICON_SCALE:F = 0.75f

.field private static final TICKER_SEGMENT_DELAY:I = 0xbb8


# instance fields
.field private final advanceTicker:Ljava/lang/Runnable;

.field private final context:Landroid/content/Context;

.field private final handler:Landroid/os/Handler;

.field private final iconSwitcher:Landroid/widget/ImageSwitcher;

.field private final listener:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Listener;

.field private final paint:Landroid/text/TextPaint;

.field private final segments:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Segment;",
            ">;"
        }
    .end annotation
.end field

.field private final textSwitcher:Landroid/widget/TextSwitcher;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/widget/ImageSwitcher;Landroid/widget/TextSwitcher;Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Listener;)V
    .locals 3

    .prologue
    const/high16 v2, 0x3f400000    # 0.75f

    .line 136
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->handler:Landroid/os/Handler;

    .line 38
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->segments:Ljava/util/ArrayList;

    .line 240
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$1;

    invoke-direct {v0, p0}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$1;-><init>(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;)V

    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->advanceTicker:Ljava/lang/Runnable;

    .line 137
    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->context:Landroid/content/Context;

    .line 138
    iput-object p4, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->listener:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Listener;

    .line 140
    iput-object p2, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->iconSwitcher:Landroid/widget/ImageSwitcher;

    .line 141
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->iconSwitcher:Landroid/widget/ImageSwitcher;

    invoke-static {p1}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->pushUpIn(Landroid/content/Context;)Landroid/view/animation/Animation;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageSwitcher;->setInAnimation(Landroid/view/animation/Animation;)V

    .line 142
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->iconSwitcher:Landroid/widget/ImageSwitcher;

    invoke-static {p1}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->pushUpOut(Landroid/content/Context;)Landroid/view/animation/Animation;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageSwitcher;->setOutAnimation(Landroid/view/animation/Animation;)V

    .line 143
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->iconSwitcher:Landroid/widget/ImageSwitcher;

    invoke-virtual {v0, v2}, Landroid/widget/ImageSwitcher;->setScaleX(F)V

    .line 144
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->iconSwitcher:Landroid/widget/ImageSwitcher;

    invoke-virtual {v0, v2}, Landroid/widget/ImageSwitcher;->setScaleY(F)V

    .line 146
    iput-object p3, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->textSwitcher:Landroid/widget/TextSwitcher;

    .line 147
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->textSwitcher:Landroid/widget/TextSwitcher;

    invoke-static {p1}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->pushUpIn(Landroid/content/Context;)Landroid/view/animation/Animation;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextSwitcher;->setInAnimation(Landroid/view/animation/Animation;)V

    .line 148
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->textSwitcher:Landroid/widget/TextSwitcher;

    invoke-static {p1}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->pushUpOut(Landroid/content/Context;)Landroid/view/animation/Animation;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextSwitcher;->setOutAnimation(Landroid/view/animation/Animation;)V

    .line 151
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->textSwitcher:Landroid/widget/TextSwitcher;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextSwitcher;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 152
    invoke-virtual {v0}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v0

    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->paint:Landroid/text/TextPaint;

    .line 153
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;)Landroid/widget/TextSwitcher;
    .locals 1

    .prologue
    .line 25
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->textSwitcher:Landroid/widget/TextSwitcher;

    return-object v0
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;)Landroid/content/Context;
    .locals 1

    .prologue
    .line 25
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->context:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;)Landroid/text/TextPaint;
    .locals 1

    .prologue
    .line 25
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->paint:Landroid/text/TextPaint;

    return-object v0
.end method

.method static synthetic access$300(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;)Ljava/util/ArrayList;
    .locals 1

    .prologue
    .line 25
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->segments:Ljava/util/ArrayList;

    return-object v0
.end method

.method static synthetic access$400(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;)Landroid/widget/ImageSwitcher;
    .locals 1

    .prologue
    .line 25
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->iconSwitcher:Landroid/widget/ImageSwitcher;

    return-object v0
.end method

.method static synthetic access$500(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;)V
    .locals 0

    .prologue
    .line 25
    invoke-direct {p0}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->scheduleAdvance()V

    return-void
.end method

.method static synthetic access$600(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;)Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Listener;
    .locals 1

    .prologue
    .line 25
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->listener:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Listener;

    return-object v0
.end method

.method public static fadeIn(Landroid/content/Context;)Landroid/view/animation/Animation;
    .locals 4

    .prologue
    .line 307
    new-instance v0, Landroid/view/animation/AlphaAnimation;

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    .line 308
    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/view/animation/AlphaAnimation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    .line 309
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x10e0002

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    int-to-long v2, v1

    invoke-virtual {v0, v2, v3}, Landroid/view/animation/AlphaAnimation;->setDuration(J)V

    .line 310
    return-object v0
.end method

.method public static fadeOut(Landroid/content/Context;)Landroid/view/animation/Animation;
    .locals 4

    .prologue
    .line 314
    new-instance v0, Landroid/view/animation/AlphaAnimation;

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    .line 315
    new-instance v1, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/view/animation/AlphaAnimation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    .line 316
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x10e0001

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    int-to-long v2, v1

    invoke-virtual {v0, v2, v3}, Landroid/view/animation/AlphaAnimation;->setDuration(J)V

    .line 317
    return-object v0
.end method

.method private loadIcon(Landroid/service/notification/StatusBarNotification;)Landroid/graphics/drawable/Drawable;
    .locals 3

    .prologue
    .line 273
    :try_start_0
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->context:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;

    move-result-object v0

    .line 274
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v1

    iget v1, v1, Landroid/app/Notification;->icon:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 275
    if-eqz v0, :cond_0

    .line 276
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 277
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v1

    iget v1, v1, Landroid/app/Notification;->iconLevel:I

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setLevel(I)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 281
    :cond_0
    :goto_0
    return-object v0

    .line 280
    :catch_0
    move-exception v0

    .line 281
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private static push(Landroid/content/Context;FFFF)Landroid/view/animation/Animation;
    .locals 11

    .prologue
    const/4 v5, 0x2

    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 288
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v3, 0x10e0002

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v9

    .line 289
    new-instance v10, Landroid/view/animation/AnimationSet;

    invoke-direct {v10, v1}, Landroid/view/animation/AnimationSet;-><init>(Z)V

    .line 290
    new-instance v0, Landroid/view/animation/TranslateAnimation;

    move v3, v1

    move v4, v2

    move v6, p1

    move v7, v5

    move v8, p2

    invoke-direct/range {v0 .. v8}, Landroid/view/animation/TranslateAnimation;-><init>(IFIFIFIF)V

    .line 293
    int-to-long v2, v9

    invoke-virtual {v0, v2, v3}, Landroid/view/animation/TranslateAnimation;->setDuration(J)V

    .line 294
    new-instance v1, Landroid/view/animation/AlphaAnimation;

    invoke-direct {v1, p3, p4}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    .line 295
    int-to-long v2, v9

    invoke-virtual {v1, v2, v3}, Landroid/view/animation/AlphaAnimation;->setDuration(J)V

    .line 296
    invoke-virtual {v10, v0}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 297
    invoke-virtual {v10, v1}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 298
    return-object v10
.end method

.method public static pushDownIn(Landroid/content/Context;)Landroid/view/animation/Animation;
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 303
    const/high16 v0, -0x40800000    # -1.0f

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p0, v0, v2, v2, v1}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->push(Landroid/content/Context;FFFF)Landroid/view/animation/Animation;

    move-result-object v0

    return-object v0
.end method

.method public static pushDownOut(Landroid/content/Context;)Landroid/view/animation/Animation;
    .locals 2

    .prologue
    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v0, 0x0

    .line 304
    invoke-static {p0, v0, v1, v1, v0}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->push(Landroid/content/Context;FFFF)Landroid/view/animation/Animation;

    move-result-object v0

    return-object v0
.end method

.method public static pushUpIn(Landroid/content/Context;)Landroid/view/animation/Animation;
    .locals 2

    .prologue
    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v0, 0x0

    .line 301
    invoke-static {p0, v1, v0, v0, v1}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->push(Landroid/content/Context;FFFF)Landroid/view/animation/Animation;

    move-result-object v0

    return-object v0
.end method

.method public static pushUpOut(Landroid/content/Context;)Landroid/view/animation/Animation;
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 302
    const/high16 v0, -0x40800000    # -1.0f

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p0, v2, v0, v1, v2}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->push(Landroid/content/Context;FFFF)Landroid/view/animation/Animation;

    move-result-object v0

    return-object v0
.end method

.method private scheduleAdvance()V
    .locals 4

    .prologue
    .line 267
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->advanceTicker:Ljava/lang/Runnable;

    const-wide/16 v2, 0xbb8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 268
    return-void
.end method


# virtual methods
.method public addEntry(Landroid/service/notification/StatusBarNotification;)V
    .locals 1

    .prologue
    .line 156
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v0

    iget-object v0, v0, Landroid/app/Notification;->tickerText:Ljava/lang/CharSequence;

    invoke-virtual {p0, p1, v0}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->addEntry(Landroid/service/notification/StatusBarNotification;Ljava/lang/CharSequence;)V

    .line 157
    return-void
.end method

.method public addEntry(Landroid/service/notification/StatusBarNotification;Ljava/lang/CharSequence;)V
    .locals 7

    .prologue
    const/4 v2, 0x0

    .line 161
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v1

    .line 162
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->segments:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    .line 167
    if-lez v3, :cond_1

    .line 168
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->segments:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Segment;

    .line 169
    iget-object v4, v0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Segment;->notification:Landroid/service/notification/StatusBarNotification;

    invoke-virtual {v4}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v4

    .line 170
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object v5

    iget-object v6, v0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Segment;->notification:Landroid/service/notification/StatusBarNotification;

    invoke-virtual {v6}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    iget v5, v1, Landroid/app/Notification;->icon:I

    iget v6, v4, Landroid/app/Notification;->icon:I

    if-ne v5, v6, :cond_1

    iget v1, v1, Landroid/app/Notification;->iconLevel:I

    iget v4, v4, Landroid/app/Notification;->iconLevel:I

    if-ne v1, v4, :cond_1

    iget-object v0, v0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Segment;->text:Ljava/lang/CharSequence;

    .line 173
    invoke-static {v0, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 208
    :cond_0
    :goto_0
    return-void

    .line 178
    :cond_1
    invoke-direct {p0, p1}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->loadIcon(Landroid/service/notification/StatusBarNotification;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 179
    new-instance v4, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Segment;

    invoke-direct {v4, p0, p1, v0, p2}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Segment;-><init>(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;Landroid/service/notification/StatusBarNotification;Landroid/graphics/drawable/Drawable;Ljava/lang/CharSequence;)V

    move v1, v2

    .line 182
    :goto_1
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->segments:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v1, v0, :cond_3

    .line 183
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->segments:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Segment;

    .line 184
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getId()I

    move-result v5

    iget-object v6, v0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Segment;->notification:Landroid/service/notification/StatusBarNotification;

    invoke-virtual {v6}, Landroid/service/notification/StatusBarNotification;->getId()I

    move-result v6

    if-ne v5, v6, :cond_2

    .line 185
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object v5

    iget-object v0, v0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Segment;->notification:Landroid/service/notification/StatusBarNotification;

    invoke-virtual {v0}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 187
    iget-object v5, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->segments:Ljava/util/ArrayList;

    add-int/lit8 v0, v1, -0x1

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move v1, v0

    .line 182
    :cond_2
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1

    .line 191
    :cond_3
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->segments:Ljava/util/ArrayList;

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 193
    if-nez v3, :cond_0

    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->segments:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 194
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->segments:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Segment;

    .line 195
    iput-boolean v2, v0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Segment;->first:Z

    .line 197
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->iconSwitcher:Landroid/widget/ImageSwitcher;

    invoke-virtual {v1, v2}, Landroid/widget/ImageSwitcher;->setAnimateFirstView(Z)V

    .line 198
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->iconSwitcher:Landroid/widget/ImageSwitcher;

    invoke-virtual {v1}, Landroid/widget/ImageSwitcher;->reset()V

    .line 199
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->iconSwitcher:Landroid/widget/ImageSwitcher;

    iget-object v3, v0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Segment;->icon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, v3}, Landroid/widget/ImageSwitcher;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 201
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->textSwitcher:Landroid/widget/TextSwitcher;

    invoke-virtual {v1, v2}, Landroid/widget/TextSwitcher;->setAnimateFirstView(Z)V

    .line 202
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->textSwitcher:Landroid/widget/TextSwitcher;

    invoke-virtual {v1}, Landroid/widget/TextSwitcher;->reset()V

    .line 203
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->textSwitcher:Landroid/widget/TextSwitcher;

    invoke-virtual {v0}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Segment;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextSwitcher;->setText(Ljava/lang/CharSequence;)V

    .line 205
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->listener:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Listener;

    invoke-interface {v0}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Listener;->tickerStarting()V

    .line 206
    invoke-direct {p0}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->scheduleAdvance()V

    goto/16 :goto_0
.end method

.method public cancel()V
    .locals 2

    .prologue
    .line 228
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->advanceTicker:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 229
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->segments:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 230
    return-void
.end method

.method public halt()V
    .locals 2

    .prologue
    .line 221
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->advanceTicker:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 222
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->segments:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 223
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->listener:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Listener;

    invoke-interface {v0}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Listener;->tickerHalting()V

    .line 224
    return-void
.end method

.method public reflowText()V
    .locals 2

    .prologue
    .line 233
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->segments:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 234
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->segments:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Segment;

    .line 235
    invoke-virtual {v0}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Segment;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    .line 236
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->textSwitcher:Landroid/widget/TextSwitcher;

    invoke-virtual {v1, v0}, Landroid/widget/TextSwitcher;->setCurrentText(Ljava/lang/CharSequence;)V

    .line 238
    :cond_0
    return-void
.end method

.method public removeEntry(Landroid/service/notification/StatusBarNotification;)V
    .locals 4

    .prologue
    .line 211
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->segments:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v1, v0

    :goto_0
    if-ltz v1, :cond_1

    .line 212
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->segments:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Segment;

    .line 213
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getId()I

    move-result v2

    iget-object v3, v0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Segment;->notification:Landroid/service/notification/StatusBarNotification;

    invoke-virtual {v3}, Landroid/service/notification/StatusBarNotification;->getId()I

    move-result v3

    if-ne v2, v3, :cond_0

    .line 214
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object v2

    iget-object v0, v0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Segment;->notification:Landroid/service/notification/StatusBarNotification;

    invoke-virtual {v0}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 215
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->segments:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 211
    :cond_0
    add-int/lit8 v0, v1, -0x1

    move v1, v0

    goto :goto_0

    .line 218
    :cond_1
    return-void
.end method
