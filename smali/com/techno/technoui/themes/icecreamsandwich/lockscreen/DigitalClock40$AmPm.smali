.class public Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40$AmPm;
.super Ljava/lang/Object;
.source "DigitalClock40.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "AmPm"
.end annotation

.field private mAmPmTextView:Landroid/widget/TextView;

.field private mAmString:Ljava/lang/String;

.field private mPmString:Ljava/lang/String;

.method constructor <init>(Landroid/view/View;Landroid/graphics/Typeface;)V
  .registers 5
  .prologue
  .line 100
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 103
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40$AmPm;->mAmPmTextView:Landroid/widget/TextView;
    if-eqz v0, :L0
    if-eqz p2, :L0
  .line 104
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40$AmPm;->mAmPmTextView:Landroid/widget/TextView;
    invoke-virtual { v0, p2 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
  :L0
  .line 107
    new-instance v0, Ljava/text/DateFormatSymbols;
    invoke-direct { v0 }, Ljava/text/DateFormatSymbols;-><init>()V
    invoke-virtual { v0 }, Ljava/text/DateFormatSymbols;->getAmPmStrings()[Ljava/lang/String;
    move-result-object v0
  .line 108
    const/4 v1, 0
    aget-object v1, v0, v1
    iput-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40$AmPm;->mAmString:Ljava/lang/String;
  .line 109
    const/4 v1, 1
    aget-object v0, v0, v1
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40$AmPm;->mPmString:Ljava/lang/String;
  .line 110
    return-void
.end method

.method setIsMorning(Z)V
  .registers 4
  .prologue
  .line 119
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40$AmPm;->mAmPmTextView:Landroid/widget/TextView;
    if-eqz v0, :L1
  .line 120
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40$AmPm;->mAmPmTextView:Landroid/widget/TextView;
    if-eqz p1, :L2
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40$AmPm;->mAmString:Ljava/lang/String;
  :L0
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L1
  .line 122
    return-void
  :L2
  .line 120
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40$AmPm;->mPmString:Ljava/lang/String;
    goto :L0
.end method

.method setShowAmPm(Z)V
  .registers 4
  .prologue
  .line 113
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40$AmPm;->mAmPmTextView:Landroid/widget/TextView;
    if-eqz v0, :L1
  .line 114
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40$AmPm;->mAmPmTextView:Landroid/widget/TextView;
    if-eqz p1, :L2
    const/4 v0, 0
  :L0
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setVisibility(I)V
  :L1
  .line 116
    return-void
  :L2
  .line 114
    const/16 v0, 8
    goto :L0
.end method
