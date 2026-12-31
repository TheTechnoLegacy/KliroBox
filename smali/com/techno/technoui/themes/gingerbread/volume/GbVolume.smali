.class public final Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;
.super Ljava/lang/Object;


# static fields
.field static inst:Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;


# instance fields
.field add:Landroid/widget/TextView;

.field final am:Landroid/media/AudioManager;

.field attached:Z

.field final beepR:Ljava/lang/Runnable;

.field big:Landroid/widget/ImageView;

.field final d:F

.field fyMode:Z

.field final h:Landroid/os/Handler;

.field final hideR:Ljava/lang/Runnable;

.field level:Landroid/widget/ProgressBar;

.field msg:Landroid/widget/TextView;

.field root:Landroid/widget/LinearLayout;

.field small:Landroid/widget/ImageView;

.field final stopR:Ljava/lang/Runnable;

.field stream:I

.field final svc:Landroid/accessibilityservice/AccessibilityService;

.field tone:Landroid/media/ToneGenerator;

.field final vibR:Ljava/lang/Runnable;

.field final wm:Landroid/view/WindowManager;


# direct methods
.method constructor <init>(Landroid/accessibilityservice/AccessibilityService;)V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->svc:Landroid/accessibilityservice/AccessibilityService;

    const-string v0, "window"

    invoke-virtual {p1, v0}, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->wm:Landroid/view/WindowManager;

    const-string v0, "audio"

    invoke-virtual {p1, v0}, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->am:Landroid/media/AudioManager;

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->h:Landroid/os/Handler;

    invoke-virtual {p1}, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->d:F

    new-instance v0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume$R;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume$R;-><init>(Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;I)V

    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->hideR:Ljava/lang/Runnable;

    new-instance v0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume$R;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume$R;-><init>(Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;I)V

    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->beepR:Ljava/lang/Runnable;

    new-instance v0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume$R;

    const/4 v1, 0x2

    invoke-direct {v0, p0, v1}, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume$R;-><init>(Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;I)V

    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->stopR:Ljava/lang/Runnable;

    new-instance v0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume$R;

    const/4 v1, 0x3

    invoke-direct {v0, p0, v1}, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume$R;-><init>(Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;I)V

    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->vibR:Ljava/lang/Runnable;

    return-void
.end method

.method public static onKey(Landroid/accessibilityservice/AccessibilityService;Landroid/view/KeyEvent;Z)Z
    .locals 4

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_4

    sget-object v0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->inst:Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;

    if-eqz v0, :cond_0

    iget-boolean v1, v0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->fyMode:Z

    if-eq v1, p2, :cond_0

    invoke-virtual {v0}, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->remove()V

    const/4 v0, 0x0

    sput-object v0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->inst:Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;

    :cond_0
    sget-object v0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->inst:Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;

    if-eqz v0, :cond_1

    iget-object v1, v0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->svc:Landroid/accessibilityservice/AccessibilityService;

    if-eq v1, p0, :cond_2

    :cond_1
    new-instance v0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;

    invoke-direct {v0, p0}, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;-><init>(Landroid/accessibilityservice/AccessibilityService;)V

    iput-boolean p2, v0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->fyMode:Z

    sput-object v0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->inst:Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;

    :cond_2
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v1

    const/16 v2, 0x18

    const/4 v3, 0x1

    if-eq v1, v2, :cond_3

    const/4 v3, -0x1

    :cond_3
    invoke-virtual {v0, v3}, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->adjust(I)V

    :cond_4
    const/4 v0, 0x1

    return v0
.end method


