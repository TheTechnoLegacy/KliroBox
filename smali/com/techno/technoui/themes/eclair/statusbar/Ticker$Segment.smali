.class final Lcom/techno/technoui/themes/eclair/statusbar/Ticker$Segment;
.super Ljava/lang/Object;
.source "Ticker.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/eclair/statusbar/Ticker;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 18
  name = "Segment"
.end annotation

.field current:I

.field first:Z

.field final icon:Landroid/graphics/drawable/Drawable;

.field final key:Ljava/lang/String;

.field next:I

.field final text:Ljava/lang/CharSequence;

.field final synthetic this$0:Lcom/techno/technoui/themes/eclair/statusbar/Ticker;

.method constructor <init>(Lcom/techno/technoui/themes/eclair/statusbar/Ticker;Ljava/lang/String;Landroid/graphics/drawable/Drawable;Ljava/lang/CharSequence;)V
  .registers 8
  .prologue
  .line 90
    iput-object p1, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker$Segment;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/Ticker;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 91
    iput-object p2, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker$Segment;->key:Ljava/lang/String;
  .line 92
    iput-object p3, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker$Segment;->icon:Landroid/graphics/drawable/Drawable;
  .line 93
    iput-object p4, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker$Segment;->text:Ljava/lang/CharSequence;
  .line 94
    const/4 v0, 0
  .line 95
    invoke-interface { p4 }, Ljava/lang/CharSequence;->length()I
    move-result v1
  :L0
  .line 96
    if-ge v0, v1, :L1
    invoke-interface { p4, v0 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v2
    invoke-static { v2 }, Landroid/text/TextUtils;->isGraphic(C)Z
    move-result v2
    if-nez v2, :L1
  .line 97
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
  .line 99
    iput v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker$Segment;->current:I
  .line 100
    iput v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker$Segment;->next:I
  .line 101
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker$Segment;->first:Z
  .line 102
    return-void
.end method

.method advance()Ljava/lang/CharSequence;
  .registers 11
  .prologue
    const/4 v0, 0
    const/4 v1, 0
  .line 59
    iput-boolean v1, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker$Segment;->first:Z
  .line 60
    iget v2, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker$Segment;->next:I
  .line 61
    iget-object v3, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker$Segment;->text:Ljava/lang/CharSequence;
    invoke-interface { v3 }, Ljava/lang/CharSequence;->length()I
    move-result v4
    move v3, v2
  :L0
  .line 62
    if-ge v3, v4, :L1
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker$Segment;->text:Ljava/lang/CharSequence;
    invoke-interface { v2, v3 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v2
    invoke-static { v2 }, Landroid/text/TextUtils;->isGraphic(C)Z
    move-result v2
    if-nez v2, :L1
  .line 63
    add-int/lit8 v2, v3, 1
    move v3, v2
    goto :L0
  :L1
  .line 65
    if-lt v3, v4, :L3
  :L2
  .line 87
    return-object v0
  :L3
  .line 69
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker$Segment;->text:Ljava/lang/CharSequence;
    iget-object v5, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker$Segment;->text:Ljava/lang/CharSequence;
    invoke-interface { v5 }, Ljava/lang/CharSequence;->length()I
    move-result v5
    invoke-interface { v2, v3, v5 }, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;
    move-result-object v5
  .line 70
    invoke-virtual { p0, v5 }, Lcom/techno/technoui/themes/eclair/statusbar/Ticker$Segment;->getLayout(Ljava/lang/CharSequence;)Landroid/text/StaticLayout;
    move-result-object v6
  .line 71
    invoke-virtual { v6 }, Landroid/text/StaticLayout;->getLineCount()I
    move-result v7
    move v2, v1
  :L4
  .line 72
    if-ge v2, v7, :L8
  .line 73
    invoke-virtual { v6, v2 }, Landroid/text/StaticLayout;->getLineStart(I)I
    move-result v8
  .line 74
    invoke-virtual { v6, v2 }, Landroid/text/StaticLayout;->getLineEnd(I)I
    move-result v1
  .line 75
    add-int/lit8 v9, v7, -1
    if-ne v2, v9, :L6
  .line 76
    iput v4, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker$Segment;->next:I
  :L5
  .line 80
    invoke-virtual { p0, v5, v8, v1 }, Lcom/techno/technoui/themes/eclair/statusbar/Ticker$Segment;->rtrim(Ljava/lang/CharSequence;II)Ljava/lang/CharSequence;
    move-result-object v1
  .line 81
    if-eqz v1, :L7
  .line 82
    add-int v0, v3, v8
    iput v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker$Segment;->current:I
    move-object v0, v1
  .line 83
    goto :L2
  :L6
  .line 78
    add-int/lit8 v9, v2, 1
    invoke-virtual { v6, v9 }, Landroid/text/StaticLayout;->getLineStart(I)I
    move-result v9
    add-int/2addr v9, v3
    iput v9, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker$Segment;->next:I
    goto :L5
  :L7
  .line 72
    add-int/lit8 v1, v2, 1
    move v2, v1
    goto :L4
  :L8
  .line 86
    iput v4, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker$Segment;->current:I
    goto :L2
.end method

.method getLayout(Ljava/lang/CharSequence;)Landroid/text/StaticLayout;
  .registers 10
  .prologue
    const/4 v7, 1
  .line 27
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker$Segment;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/Ticker;
    invoke-static { v0 }, Lcom/techno/technoui/themes/eclair/statusbar/Ticker;->access$000(Lcom/techno/technoui/themes/eclair/statusbar/Ticker;)Landroid/widget/TextSwitcher;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/widget/TextSwitcher;->getWidth()I
    move-result v0
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker$Segment;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/Ticker;
    invoke-static { v1 }, Lcom/techno/technoui/themes/eclair/statusbar/Ticker;->access$000(Lcom/techno/technoui/themes/eclair/statusbar/Ticker;)Landroid/widget/TextSwitcher;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/widget/TextSwitcher;->getPaddingLeft()I
    move-result v1
    sub-int/2addr v0, v1
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker$Segment;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/Ticker;
    invoke-static { v1 }, Lcom/techno/technoui/themes/eclair/statusbar/Ticker;->access$000(Lcom/techno/technoui/themes/eclair/statusbar/Ticker;)Landroid/widget/TextSwitcher;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/widget/TextSwitcher;->getPaddingRight()I
    move-result v1
    sub-int v1, v0, v1
  .line 28
    new-instance v0, Landroid/text/StaticLayout;
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker$Segment;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/Ticker;
    invoke-static { v2 }, Lcom/techno/technoui/themes/eclair/statusbar/Ticker;->access$100(Lcom/techno/technoui/themes/eclair/statusbar/Ticker;)Landroid/text/TextPaint;
    move-result-object v2
    invoke-static { v1, v7 }, Ljava/lang/Math;->max(II)I
    move-result v3
    sget-object v4, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;
    const/high16 v5, 0x3f800000
    const/4 v6, 0
    move-object v1, p1
    invoke-direct/range { v0 .. v7 }, Landroid/text/StaticLayout;-><init>(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILandroid/text/Layout$Alignment;FFZ)V
    return-object v0
.end method

.method getText()Ljava/lang/CharSequence;
  .registers 6
  .prologue
    const/4 v0, 0
    const/4 v4, 0
  .line 43
    iget v1, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker$Segment;->current:I
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker$Segment;->text:Ljava/lang/CharSequence;
    invoke-interface { v2 }, Ljava/lang/CharSequence;->length()I
    move-result v2
    if-le v1, v2, :L1
  :L0
  .line 54
    return-object v0
  :L1
  .line 46
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker$Segment;->text:Ljava/lang/CharSequence;
    iget v2, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker$Segment;->current:I
    iget-object v3, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker$Segment;->text:Ljava/lang/CharSequence;
    invoke-interface { v3 }, Ljava/lang/CharSequence;->length()I
    move-result v3
    invoke-interface { v1, v2, v3 }, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;
    move-result-object v1
  .line 47
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/eclair/statusbar/Ticker$Segment;->getLayout(Ljava/lang/CharSequence;)Landroid/text/StaticLayout;
    move-result-object v2
  .line 48
    invoke-virtual { v2 }, Landroid/text/StaticLayout;->getLineCount()I
    move-result v3
    if-lez v3, :L0
  .line 49
    invoke-virtual { v2, v4 }, Landroid/text/StaticLayout;->getLineStart(I)I
    move-result v0
  .line 50
    invoke-virtual { v2, v4 }, Landroid/text/StaticLayout;->getLineEnd(I)I
    move-result v2
  .line 51
    iget v3, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker$Segment;->current:I
    add-int/2addr v3, v2
    iput v3, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker$Segment;->next:I
  .line 52
    invoke-virtual { p0, v1, v0, v2 }, Lcom/techno/technoui/themes/eclair/statusbar/Ticker$Segment;->rtrim(Ljava/lang/CharSequence;II)Ljava/lang/CharSequence;
    move-result-object v0
    goto :L0
.end method

.method rtrim(Ljava/lang/CharSequence;II)Ljava/lang/CharSequence;
  .registers 5
  :L0
  .prologue
  .line 32
    if-le p3, p2, :L1
    add-int/lit8 v0, p3, -1
    invoke-interface { p1, v0 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v0
    invoke-static { v0 }, Landroid/text/TextUtils;->isGraphic(C)Z
    move-result v0
    if-nez v0, :L1
  .line 33
    add-int/lit8 p3, p3, -1
    goto :L0
  :L1
  .line 35
    if-le p3, p2, :L3
  .line 36
    invoke-interface { p1, p2, p3 }, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;
    move-result-object v0
  :L2
  .line 38
    return-object v0
  :L3
    const/4 v0, 0
    goto :L2
.end method
