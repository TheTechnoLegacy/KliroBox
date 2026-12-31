.class public Lcom/techno/technoui/themes/common/glowpad/Ease$Quad;
.super Ljava/lang/Object;
.source "Ease.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/common/glowpad/Ease;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "Quad"
.end annotation

.field public final static easeIn:Landroid/animation/TimeInterpolator;

.field public final static easeInOut:Landroid/animation/TimeInterpolator;

.field public final static easeOut:Landroid/animation/TimeInterpolator;

.method static constructor <clinit>()V
  .registers 1
  .prologue
  .line 55
    new-instance v0, Lcom/techno/technoui/themes/common/glowpad/Ease$Quad$1;
    invoke-direct { v0 }, Lcom/techno/technoui/themes/common/glowpad/Ease$Quad$1;-><init>()V
    sput-object v0, Lcom/techno/technoui/themes/common/glowpad/Ease$Quad;->easeIn:Landroid/animation/TimeInterpolator;
  .line 60
    new-instance v0, Lcom/techno/technoui/themes/common/glowpad/Ease$Quad$2;
    invoke-direct { v0 }, Lcom/techno/technoui/themes/common/glowpad/Ease$Quad$2;-><init>()V
    sput-object v0, Lcom/techno/technoui/themes/common/glowpad/Ease$Quad;->easeOut:Landroid/animation/TimeInterpolator;
  .line 65
    new-instance v0, Lcom/techno/technoui/themes/common/glowpad/Ease$Quad$3;
    invoke-direct { v0 }, Lcom/techno/technoui/themes/common/glowpad/Ease$Quad$3;-><init>()V
    sput-object v0, Lcom/techno/technoui/themes/common/glowpad/Ease$Quad;->easeInOut:Landroid/animation/TimeInterpolator;
    return-void
.end method

.method constructor <init>()V
  .registers 1
  .prologue
  .line 54
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method
