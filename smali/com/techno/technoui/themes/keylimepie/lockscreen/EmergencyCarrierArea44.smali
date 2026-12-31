.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyCarrierArea44;
.super Landroid/widget/LinearLayout;
.source "EmergencyCarrierArea44.java"

.field private mCarrierText:Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44;

.field private mEmergencyButton:Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44;

.method public constructor <init>(Landroid/content/Context;)V
  .registers 2
  .prologue
  .line 32
    invoke-direct { p0, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 33
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 3
  .prologue
  .line 36
    invoke-direct { p0, p1, p2 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 37
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyCarrierArea44;)Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44;
  .registers 2
  .prologue
  .line 26
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyCarrierArea44;->mCarrierText:Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44;
    return-object v0
.end method

.method protected onFinishInflate()V
  .registers 3
  .prologue
  .line 41
    invoke-super { p0 }, Landroid/widget/LinearLayout;->onFinishInflate()V
  .line 42
    const-string v0, "carrier_text"
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->id(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyCarrierArea44;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44;
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyCarrierArea44;->mCarrierText:Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44;
  .line 43
    const-string v0, "emergency_call_button"
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->id(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyCarrierArea44;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44;
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyCarrierArea44;->mEmergencyButton:Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44;
  .line 47
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyCarrierArea44;->mEmergencyButton:Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44;
    new-instance v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyCarrierArea44$1;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyCarrierArea44$1;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyCarrierArea44;)V
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V
  .line 60
    return-void
.end method
