.class public Lcom/techno/technoui/themes/common/glowpad/Ease$Sine;
.super Ljava/lang/Object;
.source "Ease.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/common/glowpad/Ease;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "Sine"
.end annotation

.field public final static easeIn:Landroid/animation/TimeInterpolator;

.field public final static easeInOut:Landroid/animation/TimeInterpolator;

.field public final static easeOut:Landroid/animation/TimeInterpolator;

.method static constructor <clinit>()V
  .registers 1
  .prologue
  .line 115
    new-instance v0, Lcom/techno/technoui/themes/common/glowpad/Ease$Sine$1;
    invoke-direct { v0 }, Lcom/techno/technoui/themes/common/glowpad/Ease$Sine$1;-><init>()V
    sput-object v0, Lcom/techno/technoui/themes/common/glowpad/Ease$Sine;->easeIn:Landroid/animation/TimeInterpolator;
  .line 120
    new-instance v0, Lcom/techno/technoui/themes/common/glowpad/Ease$Sine$2;
    invoke-direct { v0 }, Lcom/techno/technoui/themes/common/glowpad/Ease$Sine$2;-><init>()V
    sput-object v0, Lcom/techno/technoui/themes/common/glowpad/Ease$Sine;->easeOut:Landroid/animation/TimeInterpolator;
  .line 125
    new-instance v0, Lcom/techno/technoui/themes/common/glowpad/Ease$Sine$3;
    invoke-direct { v0 }, Lcom/techno/technoui/themes/common/glowpad/Ease$Sine$3;-><init>()V
    sput-object v0, Lcom/techno/technoui/themes/common/glowpad/Ease$Sine;->easeInOut:Landroid/animation/TimeInterpolator;
    return-void
.end method

.method constructor <init>()V
  .registers 1
  .prologue
  .line 114
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method
