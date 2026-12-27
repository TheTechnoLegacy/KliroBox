.class public Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;
.super Landroid/app/Activity;
.implements Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$OnPatternListener;
.source "PatternSetupActivity.java"

.field private action:Landroid/widget/Button;

.field private cancel:Landroid/widget/Button;

.field private current:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List",
      "<",
      "Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;",
      ">;"
    }
  .end annotation
.end field

.field private first:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List",
      "<",
      "Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;",
      ">;"
    }
  .end annotation
.end field

.field private head:Landroid/widget/TextView;

.field private stage:I

.field private view:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;

.method public constructor <init>()V
  .registers 1
  .prologue
  .line 16
    invoke-direct { p0 }, Landroid/app/Activity;-><init>()V
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;)I
  .registers 2
  .prologue
  .line 16
    iget v0, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->stage:I
    return v0
.end method

.method static synthetic access$002(Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;I)I
  .registers 2
  .prologue
  .line 16
    iput p1, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->stage:I
    return p1
.end method

.method static synthetic access$100(Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;)V
  .registers 1
  .prologue
  .line 16
    invoke-direct { p0 }, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->restart()V
    return-void
.end method

.method static synthetic access$200(Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;)Ljava/util/List;
  .registers 2
  .prologue
  .line 16
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->first:Ljava/util/List;
    return-object v0
.end method

.method static synthetic access$202(Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;Ljava/util/List;)Ljava/util/List;
  .registers 2
  .prologue
  .line 16
    iput-object p1, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->first:Ljava/util/List;
    return-object p1
.end method

.method static synthetic access$300(Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;)Ljava/util/List;
  .registers 2
  .prologue
  .line 16
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->current:Ljava/util/List;
    return-object v0
.end method

.method static synthetic access$400(Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;)Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
  .registers 2
  .prologue
  .line 16
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->view:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
    return-object v0
.end method

.method static synthetic access$500(Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;)V
  .registers 1
  .prologue
  .line 16
    invoke-direct { p0 }, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->update()V
    return-void
.end method

.method private restart()V
  .registers 2
  .prologue
  .line 81
    const/4 v0, 0
    iput v0, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->stage:I
  .line 82
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->first:Ljava/util/List;
  .line 83
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->view:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->clearPattern()V
  .line 84
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->view:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->enableInput()V
  .line 85
    invoke-direct { p0 }, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->update()V
  .line 86
    return-void
.end method

.method private update()V
  .registers 5
  .prologue
    const/4 v3, 1
    const/4 v2, 0
  .line 89
    iget v0, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->stage:I
    packed-switch v0, :L4
  .line 109
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->head:Landroid/widget/TextView;
    const-string v1, "Your new unlock pattern"
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 110
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->cancel:Landroid/widget/Button;
    const-string v1, "Cancel"
    invoke-virtual { v0, v1 }, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V
  .line 111
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->action:Landroid/widget/Button;
    const-string v1, "Confirm"
    invoke-virtual { v0, v1 }, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V
  .line 112
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->action:Landroid/widget/Button;
    invoke-virtual { v0, v3 }, Landroid/widget/Button;->setEnabled(Z)V
  :L0
  .line 115
    return-void
  :L1
  .line 91
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->head:Landroid/widget/TextView;
    const-string v1, "Draw an unlock pattern"
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 92
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->cancel:Landroid/widget/Button;
    const-string v1, "Cancel"
    invoke-virtual { v0, v1 }, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V
  .line 93
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->action:Landroid/widget/Button;
    const-string v1, "Continue"
    invoke-virtual { v0, v1 }, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V
  .line 94
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->action:Landroid/widget/Button;
    invoke-virtual { v0, v2 }, Landroid/widget/Button;->setEnabled(Z)V
    goto :L0
  :L2
  .line 97
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->head:Landroid/widget/TextView;
    const-string v1, "Pattern recorded"
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 98
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->cancel:Landroid/widget/Button;
    const-string v1, "Retry"
    invoke-virtual { v0, v1 }, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V
  .line 99
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->action:Landroid/widget/Button;
    const-string v1, "Continue"
    invoke-virtual { v0, v1 }, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V
  .line 100
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->action:Landroid/widget/Button;
    invoke-virtual { v0, v3 }, Landroid/widget/Button;->setEnabled(Z)V
    goto :L0
  :L3
  .line 103
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->head:Landroid/widget/TextView;
    const-string v1, "Draw pattern again to confirm"
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 104
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->cancel:Landroid/widget/Button;
    const-string v1, "Cancel"
    invoke-virtual { v0, v1 }, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V
  .line 105
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->action:Landroid/widget/Button;
    const-string v1, "Confirm"
    invoke-virtual { v0, v1 }, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V
  .line 106
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->action:Landroid/widget/Button;
    invoke-virtual { v0, v2 }, Landroid/widget/Button;->setEnabled(Z)V
    goto :L0
  .line 89
  :L4
  .packed-switch 0
    :L1
    :L2
    :L3
  .end packed-switch
