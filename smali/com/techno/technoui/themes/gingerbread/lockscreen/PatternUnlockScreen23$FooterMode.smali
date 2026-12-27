.class public final enum Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;
.super Ljava/lang/Enum;
.source "PatternUnlockScreen23.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16408
  name = "FooterMode"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum",
    "<",
    "Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;

.field public final static enum ForgotLockPattern:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;

.field public final static enum Normal:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;

.field public final static enum VerifyUnlocked:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;

.method private static synthetic $values()[Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;
  .registers 3
  .prologue
  .line 121
    const/4 v0, 3
    new-array v0, v0, [Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;
    const/4 v1, 0
    sget-object v2, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;->Normal:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;
    aput-object v2, v0, v1
    const/4 v1, 1
    sget-object v2, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;->ForgotLockPattern:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;
    aput-object v2, v0, v1
    const/4 v1, 2
    sget-object v2, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;->VerifyUnlocked:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;
    aput-object v2, v0, v1
    return-object v0
.end method

.method static constructor <clinit>()V
  .registers 3
  .prologue
  .line 122
    new-instance v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;
    const-string v1, "Normal"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;->Normal:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;
  .line 123
    new-instance v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;
    const-string v1, "ForgotLockPattern"
    const/4 v2, 1
    invoke-direct { v0, v1, v2 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;->ForgotLockPattern:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;
  .line 124
    new-instance v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;
    const-string v1, "VerifyUnlocked"
    const/4 v2, 2
    invoke-direct { v0, v1, v2 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;->VerifyUnlocked:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;
  .line 121
    invoke-static { }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;->$values()[Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;
    move-result-object v0
    sput-object v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;->$VALUES:[Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;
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
  .line 121
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;
  .registers 2
  .prologue
  .line 121
    const-class v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;
    return-object v0
.end method

.method public static values()[Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;
  .registers 1
  .prologue
  .line 121
    sget-object v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;->$VALUES:[Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;
    invoke-virtual { v0 }, [Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;
    return-object v0
.end method
