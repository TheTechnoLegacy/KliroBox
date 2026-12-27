.class public Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23$AmPm;
.super Ljava/lang/Object;
.source "DigitalClock23.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "AmPm"
.end annotation

.field private mAmPm:Landroid/widget/TextView;

.field private mAmString:Ljava/lang/String;

.field private mPmString:Ljava/lang/String;

.method constructor <init>(Landroid/view/View;Landroid/graphics/Typeface;)V
  .registers 6
  .prologue
  .line 99
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 100
    invoke-virtual { p1 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "id"
    const-string v2, "am_pm"
    invoke-static { v0, v1, v2 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23$AmPm;->mAmPm:Landroid/widget/TextView;
  .line 101
    if-eqz p2, :L0
  .line 102
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23$AmPm;->mAmPm:Landroid/widget/TextView;
    invoke-virtual { v0, p2 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
  :L0
  .line 105
    new-instance v0, Ljava/text/DateFormatSymbols;
    invoke-direct { v0 }, Ljava/text/DateFormatSymbols;-><init>()V
    invoke-virtual { v0 }, Ljava/text/DateFormatSymbols;->getAmPmStrings()[Ljava/lang/String;
    move-result-object v0
  .line 106
    const/4 v1, 0
    aget-object v1, v0, v1
    iput-object v1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23$AmPm;->mAmString:Ljava/lang/String;
  .line 107
    const/4 v1, 1
    aget-object v0, v0, v1
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23$AmPm;->mPmString:Ljava/lang/String;
  .line 108
    return-void
.end method

.method setIsMorning(Z)V
  .registers 4
  .prologue
  .line 115
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23$AmPm;->mAmPm:Landroid/widget/TextView;
    if-eqz p1, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23$AmPm;->mAmString:Ljava/lang/String;
  :L0
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 116
    return-void
  :L1
  .line 115
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23$AmPm;->mPmString:Ljava/lang/String;
    goto :L0
.end method

.method setShowAmPm(Z)V
  .registers 4
  .prologue
  .line 111
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23$AmPm;->mAmPm:Landroid/widget/TextView;
    if-eqz p1, :L1
    const/4 v0, 0
  :L0
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 112
    return-void
  :L1
  .line 111
    const/16 v0, 8
    goto :L0
.end method
