.class public Lcom/techno/technoui/themes/common/glowpad/Ease$Quint;
.super Ljava/lang/Object;
.source "Ease.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/common/glowpad/Ease;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "Quint"
.end annotation

.field public final static easeIn:Landroid/animation/TimeInterpolator;

.field public final static easeInOut:Landroid/animation/TimeInterpolator;

.field public final static easeOut:Landroid/animation/TimeInterpolator;

.method static constructor <clinit>()V
  .registers 1
  .prologue
  .line 95
    new-instance v0, Lcom/techno/technoui/themes/common/glowpad/Ease$Quint$1;
    invoke-direct { v0 }, Lcom/techno/technoui/themes/common/glowpad/Ease$Quint$1;-><init>()V
    sput-object v0, Lcom/techno/technoui/themes/common/glowpad/Ease$Quint;->easeIn:Landroid/animation/TimeInterpolator;
  .line 100
    new-instance v0, Lcom/techno/technoui/themes/common/glowpad/Ease$Quint$2;
    invoke-direct { v0 }, Lcom/techno/technoui/themes/common/glowpad/Ease$Quint$2;-><init>()V
    sput-object v0, Lcom/techno/technoui/themes/common/glowpad/Ease$Quint;->easeOut:Landroid/animation/TimeInterpolator;
  .line 105
    new-instance v0, Lcom/techno/technoui/themes/common/glowpad/Ease$Quint$3;
    invoke-direct { v0 }, Lcom/techno/technoui/themes/common/glowpad/Ease$Quint$3;-><init>()V
    sput-object v0, Lcom/techno/technoui/themes/common/glowpad/Ease$Quint;->easeInOut:Landroid/animation/TimeInterpolator;
    return-void
.end method

.method constructor <init>()V
  .registers 1
  .prologue
  .line 94
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method
