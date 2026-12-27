.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$SimArgs;
.super Ljava/lang/Object;
.source "KeyguardUpdateMonitor44.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "SimArgs"
.end annotation

.field public final simState:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;

.method constructor <init>(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;)V
  .registers 2
  .prologue
  .line 217
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 218
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$SimArgs;->simState:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
  .line 219
    return-void
.end method

.method static fromIntent(Landroid/content/Intent;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$SimArgs;
  .registers 3
  .prologue
  .line 223
    const-string v0, "android.intent.action.SIM_STATE_CHANGED"
    invoke-virtual { p0 }, Landroid/content/Intent;->getAction()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
  .line 224
    new-instance v0, Ljava/lang/IllegalArgumentException;
    const-string v1, "only handles intent ACTION_SIM_STATE_CHANGED"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
  :L0
  .line 226
    const-string v0, "ss"
    invoke-virtual { p0, v0 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 227
    const-string v1, "ABSENT"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L3
  .line 228
    const-string v0, "reason"
  .line 229
    invoke-virtual { p0, v0 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 231
    const-string v1, "PERM_DISABLED"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L2
  .line 233
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->PERM_DISABLED:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
  :L1
  .line 259
    new-instance v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$SimArgs;
    invoke-direct { v1, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$SimArgs;-><init>(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;)V
    return-object v1
  :L2
  .line 235
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->ABSENT:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    goto :L1
  :L3
  .line 237
    const-string v1, "READY"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L4
  .line 238
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->READY:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    goto :L1
  :L4
  .line 239
    const-string v1, "LOCKED"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L7
  .line 240
    const-string v0, "reason"
  .line 241
    invoke-virtual { p0, v0 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 242
    const-string v1, "PIN"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L5
  .line 243
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->PIN_REQUIRED:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    goto :L1
  :L5
  .line 244
    const-string v1, "PUK"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L6
  .line 245
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->PUK_REQUIRED:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    goto :L1
  :L6
  .line 247
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->UNKNOWN:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    goto :L1
  :L7
  .line 249
    const-string v1, "NETWORK"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L8
  .line 250
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->NETWORK_LOCKED:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    goto :L1
  :L8
  .line 251
    const-string v1, "LOADED"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L9
    const-string v1, "IMSI"
  .line 252
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L10
  :L9
  .line 255
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->READY:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    goto :L1
  :L10
  .line 257
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->UNKNOWN:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    goto :L1
.end method

.method public toString()Ljava/lang/String;
  .registers 2
  .prologue
  .line 263
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$SimArgs;->simState:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
