.class public final Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40;
.super Ljava/lang/Object;
.source "IccCard40.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
  }
.end annotation

.field final static INTENT_KEY_ICC_STATE:Ljava/lang/String; = "ss"

.field final static INTENT_KEY_LOCKED_REASON:Ljava/lang/String; = "reason"

.field final static INTENT_VALUE_ABSENT_ON_PERM_DISABLED:Ljava/lang/String; = "PERM_DISABLED"

.field final static INTENT_VALUE_ICC_ABSENT:Ljava/lang/String; = "ABSENT"

.field final static INTENT_VALUE_ICC_LOCKED:Ljava/lang/String; = "LOCKED"

.field final static INTENT_VALUE_ICC_READY:Ljava/lang/String; = "READY"

.field final static INTENT_VALUE_LOCKED_NETWORK:Ljava/lang/String; = "NETWORK"

.field final static INTENT_VALUE_LOCKED_ON_PIN:Ljava/lang/String; = "PIN"

.field final static INTENT_VALUE_LOCKED_ON_PUK:Ljava/lang/String; = "PUK"

.method private constructor <init>()V
  .registers 1
  .prologue
  .line 22
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 23
    return-void
.end method

.method static stateFromTelephony(Landroid/content/Context;Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;)Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
  .catch Ljava/lang/Throwable; { :L0 .. :L9 } :L10
  .registers 3
  :L0
  .prologue
  .line 28
    const-string v0, "phone"
    invoke-virtual { p0, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/telephony/TelephonyManager;
  .line 29
    invoke-virtual { v0 }, Landroid/telephony/TelephonyManager;->getSimState()I
    move-result v0
    packed-switch v0, :L11
  :L1
  .line 48
    return-object p1
  :L2
  .line 31
    sget-object p1, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->ABSENT:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    goto :L1
  :L3
  .line 33
    sget-object p1, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->PIN_REQUIRED:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    goto :L1
  :L4
  .line 35
    sget-object p1, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->PUK_REQUIRED:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    goto :L1
  :L5
  .line 37
    sget-object p1, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->NETWORK_LOCKED:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    goto :L1
  :L6
  .line 39
    sget-object p1, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->READY:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    goto :L1
  :L7
  .line 41
    sget-object p1, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->NOT_READY:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    goto :L1
  :L8
  .line 43
    sget-object p1, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->PERM_DISABLED:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
  :L9
    goto :L1
  :L10
  .line 47
    move-exception v0
    goto :L1
  .line 29
  :L11
  .packed-switch 1
    :L2
    :L3
    :L4
    :L5
    :L6
    :L7
    :L8
  .end packed-switch
.end method
