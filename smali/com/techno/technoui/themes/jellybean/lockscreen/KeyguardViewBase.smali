.class public abstract Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewBase;
.super Landroid/widget/FrameLayout;
.source "KeyguardViewBase.java"

.field private final static BACKGROUND_COLOR:I = 1879048192

.field private final static mBackgroundDrawable:Landroid/graphics/drawable/Drawable;

.field protected mViewMediatorCallback:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewMediator$ViewMediatorCallback;

.method static constructor <clinit>()V
  .registers 1
  .prologue
  .line 22
    new-instance v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewBase$1;
    invoke-direct { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewBase$1;-><init>()V
    sput-object v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewBase;->mBackgroundDrawable:Landroid/graphics/drawable/Drawable;
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
  .prologue
  .line 43
    const/4 v0, 0
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewBase;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 44
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 3
  .prologue
  .line 47
    invoke-direct { p0, p1, p2 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 48
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewBase;->resetBackground()V
  .line 49
    return-void
.end method

.method public abstract cleanUp()V
.end method

.method public abstract getUserActivityTimeout()J
.end method

.method public abstract onScreenTurnedOff()V
.end method

.method public abstract onScreenTurnedOn()V
.end method

.method public abstract reset()V
.end method

.method public resetBackground()V
  .registers 2
  .prologue
  .line 52
    sget-object v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewBase;->mBackgroundDrawable:Landroid/graphics/drawable/Drawable;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewBase;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 53
    return-void
.end method

.method public setViewMediatorCallback(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewMediator$ViewMediatorCallback;)V
  .registers 2
  .prologue
  .line 72
    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewBase;->mViewMediatorCallback:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewMediator$ViewMediatorCallback;
  .line 73
    return-void
.end method

.method public abstract show()V
.end method

.method public abstract verifyUnlock()V
.end method

.method public abstract wakeWhenReadyTq(I)V
.end method