# virtual methods
.method adjust(I)V
    .locals 6

    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->am:Landroid/media/AudioManager;

    invoke-virtual {v0}, Landroid/media/AudioManager;->getRingerMode()I

    move-result v4

    invoke-virtual {v0}, Landroid/media/AudioManager;->getMode()I

    move-result v1

    const/4 v2, 0x2

    if-eq v1, v2, :cond_0

    const/4 v2, 0x3

    if-ne v1, v2, :cond_1

    :cond_0
    const/4 v1, 0x0

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Landroid/media/AudioManager;->isMusicActive()Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v1, 0x3

    goto :goto_0

    :cond_2
    const/4 v1, 0x2

    :goto_0
    iput v1, p0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->stream:I

    const/4 v2, 0x0

    :try_start_0
    invoke-virtual {v0, v1, p1, v2}, Landroid/media/AudioManager;->adjustStreamVolume(III)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :goto_1
    invoke-virtual {p0}, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->show()V

    iget v1, p0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->stream:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_4

    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->am:Landroid/media/AudioManager;

    invoke-virtual {v0}, Landroid/media/AudioManager;->getRingerMode()I

    move-result v0

    iget-object v3, p0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->h:Landroid/os/Handler;

    if-ne v0, v2, :cond_3

    iget-object v5, p0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->beepR:Ljava/lang/Runnable;

    invoke-virtual {v3, v5}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const-wide/16 v1, 0x12c

    invoke-virtual {v3, v5, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_2

    :cond_3
    const/4 v1, 0x1

    if-ne v0, v1, :cond_4

    if-eq v4, v1, :cond_4

    iget-object v5, p0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->vibR:Ljava/lang/Runnable;

    const-wide/16 v1, 0x12c

    invoke-virtual {v3, v5, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_4
    :goto_2
    return-void

    :catch_0
    move-exception v2

    goto :goto_1
.end method

.method beep()V
    .locals 4

    invoke-virtual {p0}, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->stopBeep()V

    :try_start_0
    new-instance v0, Landroid/media/ToneGenerator;

    iget v1, p0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->stream:I

    const/16 v2, 0x64

    invoke-direct {v0, v1, v2}, Landroid/media/ToneGenerator;-><init>(II)V

    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->tone:Landroid/media/ToneGenerator;

    const/16 v1, 0x1c

    invoke-virtual {v0, v1}, Landroid/media/ToneGenerator;->startTone(I)Z

    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->h:Landroid/os/Handler;

    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->stopR:Ljava/lang/Runnable;

    const-wide/16 v2, 0x96

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method build()V
    .locals 12

    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->root:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v9, p0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->svc:Landroid/accessibilityservice/AccessibilityService;

    const/high16 v0, 0x41600000    # 14.0f

    invoke-virtual {p0, v0}, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->dp(F)I

    move-result v8

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    const v1, 0x7f02033e

    iget-boolean v2, p0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->fyMode:Z

    if-eqz v2, :cond_1

    const v1, 0x7f020346

    :cond_1
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->root:Landroid/widget/LinearLayout;

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, v9}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->small:Landroid/widget/ImageView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v3, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v5, 0x40c00000    # 6.0f

    invoke-virtual {p0, v5}, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->dp(F)I

    move-result v5

    const/4 v6, 0x0

    invoke-virtual {v3, v6, v6, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v9}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x2

    const/high16 v7, 0x41900000    # 18.0f

    invoke-virtual {v2, v5, v7}, Landroid/widget/TextView;->setTextSize(IF)V

    const/4 v7, -0x1

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setTextColor(I)V

    iput-object v2, p0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->msg:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v6, v8, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v9}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 v7, 0x41600000    # 14.0f

    invoke-virtual {v2, v5, v7}, Landroid/widget/TextView;->setTextSize(IF)V

    const v7, -0x414142

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v7, 0x8

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setVisibility(I)V

    iput-object v2, p0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->add:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, v9}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->big:Landroid/widget/ImageView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v6, v8, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/ProgressBar;

    const v7, 0x1010078

    invoke-direct {v2, v9, v6, v7}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    invoke-virtual {v9}, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    const v7, 0x7f020345

    invoke-virtual {v10, v7}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v10

    invoke-virtual {v2, v6}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    invoke-virtual {v2, v10}, Landroid/widget/ProgressBar;->setProgressDrawable(Landroid/graphics/drawable/Drawable;)V

    const/4 v11, 0x0

    invoke-virtual {v2, v11}, Landroid/widget/ProgressBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    invoke-virtual {v2, v11}, Landroid/widget/ProgressBar;->setProgressBackgroundTintList(Landroid/content/res/ColorStateList;)V

    iput-object v2, p0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->level:Landroid/widget/ProgressBar;

    const/high16 v7, 0x43480000    # 200.0f

    invoke-virtual {p0, v7}, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->dp(F)I

    move-result v7

    const/high16 v10, 0x41a00000    # 20.0f

    invoke-virtual {p0, v10}, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->dp(F)I

    move-result v10

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v7, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v7, 0x41c80000    # 25.0f

    invoke-virtual {p0, v7}, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->dp(F)I

    move-result v7

    invoke-virtual {v3, v7, v8, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method dp(F)I
    .locals 1

    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->d:F

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method icon(Landroid/widget/ImageView;I)V
    .locals 0

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method

.method params()Landroid/view/WindowManager$LayoutParams;
    .locals 7

    new-instance v1, Landroid/view/WindowManager$LayoutParams;

    const/4 v2, -0x2

    const/4 v3, -0x2

    const/16 v4, 0x7f0

    const/16 v5, 0x18

    const/4 v6, -0x3

    invoke-direct/range {v1 .. v6}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    const/16 v0, 0x31

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    const/4 v0, 0x0

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    const v0, 0x1030004

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->windowAnimations:I

    return-object v1
.end method

.method remove()V
    .locals 2

    iget-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->attached:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->attached:Z

    :try_start_0
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->root:Landroid/widget/LinearLayout;

    invoke-interface {v0, v1}, Landroid/view/ViewManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method show()V
    .locals 5

    invoke-virtual {p0}, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->build()V

    invoke-virtual {p0}, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->update()V

    iget-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->attached:Z

    if-nez v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->root:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->params()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/view/ViewManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->attached:Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->h:Landroid/os/Handler;

    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->hideR:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const-wide/16 v2, 0x7d0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method stopBeep()V
    .locals 2

    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->tone:Landroid/media/ToneGenerator;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->tone:Landroid/media/ToneGenerator;

    :try_start_0
    invoke-virtual {v0}, Landroid/media/ToneGenerator;->stopTone()V

    invoke-virtual {v0}, Landroid/media/ToneGenerator;->release()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method update()V
    .locals 9

    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->am:Landroid/media/AudioManager;

    iget v1, p0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->stream:I

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->getStreamMaxVolume(I)I

    move-result v2

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v3

    const-string v4, "Media volume"

    const/4 v5, 0x0

    iget-object v6, p0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->small:Landroid/widget/ImageView;

    iget-object v7, p0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->big:Landroid/widget/ImageView;

    const/4 v8, 0x2

    if-ne v1, v8, :cond_3

    const-string v4, "Ringer volume"

    const/16 v8, 0x8

    invoke-virtual {v6, v8}, Landroid/widget/ImageView;->setVisibility(I)V

    const/4 v8, 0x0

    invoke-virtual {v7, v8}, Landroid/widget/ImageView;->setVisibility(I)V

    invoke-virtual {v0}, Landroid/media/AudioManager;->getRingerMode()I

    move-result v8

    const v0, 0x7f02033f

    if-nez v8, :cond_0

    const v0, 0x7f020340

    goto :goto_0

    :cond_0
    const/4 v6, 0x1

    if-ne v8, v6, :cond_1

    const v0, 0x7f020341

    :cond_1
    :goto_0
    invoke-virtual {p0, v7, v0}, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->icon(Landroid/widget/ImageView;I)V

    iget-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->fyMode:Z

    if-nez v0, :cond_7

    :try_start_0
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->svc:Landroid/accessibilityservice/AccessibilityService;

    const/4 v6, 0x1

    invoke-static {v0, v6}, Landroid/media/RingtoneManager;->getActualDefaultRingtoneUri(Landroid/content/Context;I)Landroid/net/Uri;

    move-result-object v0

    if-nez v0, :cond_2

    const-string v5, "Silent ringtone selected"
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_2
    goto :goto_2

    :cond_3
    if-nez v1, :cond_4

    add-int/lit8 v3, v3, 0x1

    add-int/lit8 v2, v2, 0x1

    const-string v4, "In-call volume"

    goto :goto_1

    :cond_4
    invoke-virtual {v0}, Landroid/media/AudioManager;->isBluetoothA2dpOn()Z

    move-result v8

    if-eqz v8, :cond_5

    const-string v5, "Playing through Bluetooth"

    const/16 v8, 0x8

    invoke-virtual {v6, v8}, Landroid/widget/ImageView;->setVisibility(I)V

    const/4 v8, 0x0

    invoke-virtual {v7, v8}, Landroid/widget/ImageView;->setVisibility(I)V

    const v0, 0x7f020344

    invoke-virtual {p0, v7, v0}, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->icon(Landroid/widget/ImageView;I)V

    goto :goto_2

    :cond_5
    :goto_1
    const/16 v8, 0x8

    invoke-virtual {v7, v8}, Landroid/widget/ImageView;->setVisibility(I)V

    const/4 v8, 0x0

    invoke-virtual {v6, v8}, Landroid/widget/ImageView;->setVisibility(I)V

    const v0, 0x7f020342

    if-nez v3, :cond_6

    const v0, 0x7f020343

    :cond_6
    invoke-virtual {p0, v6, v0}, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->icon(Landroid/widget/ImageView;I)V

    :cond_7
    :goto_2
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->msg:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->add:Landroid/widget/TextView;

    if-nez v5, :cond_8

    const/16 v6, 0x8

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_3

    :cond_8
    const/4 v6, 0x0

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setVisibility(I)V

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_3
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->level:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v2}, Landroid/widget/ProgressBar;->setMax(I)V

    invoke-virtual {v0, v3}, Landroid/widget/ProgressBar;->setProgress(I)V

    return-void
.end method

.method vibrate()V
    .locals 4

    :try_start_0
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->svc:Landroid/accessibilityservice/AccessibilityService;

    const-string v1, "vibrator"

    invoke-virtual {v0, v1}, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Vibrator;

    const-wide/16 v1, 0x12c

    invoke-virtual {v0, v1, v2}, Landroid/os/Vibrator;->vibrate(J)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method
