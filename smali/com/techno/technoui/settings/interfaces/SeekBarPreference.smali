.class public Lcom/techno/technoui/settings/interfaces/SeekBarPreference;
.super Landroid/preference/Preference;
.source "SeekBarPreference.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# static fields
.field private static final SEEKBAR_ID:I = 0x1a2b3c4d


# instance fields
.field private max:I

.field private min:I

.field private unit:Ljava/lang/String;

.field private value:I

.field private valueView:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 36
    invoke-direct {p0, p1}, Landroid/preference/Preference;-><init>(Landroid/content/Context;)V

    .line 21
    iput v1, p0, Lcom/techno/technoui/settings/interfaces/SeekBarPreference;->min:I

    .line 22
    const/16 v0, 0x64

    iput v0, p0, Lcom/techno/technoui/settings/interfaces/SeekBarPreference;->max:I

    .line 23
    iput v1, p0, Lcom/techno/technoui/settings/interfaces/SeekBarPreference;->value:I

    .line 24
    const-string v0, ""

    iput-object v0, p0, Lcom/techno/technoui/settings/interfaces/SeekBarPreference;->unit:Ljava/lang/String;

    .line 37
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 32
    invoke-direct {p0, p1, p2}, Landroid/preference/Preference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 21
    iput v1, p0, Lcom/techno/technoui/settings/interfaces/SeekBarPreference;->min:I

    .line 22
    const/16 v0, 0x64

    iput v0, p0, Lcom/techno/technoui/settings/interfaces/SeekBarPreference;->max:I

    .line 23
    iput v1, p0, Lcom/techno/technoui/settings/interfaces/SeekBarPreference;->value:I

    .line 24
    const-string v0, ""

    iput-object v0, p0, Lcom/techno/technoui/settings/interfaces/SeekBarPreference;->unit:Ljava/lang/String;

    .line 33
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 28
    invoke-direct {p0, p1, p2, p3}, Landroid/preference/Preference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 21
    iput v1, p0, Lcom/techno/technoui/settings/interfaces/SeekBarPreference;->min:I

    .line 22
    const/16 v0, 0x64

    iput v0, p0, Lcom/techno/technoui/settings/interfaces/SeekBarPreference;->max:I

    .line 23
    iput v1, p0, Lcom/techno/technoui/settings/interfaces/SeekBarPreference;->value:I

    .line 24
    const-string v0, ""

    iput-object v0, p0, Lcom/techno/technoui/settings/interfaces/SeekBarPreference;->unit:Ljava/lang/String;

    .line 29
    return-void
.end method

.method private clamp(I)I
    .locals 2

    .prologue
    .line 54
    iget v0, p0, Lcom/techno/technoui/settings/interfaces/SeekBarPreference;->min:I

    iget v1, p0, Lcom/techno/technoui/settings/interfaces/SeekBarPreference;->max:I

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method private showValue(I)V
    .locals 3

    .prologue
    .line 108
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/SeekBarPreference;->valueView:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 109
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/SeekBarPreference;->valueView:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/techno/technoui/settings/interfaces/SeekBarPreference;->unit:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 110
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/SeekBarPreference;->valueView:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 112
    :cond_0
    return-void
.end method


