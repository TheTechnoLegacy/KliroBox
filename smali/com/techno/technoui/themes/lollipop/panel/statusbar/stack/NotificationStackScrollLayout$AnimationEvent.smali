.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;
.super Ljava/lang/Object;
.source "NotificationStackScrollLayout.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "AnimationEvent"
.end annotation

.field final static ANIMATION_TYPE_ACTIVATED_CHILD:I = 6

.field final static ANIMATION_TYPE_ADD:I = 0

.field final static ANIMATION_TYPE_CHANGE_POSITION:I = 8

.field final static ANIMATION_TYPE_DARK:I = 9

.field final static ANIMATION_TYPE_DIMMED:I = 7

.field final static ANIMATION_TYPE_EVERYTHING:I = 13

.field final static ANIMATION_TYPE_GO_TO_FULL_SHADE:I = 10

.field final static ANIMATION_TYPE_HIDE_SENSITIVE:I = 11

.field final static ANIMATION_TYPE_REMOVE:I = 1

.field final static ANIMATION_TYPE_REMOVE_SWIPED_OUT:I = 2

.field final static ANIMATION_TYPE_SNAP_BACK:I = 5

.field final static ANIMATION_TYPE_START_DRAG:I = 4

.field final static ANIMATION_TYPE_TOP_PADDING_CHANGED:I = 3

.field final static ANIMATION_TYPE_VIEW_RESIZE:I = 12

.field final static DARK_ANIMATION_ORIGIN_INDEX_ABOVE:I = -1

.field final static DARK_ANIMATION_ORIGIN_INDEX_BELOW:I = -2

