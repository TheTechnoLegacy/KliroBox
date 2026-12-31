.class public final enum Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;
.super Ljava/lang/Enum;
.source "CarrierText.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/common/lockscreen/CarrierText;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16410
  name = "StatusMode"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum",
    "<",
    "Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;

.field public final static enum NetworkLocked:Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;

.field public final static enum Normal:Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;

.field public final static enum SimLocked:Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;

.field public final static enum SimMissing:Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;

.field public final static enum SimMissingLocked:Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;

.field public final static enum SimNotReady:Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;

.field public final static enum SimPermDisabled:Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;

.field public final static enum SimPukLocked:Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;

.method private static synthetic $values()[Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;
  .registers 3
  .prologue
  .line 52
    const/16 v0, 8
    new-array v0, v0, [Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;
    const/4 v1, 0
    sget-object v2, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;->Normal:Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;
    aput-object v2, v0, v1
    const/4 v1, 1
    sget-object v2, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;->NetworkLocked:Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;
    aput-object v2, v0, v1
    const/4 v1, 2
    sget-object v2, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;->SimMissing:Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;
    aput-object v2, v0, v1
    const/4 v1, 3
    sget-object v2, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;->SimMissingLocked:Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;
    aput-object v2, v0, v1
    const/4 v1, 4
    sget-object v2, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;->SimPukLocked:Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;
    aput-object v2, v0, v1
    const/4 v1, 5
    sget-object v2, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;->SimLocked:Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;
    aput-object v2, v0, v1
    const/4 v1, 6
    sget-object v2, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;->SimPermDisabled:Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;
    aput-object v2, v0, v1
    const/4 v1, 7
    sget-object v2, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;->SimNotReady:Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;
    aput-object v2, v0, v1
    return-object v0
.end method

.method static constructor <clinit>()V
  .registers 3
  .prologue
  .line 53
    new-instance v0, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;
    const-string v1, "Normal"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;->Normal:Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;
  .line 54
    new-instance v0, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;
    const-string v1, "NetworkLocked"
    const/4 v2, 1
    invoke-direct { v0, v1, v2 }, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;->NetworkLocked:Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;
  .line 55
    new-instance v0, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;
    const-string v1, "SimMissing"
    const/4 v2, 2
    invoke-direct { v0, v1, v2 }, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;->SimMissing:Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;
  .line 56
    new-instance v0, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;
    const-string v1, "SimMissingLocked"
    const/4 v2, 3
    invoke-direct { v0, v1, v2 }, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;->SimMissingLocked:Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;
  .line 57
    new-instance v0, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;
    const-string v1, "SimPukLocked"
    const/4 v2, 4
    invoke-direct { v0, v1, v2 }, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;->SimPukLocked:Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;
  .line 58
    new-instance v0, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;
    const-string v1, "SimLocked"
    const/4 v2, 5
    invoke-direct { v0, v1, v2 }, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;->SimLocked:Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;
  .line 59
    new-instance v0, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;
    const-string v1, "SimPermDisabled"
    const/4 v2, 6
    invoke-direct { v0, v1, v2 }, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;->SimPermDisabled:Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;
  .line 60
    new-instance v0, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;
    const-string v1, "SimNotReady"
    const/4 v2, 7
    invoke-direct { v0, v1, v2 }, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;->SimNotReady:Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;
  .line 52
    invoke-static { }, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;->$values()[Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;
    move-result-object v0
    sput-object v0, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;->$VALUES:[Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 52
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;
  .registers 2
  .prologue
  .line 52
    const-class v0, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;
    return-object v0
.end method

.method public static values()[Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;
  .registers 1
  .prologue
  .line 52
    sget-object v0, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;->$VALUES:[Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;
    invoke-virtual { v0 }, [Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;
    return-object v0
.end method
