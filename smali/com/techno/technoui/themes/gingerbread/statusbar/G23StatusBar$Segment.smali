.class public final Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$Segment;
.super Ljava/lang/Object;
.source "G23StatusBar.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16
  name = "Segment"
.end annotation

.field current:I

.field first:Z

.field icon:Landroid/graphics/drawable/Drawable;

.field n:Landroid/service/notification/StatusBarNotification;

.field next:I

.field text:Ljava/lang/CharSequence;

.field final synthetic this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;

.method constructor <init>(Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;Landroid/service/notification/StatusBarNotification;Landroid/graphics/drawable/Drawable;Ljava/lang/CharSequence;)V
  .registers 7
  .prologue
  .line 803
    iput-object p1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$Segment;->this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 804
    iput-object p2, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$Segment;->n:Landroid/service/notification/StatusBarNotification;
  .line 805
    iput-object p3, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$Segment;->icon:Landroid/graphics/drawable/Drawable;
  .line 806
    iput-object p4, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$Segment;->text:Ljava/lang/CharSequence;
  .line 807
    const/4 v0, 0
  :L0
  .line 808
    invoke-interface { p4 }, Ljava/lang/CharSequence;->length()I
    move-result v1
    if-ge v0, v1, :L1
    invoke-interface { p4, v0 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v1
    invoke-static { v1 }, Landroid/text/TextUtils;->isGraphic(C)Z
    move-result v1
    if-nez v1, :L1
  .line 809
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
  .line 811
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$Segment;->next:I
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$Segment;->current:I
  .line 812
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$Segment;->first:Z
  .line 813
    return-void
.end method

.method advance()Ljava/lang/CharSequence;
  .registers 11
  .prologue
    const/4 v2, 0
    const/4 v0, 0
  .line 778
    iput-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$Segment;->first:Z
  .line 779
    iget v3, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$Segment;->next:I
  .line 780
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$Segment;->text:Ljava/lang/CharSequence;
    invoke-interface { v1 }, Ljava/lang/CharSequence;->length()I
    move-result v1
    move v4, v3
  :L0
  .line 781
    if-ge v4, v1, :L1
    iget-object v3, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$Segment;->text:Ljava/lang/CharSequence;
    invoke-interface { v3, v4 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v3
    invoke-static { v3 }, Landroid/text/TextUtils;->isGraphic(C)Z
    move-result v3
    if-nez v3, :L1
  .line 782
    add-int/lit8 v3, v4, 1
    move v4, v3
    goto :L0
  :L1
  .line 784
    if-lt v4, v1, :L3
    move-object v0, v2
  :L2
  .line 800
    return-object v0
  :L3
  .line 787
    iget-object v3, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$Segment;->text:Ljava/lang/CharSequence;
    invoke-interface { v3, v4, v1 }, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;
    move-result-object v5
  .line 788
    invoke-virtual { p0, v5 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$Segment;->layout(Ljava/lang/CharSequence;)Landroid/text/StaticLayout;
    move-result-object v6
  .line 789
    invoke-virtual { v6 }, Landroid/text/StaticLayout;->getLineCount()I
    move-result v7
    move v3, v0
  :L4
  .line 790
    if-ge v3, v7, :L8
  .line 791
    invoke-virtual { v6, v3 }, Landroid/text/StaticLayout;->getLineStart(I)I
    move-result v8
    invoke-virtual { v6, v3 }, Landroid/text/StaticLayout;->getLineEnd(I)I
    move-result v9
  .line 792
    add-int/lit8 v0, v7, -1
    if-ne v3, v0, :L6
    move v0, v1
  :L5
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$Segment;->next:I
  .line 793
    invoke-virtual { p0, v5, v8, v9 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$Segment;->rtrim(Ljava/lang/CharSequence;II)Ljava/lang/CharSequence;
    move-result-object v0
  .line 794
    if-eqz v0, :L7
  .line 795
    add-int v1, v4, v8
    iput v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$Segment;->current:I
    goto :L2
  :L6
  .line 792
    add-int/lit8 v0, v3, 1
    invoke-virtual { v6, v0 }, Landroid/text/StaticLayout;->getLineStart(I)I
    move-result v0
    add-int/2addr v0, v4
    goto :L5
  :L7
  .line 790
    add-int/lit8 v0, v3, 1
    move v3, v0
    goto :L4
  :L8
  .line 799
    iput v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$Segment;->current:I
    move-object v0, v2
  .line 800
    goto :L2
.end method

.method getText()Ljava/lang/CharSequence;
  .registers 5
  .prologue
    const/4 v3, 0
  .line 764
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$Segment;->current:I
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$Segment;->text:Ljava/lang/CharSequence;
    invoke-interface { v1 }, Ljava/lang/CharSequence;->length()I
    move-result v1
    if-le v0, v1, :L1
  .line 765
    const/4 v0, 0
  :L0
  .line 774
    return-object v0
  :L1
  .line 767
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$Segment;->text:Ljava/lang/CharSequence;
    iget v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$Segment;->current:I
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$Segment;->text:Ljava/lang/CharSequence;
    invoke-interface { v2 }, Ljava/lang/CharSequence;->length()I
    move-result v2
    invoke-interface { v0, v1, v2 }, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;
    move-result-object v0
  .line 768
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$Segment;->layout(Ljava/lang/CharSequence;)Landroid/text/StaticLayout;
    move-result-object v1
  .line 769
    invoke-virtual { v1 }, Landroid/text/StaticLayout;->getLineCount()I
    move-result v2
    if-lez v2, :L0
  .line 770
    invoke-virtual { v1, v3 }, Landroid/text/StaticLayout;->getLineStart(I)I
    move-result v2
    invoke-virtual { v1, v3 }, Landroid/text/StaticLayout;->getLineEnd(I)I
    move-result v1
  .line 771
    iget v3, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$Segment;->current:I
    add-int/2addr v3, v1
    iput v3, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$Segment;->next:I
  .line 772
    invoke-virtual { p0, v0, v2, v1 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$Segment;->rtrim(Ljava/lang/CharSequence;II)Ljava/lang/CharSequence;
    move-result-object v0
    goto :L0
.end method

.method layout(Ljava/lang/CharSequence;)Landroid/text/StaticLayout;
  .registers 10
  .prologue
    const/4 v7, 1
  .line 750
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$Segment;->this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;
    iget-object v0, v0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->tickerText:Landroid/widget/TextSwitcher;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/widget/TextSwitcher;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
  .line 751
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$Segment;->this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;
    iget-object v1, v1, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->tickerText:Landroid/widget/TextSwitcher;
    invoke-virtual { v1 }, Landroid/widget/TextSwitcher;->getWidth()I
    move-result v1
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$Segment;->this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;
    iget-object v2, v2, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->tickerText:Landroid/widget/TextSwitcher;
    invoke-virtual { v2 }, Landroid/widget/TextSwitcher;->getPaddingLeft()I
    move-result v2
    sub-int/2addr v1, v2
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$Segment;->this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;
    iget-object v2, v2, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->tickerText:Landroid/widget/TextSwitcher;
    invoke-virtual { v2 }, Landroid/widget/TextSwitcher;->getPaddingRight()I
    move-result v2
    sub-int/2addr v1, v2
    invoke-static { v7, v1 }, Ljava/lang/Math;->max(II)I
    move-result v3
  .line 752
    invoke-virtual { v0 }, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;
    move-result-object v2
  .line 753
    new-instance v0, Landroid/text/StaticLayout;
    sget-object v4, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;
    const/high16 v5, 0x3f800000
    const/4 v6, 0
    move-object v1, p1
    invoke-direct/range { v0 .. v7 }, Landroid/text/StaticLayout;-><init>(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILandroid/text/Layout$Alignment;FFZ)V
    return-object v0
.end method

.method rtrim(Ljava/lang/CharSequence;II)Ljava/lang/CharSequence;
  .registers 5
  :L0
  .prologue
  .line 757
    if-le p3, p2, :L1
    add-int/lit8 v0, p3, -1
    invoke-interface { p1, v0 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v0
    invoke-static { v0 }, Landroid/text/TextUtils;->isGraphic(C)Z
    move-result v0
    if-nez v0, :L1
  .line 758
    add-int/lit8 p3, p3, -1
    goto :L0
  :L1
  .line 760
    if-le p3, p2, :L3
    invoke-interface { p1, p2, p3 }, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;
    move-result-object v0
  :L2
    return-object v0
  :L3
    const/4 v0, 0
    goto :L2
.end method
