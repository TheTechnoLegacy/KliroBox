.class public final enum Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;
.super Ljava/lang/Enum;
.source "KeyguardHostView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16408
  name = "SecurityMode"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum",
    "<",
    "Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;

.field public final static enum Invalid:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;

.field public final static enum None:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;

.field public final static enum Pattern:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;

.method private static synthetic $values()[Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;
  .registers 3
  .prologue
  .line 804
    const/4 v0, 3
    new-array v0, v0, [Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;
    const/4 v1, 0
    sget-object v2, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;->Invalid:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;
    aput-object v2, v0, v1
    const/4 v1, 1
    sget-object v2, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;->None:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;
    aput-object v2, v0, v1
    const/4 v1, 2
    sget-object v2, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;->Pattern:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;
    aput-object v2, v0, v1
    return-object v0
.end method

.method static constructor <clinit>()V
  .registers 3
  .prologue
  .line 804
    new-instance v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;
    const-string v1, "Invalid"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;->Invalid:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;
    new-instance v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;
    const-string v1, "None"
    const/4 v2, 1
    invoke-direct { v0, v1, v2 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;->None:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;
    new-instance v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;
    const-string v1, "Pattern"
    const/4 v2, 2
    invoke-direct { v0, v1, v2 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;->Pattern:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;
    invoke-static { }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;->$values()[Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;
    move-result-object v0
    sput-object v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;->$VALUES:[Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;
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
  .line 804
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;
  .registers 2
  .prologue
  .line 804
    const-class v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;
    return-object v0
.end method

.method public static values()[Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;
  .registers 1
  .prologue
  .line 804
    sget-object v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;->$VALUES:[Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;
    invoke-virtual { v0 }, [Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;
    return-object v0
.end method
