.class public final enum Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;
.super Ljava/lang/Enum;
.source "KeyguardHostView44.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16408
  name = "SecurityMode"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum",
    "<",
    "Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;

.field public final static enum Invalid:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;

.field public final static enum None:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;

.field public final static enum Pattern:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;

.method private static synthetic $values()[Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;
  .registers 3
  .prologue
  .line 805
    const/4 v0, 3
    new-array v0, v0, [Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;
    const/4 v1, 0
    sget-object v2, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;->Invalid:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;
    aput-object v2, v0, v1
    const/4 v1, 1
    sget-object v2, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;->None:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;
    aput-object v2, v0, v1
    const/4 v1, 2
    sget-object v2, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;->Pattern:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;
    aput-object v2, v0, v1
    return-object v0
.end method

.method static constructor <clinit>()V
  .registers 3
  .prologue
  .line 805
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;
    const-string v1, "Invalid"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;->Invalid:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;
    const-string v1, "None"
    const/4 v2, 1
    invoke-direct { v0, v1, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;->None:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;
    const-string v1, "Pattern"
    const/4 v2, 2
    invoke-direct { v0, v1, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;->Pattern:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;
    invoke-static { }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;->$values()[Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;
    move-result-object v0
    sput-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;->$VALUES:[Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;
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
  .line 805
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;
  .registers 2
  .prologue
  .line 805
    const-class v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;
    return-object v0
.end method

.method public static values()[Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;
  .registers 1
  .prologue
  .line 805
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;->$VALUES:[Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;
    invoke-virtual { v0 }, [Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;
    return-object v0
.end method
