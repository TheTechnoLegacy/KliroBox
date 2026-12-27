.class public Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsIconMerger;
.super Landroid/widget/LinearLayout;
.source "IcsIconMerger.java"


# instance fields
.field private final iconSize:I

.field private final moreView:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/content/Context;ILandroid/view/View;)V
    .locals 0

    .prologue
    .line 16
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 17
    iput p2, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsIconMerger;->iconSize:I

    .line 18
    iput-object p3, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsIconMerger;->moreView:Landroid/view/View;

    .line 19
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsIconMerger;)Landroid/view/View;
    .locals 1

    .prologue
    .line 11
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsIconMerger;->moreView:Landroid/view/View;

    return-object v0
.end method

.method private checkOverflow(I)V
    .locals 7

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 38
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsIconMerger;->moreView:Landroid/view/View;

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsIconMerger;->iconSize:I

    if-gtz v0, :cond_1

    .line 56
    :cond_0
    :goto_0
    return-void

    .line 40
    :cond_1
    invoke-virtual {p0}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsIconMerger;->getChildCount()I

    move-result v4

    move v3, v2

    move v0, v2

    .line 42
    :goto_1
    if-ge v3, v4, :cond_3

    .line 43
    invoke-virtual {p0, v3}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsIconMerger;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/View;->getVisibility()I

    move-result v5

    const/16 v6, 0x8

    if-eq v5, v6, :cond_2

    add-int/lit8 v0, v0, 0x1

    .line 42
    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 45
    :cond_3
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsIconMerger;->moreView:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-nez v3, :cond_5

    move v3, v1

    .line 47
    :goto_2
    if-eqz v3, :cond_4

    add-int/lit8 v0, v0, -0x1

    .line 48
    :cond_4
    iget v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsIconMerger;->iconSize:I

    mul-int/2addr v0, v4

    if-le v0, p1, :cond_6

    move v0, v1

    .line 49
    :goto_3
    if-eq v0, v3, :cond_0

    .line 50
    new-instance v1, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsIconMerger$1;

    invoke-direct {v1, p0, v0}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsIconMerger$1;-><init>(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsIconMerger;Z)V

    invoke-virtual {p0, v1}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsIconMerger;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    :cond_5
    move v3, v2

    .line 45
    goto :goto_2

    :cond_6
    move v0, v2

    .line 48
    goto :goto_3
.end method


# virtual methods
.method protected onLayout(ZIIII)V
    .locals 1

    .prologue
    .line 33
    invoke-super/range {p0 .. p5}, Landroid/widget/LinearLayout;->onLayout(ZIIII)V

    .line 34
    sub-int v0, p4, p2

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsIconMerger;->checkOverflow(I)V

    .line 35
    return-void
.end method

.method protected onMeasure(II)V
    .locals 2

    .prologue
    .line 23
    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->onMeasure(II)V

    .line 25
    invoke-virtual {p0}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsIconMerger;->getMeasuredWidth()I

    move-result v0

    .line 26
    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsIconMerger;->iconSize:I

    if-lez v1, :cond_0

    .line 27
    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsIconMerger;->iconSize:I

    rem-int v1, v0, v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsIconMerger;->getMeasuredHeight()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsIconMerger;->setMeasuredDimension(II)V

    .line 29
    :cond_0
    return-void
.end method
