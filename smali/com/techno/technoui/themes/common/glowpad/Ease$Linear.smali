.class public Lcom/techno/technoui/themes/common/glowpad/Ease$Linear;
.super Ljava/lang/Object;
.source "Ease.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/common/glowpad/Ease;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "Linear"
.end annotation

.field public final static easeNone:Landroid/animation/TimeInterpolator;

.method static constructor <clinit>()V
  .registers 1
  .prologue
  .line 27
    new-instance v0, Lcom/techno/technoui/themes/common/glowpad/Ease$Linear$1;
    invoke-direct { v0 }, Lcom/techno/technoui/themes/common/glowpad/Ease$Linear$1;-><init>()V
    sput-object v0, Lcom/techno/technoui/themes/common/glowpad/Ease$Linear;->easeNone:Landroid/animation/TimeInterpolator;
    return-void
.end method

.method constructor <init>()V
  .registers 1
  .prologue
  .line 26
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method
