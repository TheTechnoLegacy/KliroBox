.class public final Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Segment;
.super Ljava/lang/Object;
.source "IcsTicker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Segment"
.end annotation


# instance fields
.field current:I

.field first:Z

.field icon:Landroid/graphics/drawable/Drawable;

.field next:I

.field notification:Landroid/service/notification/StatusBarNotification;

.field text:Ljava/lang/CharSequence;

.field final synthetic this$0:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;


# direct methods
.method constructor <init>(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;Landroid/service/notification/StatusBarNotification;Landroid/graphics/drawable/Drawable;Ljava/lang/CharSequence;)V
    .locals 3

    .prologue
    .line 121
    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Segment;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 122
    iput-object p2, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Segment;->notification:Landroid/service/notification/StatusBarNotification;

    .line 123
    iput-object p3, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Segment;->icon:Landroid/graphics/drawable/Drawable;

    .line 124
    iput-object p4, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Segment;->text:Ljava/lang/CharSequence;

    .line 125
    const/4 v0, 0x0

    .line 126
    invoke-interface {p4}, Ljava/lang/CharSequence;->length()I

    move-result v1

    .line 127
    :goto_0
    if-ge v0, v1, :cond_0

    invoke-interface {p4, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    invoke-static {v2}, Landroid/text/TextUtils;->isGraphic(C)Z

    move-result v2

    if-nez v2, :cond_0

    .line 128
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 130
    :cond_0
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Segment;->current:I

    .line 131
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Segment;->next:I

    .line 132
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Segment;->first:Z

    .line 133
    return-void
.end method


# virtual methods
.method advance()Ljava/lang/CharSequence;
    .locals 10

    .prologue
    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 88
    iput-boolean v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Segment;->first:Z

    .line 90
    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Segment;->next:I

    .line 91
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Segment;->text:Ljava/lang/CharSequence;

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v4

    move v3, v2

    .line 92
    :goto_0
    if-ge v3, v4, :cond_0

    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Segment;->text:Ljava/lang/CharSequence;

    invoke-interface {v2, v3}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    invoke-static {v2}, Landroid/text/TextUtils;->isGraphic(C)Z

    move-result v2

    if-nez v2, :cond_0

    .line 93
    add-int/lit8 v2, v3, 0x1

    move v3, v2

    goto :goto_0

    .line 95
    :cond_0
    if-lt v3, v4, :cond_1

    .line 118
    :goto_1
    return-object v0

    .line 99
    :cond_1
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Segment;->text:Ljava/lang/CharSequence;

    iget-object v5, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Segment;->text:Ljava/lang/CharSequence;

    invoke-interface {v5}, Ljava/lang/CharSequence;->length()I

    move-result v5

    invoke-interface {v2, v3, v5}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v5

    .line 100
    invoke-virtual {p0, v5}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Segment;->getLayout(Ljava/lang/CharSequence;)Landroid/text/StaticLayout;

    move-result-object v6

    .line 101
    invoke-virtual {v6}, Landroid/text/StaticLayout;->getLineCount()I

    move-result v7

    move v2, v1

    .line 103
    :goto_2
    if-ge v2, v7, :cond_4

    .line 104
    invoke-virtual {v6, v2}, Landroid/text/StaticLayout;->getLineStart(I)I

    move-result v8

    .line 105
    invoke-virtual {v6, v2}, Landroid/text/StaticLayout;->getLineEnd(I)I

    move-result v1

    .line 106
    add-int/lit8 v9, v7, -0x1

    if-ne v2, v9, :cond_2

    .line 107
    iput v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Segment;->next:I

    .line 111
    :goto_3
    invoke-virtual {p0, v5, v8, v1}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Segment;->rtrim(Ljava/lang/CharSequence;II)Ljava/lang/CharSequence;

    move-result-object v1

    .line 112
    if-eqz v1, :cond_3

    .line 113
    add-int v0, v3, v8

    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Segment;->current:I

    move-object v0, v1

    .line 114
    goto :goto_1

    .line 109
    :cond_2
    add-int/lit8 v9, v2, 0x1

    invoke-virtual {v6, v9}, Landroid/text/StaticLayout;->getLineStart(I)I

    move-result v9

    add-int/2addr v9, v3

    iput v9, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Segment;->next:I

    goto :goto_3

    .line 103
    :cond_3
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_2

    .line 117
    :cond_4
    iput v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Segment;->current:I

    goto :goto_1
.end method

.method getLayout(Ljava/lang/CharSequence;)Landroid/text/StaticLayout;
    .locals 8

    .prologue
    .line 52
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Segment;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;

    invoke-static {v0}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->access$000(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;)Landroid/widget/TextSwitcher;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextSwitcher;->getWidth()I

    move-result v0

    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Segment;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;

    invoke-static {v1}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->access$000(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;)Landroid/widget/TextSwitcher;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/TextSwitcher;->getPaddingLeft()I

    move-result v1

    sub-int/2addr v0, v1

    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Segment;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;

    .line 53
    invoke-static {v1}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->access$000(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;)Landroid/widget/TextSwitcher;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/TextSwitcher;->getPaddingRight()I

    move-result v1

    sub-int v3, v0, v1

    .line 54
    if-gtz v3, :cond_0

    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Segment;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;

    invoke-static {v0}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->access$100(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v3, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 55
    :cond_0
    new-instance v0, Landroid/text/StaticLayout;

    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Segment;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;

    invoke-static {v1}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->access$200(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;)Landroid/text/TextPaint;

    move-result-object v2

    sget-object v4, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    const/4 v7, 0x1

    move-object v1, p1

    invoke-direct/range {v0 .. v7}, Landroid/text/StaticLayout;-><init>(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILandroid/text/Layout$Alignment;FFZ)V

    return-object v0
.end method

.method getText()Ljava/lang/CharSequence;
    .locals 5

    .prologue
    const/4 v0, 0x0

    const/4 v4, 0x0

    .line 70
    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Segment;->current:I

    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Segment;->text:Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-le v1, v2, :cond_1

    .line 82
    :cond_0
    :goto_0
    return-object v0

    .line 73
    :cond_1
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Segment;->text:Ljava/lang/CharSequence;

    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Segment;->current:I

    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Segment;->text:Ljava/lang/CharSequence;

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v3

    invoke-interface {v1, v2, v3}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v1

    .line 74
    invoke-virtual {p0, v1}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Segment;->getLayout(Ljava/lang/CharSequence;)Landroid/text/StaticLayout;

    move-result-object v2

    .line 75
    invoke-virtual {v2}, Landroid/text/StaticLayout;->getLineCount()I

    move-result v3

    .line 76
    if-lez v3, :cond_0

    .line 77
    invoke-virtual {v2, v4}, Landroid/text/StaticLayout;->getLineStart(I)I

    move-result v0

    .line 78
    invoke-virtual {v2, v4}, Landroid/text/StaticLayout;->getLineEnd(I)I

    move-result v2

    .line 79
    iget v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Segment;->current:I

    add-int/2addr v3, v2

    iput v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Segment;->next:I

    .line 80
    invoke-virtual {p0, v1, v0, v2}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Segment;->rtrim(Ljava/lang/CharSequence;II)Ljava/lang/CharSequence;

    move-result-object v0

    goto :goto_0
.end method

.method rtrim(Ljava/lang/CharSequence;II)Ljava/lang/CharSequence;
    .locals 1

    .prologue
    .line 59
    :goto_0
    if-le p3, p2, :cond_0

    add-int/lit8 v0, p3, -0x1

    invoke-interface {p1, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    invoke-static {v0}, Landroid/text/TextUtils;->isGraphic(C)Z

    move-result v0

    if-nez v0, :cond_0

    .line 60
    add-int/lit8 p3, p3, -0x1

    goto :goto_0

    .line 62
    :cond_0
    if-le p3, p2, :cond_1

    .line 63
    invoke-interface {p1, p2, p3}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v0

    .line 65
    :goto_1
    return-object v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_1
.end method