# virtual methods
.method protected onBindView(Landroid/view/View;)V
    .locals 3

    .prologue
    .line 92
    invoke-super {p0, p1}, Landroid/preference/Preference;->onBindView(Landroid/view/View;)V

    .line 94
    const v0, 0x1020010

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/techno/technoui/settings/interfaces/SeekBarPreference;->valueView:Landroid/widget/TextView;

    .line 95
    iget v0, p0, Lcom/techno/technoui/settings/interfaces/SeekBarPreference;->value:I

    invoke-direct {p0, v0}, Lcom/techno/technoui/settings/interfaces/SeekBarPreference;->showValue(I)V

    .line 97
    const v0, 0x1a2b3c4d

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    .line 98
    if-eqz v0, :cond_0

    .line 99
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 100
    iget v1, p0, Lcom/techno/technoui/settings/interfaces/SeekBarPreference;->max:I

    iget v2, p0, Lcom/techno/technoui/settings/interfaces/SeekBarPreference;->min:I

    sub-int/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setMax(I)V

    .line 101
    iget v1, p0, Lcom/techno/technoui/settings/interfaces/SeekBarPreference;->value:I

    iget v2, p0, Lcom/techno/technoui/settings/interfaces/SeekBarPreference;->min:I

    sub-int/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 102
    invoke-virtual {p0}, Lcom/techno/technoui/settings/interfaces/SeekBarPreference;->isEnabled()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setEnabled(Z)V

    .line 103
    invoke-virtual {v0, p0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 105
    :cond_0
    return-void
.end method

.method protected onCreateView(Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 7

    .prologue
    const/4 v6, -0x1

    const/4 v4, -0x2

    const/high16 v5, 0x41000000    # 8.0f

    .line 71
    invoke-super {p0, p1}, Landroid/preference/Preference;->onCreateView(Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 73
    invoke-virtual {p0}, Lcom/techno/technoui/settings/interfaces/SeekBarPreference;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    .line 74
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/techno/technoui/settings/interfaces/SeekBarPreference;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 75
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 76
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 79
    new-instance v0, Landroid/widget/SeekBar;

    invoke-virtual {p0}, Lcom/techno/technoui/settings/interfaces/SeekBarPreference;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v0, v3}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    .line 80
    const v3, 0x1a2b3c4d

    invoke-virtual {v0, v3}, Landroid/widget/SeekBar;->setId(I)V

    .line 81
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 83
    mul-float v4, v5, v1

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 84
    mul-float v4, v5, v1

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 85
    mul-float/2addr v1, v5

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    iput v1, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 86
    invoke-virtual {v2, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 87
    return-object v2
.end method

.method protected onGetDefaultValue(Landroid/content/res/TypedArray;I)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 59
    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 1

    .prologue
    .line 115
    if-eqz p3, :cond_0

    .line 116
    iget v0, p0, Lcom/techno/technoui/settings/interfaces/SeekBarPreference;->min:I

    add-int/2addr v0, p2

    iput v0, p0, Lcom/techno/technoui/settings/interfaces/SeekBarPreference;->value:I

    .line 117
    iget v0, p0, Lcom/techno/technoui/settings/interfaces/SeekBarPreference;->value:I

    invoke-direct {p0, v0}, Lcom/techno/technoui/settings/interfaces/SeekBarPreference;->showValue(I)V

    .line 119
    :cond_0
    return-void
.end method

.method protected onSetInitialValue(ZLjava/lang/Object;)V
    .locals 1

    .prologue
    .line 64
    instance-of v0, p2, Ljava/lang/Integer;

    if-eqz v0, :cond_1

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 65
    :goto_0
    if-eqz p1, :cond_0

    invoke-virtual {p0, v0}, Lcom/techno/technoui/settings/interfaces/SeekBarPreference;->getPersistedInt(I)I

    move-result v0

    :cond_0
    invoke-direct {p0, v0}, Lcom/techno/technoui/settings/interfaces/SeekBarPreference;->clamp(I)I

    move-result v0

    iput v0, p0, Lcom/techno/technoui/settings/interfaces/SeekBarPreference;->value:I

    .line 66
    return-void

    .line 64
    :cond_1
    iget v0, p0, Lcom/techno/technoui/settings/interfaces/SeekBarPreference;->min:I

    goto :goto_0
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    .prologue
    .line 122
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 1

    .prologue
    .line 125
    iget v0, p0, Lcom/techno/technoui/settings/interfaces/SeekBarPreference;->value:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/techno/technoui/settings/interfaces/SeekBarPreference;->callChangeListener(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 126
    iget v0, p0, Lcom/techno/technoui/settings/interfaces/SeekBarPreference;->value:I

    invoke-virtual {p0, v0}, Lcom/techno/technoui/settings/interfaces/SeekBarPreference;->persistInt(I)Z

    .line 128
    :cond_0
    return-void
.end method

.method public setRange(II)Lcom/techno/technoui/settings/interfaces/SeekBarPreference;
    .locals 1

    .prologue
    .line 40
    iput p1, p0, Lcom/techno/technoui/settings/interfaces/SeekBarPreference;->min:I

    .line 41
    iput p2, p0, Lcom/techno/technoui/settings/interfaces/SeekBarPreference;->max:I

    .line 42
    iget v0, p0, Lcom/techno/technoui/settings/interfaces/SeekBarPreference;->value:I

    invoke-direct {p0, v0}, Lcom/techno/technoui/settings/interfaces/SeekBarPreference;->clamp(I)I

    move-result v0

    iput v0, p0, Lcom/techno/technoui/settings/interfaces/SeekBarPreference;->value:I

    .line 43
    invoke-virtual {p0}, Lcom/techno/technoui/settings/interfaces/SeekBarPreference;->notifyChanged()V

    .line 44
    return-object p0
.end method

.method public setUnit(Ljava/lang/String;)Lcom/techno/technoui/settings/interfaces/SeekBarPreference;
    .locals 0

    .prologue
    .line 48
    if-nez p1, :cond_0

    const-string p1, ""

    :cond_0
    iput-object p1, p0, Lcom/techno/technoui/settings/interfaces/SeekBarPreference;->unit:Ljava/lang/String;

    .line 49
    invoke-virtual {p0}, Lcom/techno/technoui/settings/interfaces/SeekBarPreference;->notifyChanged()V

    .line 50
    return-object p0
.end method