.field static FILTERS:[Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;

.field static LENGTHS:[I

.field final animationType:I

.field final changingView:Landroid/view/View;

.field darkAnimationOriginIndex:I

.field final eventStartTime:J

.field final filter:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;

.field final length:J

.field viewAfterChangingView:Landroid/view/View;

.method static constructor <clinit>()V
  .registers 4
  .prologue
    const/16 v3, 14
  .line 2461
    new-array v0, v3, [Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    const/4 v1, 0
    new-instance v2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    invoke-direct { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;-><init>()V
  .line 2465
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateAlpha()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
  .line 2466
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateHeight()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
  .line 2467
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateTopInset()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
  .line 2468
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateY()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
  .line 2469
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateZ()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
  .line 2470
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->hasDelays()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
    aput-object v2, v0, v1
    const/4 v1, 1
    new-instance v2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    invoke-direct { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;-><init>()V
  .line 2474
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateAlpha()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
  .line 2475
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateHeight()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
  .line 2476
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateTopInset()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
  .line 2477
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateY()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
  .line 2478
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateZ()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
  .line 2479
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->hasDelays()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
    aput-object v2, v0, v1
    const/4 v1, 2
    new-instance v2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    invoke-direct { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;-><init>()V
  .line 2483
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateAlpha()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
  .line 2484
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateHeight()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
  .line 2485
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateTopInset()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
  .line 2486
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateY()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
  .line 2487
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateZ()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
  .line 2488
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->hasDelays()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
    aput-object v2, v0, v1
    const/4 v1, 3
    new-instance v2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    invoke-direct { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;-><init>()V
  .line 2492
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateAlpha()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
  .line 2493
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateHeight()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
  .line 2494
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateTopInset()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
  .line 2495
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateY()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
  .line 2496
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateDimmed()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
  .line 2497
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateScale()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
  .line 2498
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateZ()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
    aput-object v2, v0, v1
    const/4 v1, 4
    new-instance v2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    invoke-direct { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;-><init>()V
  .line 2502
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateAlpha()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
    aput-object v2, v0, v1
    const/4 v1, 5
    new-instance v2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    invoke-direct { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;-><init>()V
  .line 2506
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateAlpha()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
  .line 2507
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateHeight()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
    aput-object v2, v0, v1
    const/4 v1, 6
    new-instance v2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    invoke-direct { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;-><init>()V
  .line 2511
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateScale()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
  .line 2512
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateAlpha()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
    aput-object v2, v0, v1
    const/4 v1, 7
    new-instance v2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    invoke-direct { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;-><init>()V
  .line 2516
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateY()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
  .line 2517
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateScale()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
  .line 2518
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateDimmed()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
    aput-object v2, v0, v1
    const/16 v1, 8
    new-instance v2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    invoke-direct { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;-><init>()V
  .line 2522
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateAlpha()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
  .line 2523
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateHeight()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
  .line 2524
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateTopInset()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
  .line 2525
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateY()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
  .line 2526
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateZ()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
    aput-object v2, v0, v1
    const/16 v1, 9
    new-instance v2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    invoke-direct { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;-><init>()V
  .line 2530
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateDark()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
  .line 2531
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->hasDelays()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
    aput-object v2, v0, v1
    const/16 v1, 10
    new-instance v2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    invoke-direct { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;-><init>()V
  .line 2535
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateAlpha()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
  .line 2536
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateHeight()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
  .line 2537
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateTopInset()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
  .line 2538
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateY()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
  .line 2539
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateDimmed()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
  .line 2540
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateScale()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
  .line 2541
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateZ()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
  .line 2542
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->hasDelays()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
    aput-object v2, v0, v1
    const/16 v1, 11
    new-instance v2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    invoke-direct { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;-><init>()V
  .line 2546
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateHideSensitive()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
    aput-object v2, v0, v1
    const/16 v1, 12
    new-instance v2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    invoke-direct { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;-><init>()V
  .line 2550
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateAlpha()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
  .line 2551
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateHeight()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
  .line 2552
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateTopInset()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
  .line 2553
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateY()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
  .line 2554
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateZ()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
    aput-object v2, v0, v1
    const/16 v1, 13
    new-instance v2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    invoke-direct { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;-><init>()V
  .line 2558
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateAlpha()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
  .line 2559
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateDark()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
  .line 2560
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateScale()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
  .line 2561
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateDimmed()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
  .line 2562
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateHideSensitive()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
  .line 2563
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateHeight()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
  .line 2564
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateTopInset()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
  .line 2565
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateY()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
  .line 2566
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateZ()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    move-result-object v2
    aput-object v2, v0, v1
    sput-object v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;->FILTERS:[Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
  .line 2569
    new-array v0, v3, [I
    fill-array-data v0, :L0
    sput-object v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;->LENGTHS:[I
    return-void
  :L0
  .array-data 4
    0x1d0
    0x1d0
    0x168
    0x168
    0x168
    0x168
    0xdc
    0xdc
    0x168
    0x168
    0x1c0
    0x168
    0x168
    0x168
  .end array-data
.end method

.method constructor <init>(Landroid/view/View;I)V
  .registers 5
  .prologue
  .line 2641
    sget-object v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;->LENGTHS:[I
    aget v0, v0, p2
    int-to-long v0, v0
    invoke-direct { p0, p1, p2, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;-><init>(Landroid/view/View;IJ)V
  .line 2642
    return-void
.end method

.method constructor <init>(Landroid/view/View;IJ)V
  .registers 8
  .prologue
  .line 2644
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 2645
    invoke-static { }, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J
    move-result-wide v0
    iput-wide v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;->eventStartTime:J
  .line 2646
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;->changingView:Landroid/view/View;
  .line 2647
    iput p2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;->animationType:I
  .line 2648
    sget-object v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;->FILTERS:[Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    aget-object v0, v0, p2
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;->filter:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
  .line 2649
    iput-wide p3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;->length:J
  .line 2650
    return-void
.end method

.method static combineLength(Ljava/util/ArrayList;)J
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/ArrayList",
      "<",
      "Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;",
      ">;)J"
    }
  .end annotation
  .registers 9
  .prologue
  .line 2660
    const-wide/16 v2, 0
  .line 2661
    invoke-virtual { p0 }, Ljava/util/ArrayList;->size()I
    move-result v4
  .line 2662
    const/4 v0, 0
    move v1, v0
  :L0
    if-ge v1, v4, :L3
  .line 2663
    invoke-virtual { p0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;
  .line 2664
    iget-wide v6, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;->length:J
    invoke-static { v2, v3, v6, v7 }, Ljava/lang/Math;->max(JJ)J
    move-result-wide v2
  .line 2665
    iget v5, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;->animationType:I
    const/16 v6, 10
    if-ne v5, v6, :L2
  .line 2666
    iget-wide v0, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;->length:J
  :L1
  .line 2669
    return-wide v0
  :L2
  .line 2662
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L3
    move-wide v0, v2
  .line 2669
    goto :L1
.end method