.end method

.method protected onCreate(Landroid/os/Bundle;)V
  .registers 14
  .prologue
    const/4 v11, 0
    const/high16 v10, 0x41800000
    const/high16 v9, 0x3f800000
    const/4 v8, -1
    const/4 v7, -2
  .line 27
    invoke-super { p0, p1 }, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V
  .line 28
    const v0, 16973931
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->setTheme(I)V
  .line 29
    const-string v0, "Pattern unlock"
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->setTitle(Ljava/lang/CharSequence;)V
  .line 30
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
  .line 31
    new-instance v1, Landroid/widget/LinearLayout;
    invoke-direct { v1, p0 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 32
    const/4 v2, 1
    invoke-virtual { v1, v2 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 33
    const/high16 v2, 0xff000000
    invoke-virtual { v1, v2 }, Landroid/widget/LinearLayout;->setBackgroundColor(I)V
  .line 34
    const/4 v2, 1
    invoke-virtual { v1, v2 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 35
    new-instance v2, Landroid/widget/TextView;
    invoke-direct { v2, p0 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    iput-object v2, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->head:Landroid/widget/TextView;
  .line 36
    iget-object v2, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->head:Landroid/widget/TextView;
    invoke-virtual { v2, v8 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 37
    iget-object v2, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->head:Landroid/widget/TextView;
    const/high16 v3, 0x41a00000
    invoke-virtual { v2, v3 }, Landroid/widget/TextView;->setTextSize(F)V
  .line 38
    iget-object v2, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->head:Landroid/widget/TextView;
    const/16 v3, 17
    invoke-virtual { v2, v3 }, Landroid/widget/TextView;->setGravity(I)V
  .line 39
    iget-object v2, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->head:Landroid/widget/TextView;
    mul-float v3, v10, v0
    float-to-int v3, v3
    const/high16 v4, 0x41c00000
    mul-float/2addr v4, v0
    float-to-int v4, v4
    mul-float v5, v10, v0
    float-to-int v5, v5
    const/high16 v6, 0x41000000
    mul-float/2addr v6, v0
    float-to-int v6, v6
    invoke-virtual { v2, v3, v4, v5, v6 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 40
    iget-object v2, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->head:Landroid/widget/TextView;
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v3, v8, v7 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v2, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 41
    new-instance v2, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
    invoke-direct { v2, p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;-><init>(Landroid/content/Context;)V
    iput-object v2, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->view:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
  .line 42
    iget-object v2, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->view:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
    invoke-virtual { v2, p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->setOnPatternListener(Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$OnPatternListener;)V
  .line 43
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v2, v8, v11, v9 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
  .line 44
    mul-float/2addr v0, v10
    float-to-int v0, v0
    iput v0, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I
    iput v0, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I
  .line 45
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->view:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
    invoke-virtual { v1, v0, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 46
    new-instance v0, Landroid/widget/LinearLayout;
    invoke-direct { v0, p0 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 47
    new-instance v2, Landroid/widget/Button;
    invoke-direct { v2, p0 }, Landroid/widget/Button;-><init>(Landroid/content/Context;)V
    iput-object v2, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->cancel:Landroid/widget/Button;
  .line 48
    new-instance v2, Landroid/widget/Button;
    invoke-direct { v2, p0 }, Landroid/widget/Button;-><init>(Landroid/content/Context;)V
    iput-object v2, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->action:Landroid/widget/Button;
  .line 49
    iget-object v2, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->cancel:Landroid/widget/Button;
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v3, v11, v7, v9 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual { v0, v2, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 50
    iget-object v2, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->action:Landroid/widget/Button;
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v3, v11, v7, v9 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual { v0, v2, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 51
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v2, v8, v7 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v0, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 52
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->setContentView(Landroid/view/View;)V
  .line 53
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->cancel:Landroid/widget/Button;
    new-instance v1, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity$1;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity$1;-><init>(Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 62
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->action:Landroid/widget/Button;
    new-instance v1, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity$2;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity$2;-><init>(Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 77
    invoke-direct { p0 }, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->restart()V
  .line 78
    return-void
.end method

.method public onPatternCellAdded(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List",
      "<",
      "Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;",
      ">;)V"
    }
  .end annotation
  .registers 2
  .prologue
  .line 124
    return-void
.end method

.method public onPatternCleared()V
  .registers 1
  .prologue
  .line 121
    return-void
.end method

.method public onPatternDetected(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List",
      "<",
      "Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;",
      ">;)V"
    }
  .end annotation
  .registers 6
  .prologue
    const-wide/16 v2, 1500
  .line 127
    iget v0, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->stage:I
    if-nez v0, :L2
  .line 128
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result v0
    const/4 v1, 4
    if-ge v0, v1, :L1
  .line 129
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->head:Landroid/widget/TextView;
    const-string v1, "Connect at least 4 dots. Try again:"
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 130
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->view:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
    sget-object v1, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;->Wrong:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->setDisplayMode(Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;)V
  .line 131
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->view:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
    new-instance v1, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity$3;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity$3;-><init>(Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;)V
    invoke-virtual { v0, v1, v2, v3 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->postDelayed(Ljava/lang/Runnable;J)Z
  :L0
  .line 157
    return-void
  :L1
  .line 138
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0, p1 }, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    iput-object v0, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->current:Ljava/util/List;
  .line 139
    const/4 v0, 1
    iput v0, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->stage:I
  .line 140
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->view:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->disableInput()V
  .line 141
    invoke-direct { p0 }, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->update()V
    goto :L0
  :L2
  .line 142
    iget v0, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->stage:I
    const/4 v1, 2
    if-ne v0, v1, :L0
  .line 143
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->first:Ljava/util/List;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/lockscreen/PatternStore;->hash(Ljava/util/List;)[B
    move-result-object v0
    invoke-static { p1 }, Lcom/techno/technoui/themes/common/lockscreen/PatternStore;->hash(Ljava/util/List;)[B
    move-result-object v1
    invoke-static { v0, v1 }, Ljava/util/Arrays;->equals([B[B)Z
    move-result v0
    if-eqz v0, :L3
  .line 144
    const/4 v0, 3
    iput v0, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->stage:I
  .line 145
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->view:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->disableInput()V
  .line 146
    invoke-direct { p0 }, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->update()V
    goto :L0
  :L3
  .line 148
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->head:Landroid/widget/TextView;
    const-string v1, "Try again"
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 149
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->view:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
    sget-object v1, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;->Wrong:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->setDisplayMode(Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;)V
  .line 150
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->view:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
    new-instance v1, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity$4;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity$4;-><init>(Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;)V
    invoke-virtual { v0, v1, v2, v3 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->postDelayed(Ljava/lang/Runnable;J)Z
    goto :L0
.end method

.method public onPatternStart()V
  .registers 1
  .prologue
  .line 118
    return-void
.end method
