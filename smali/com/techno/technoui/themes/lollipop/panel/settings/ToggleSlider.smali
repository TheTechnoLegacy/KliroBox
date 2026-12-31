.class public Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
.super Landroid/widget/RelativeLayout;
.source "ToggleSlider.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$Listener;
  }
.end annotation

.field private final mCheckListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;

.field private mLabel:Landroid/widget/TextView;

.field private mListener:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$Listener;

.field private mMirror:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;

.field private mMirrorController:Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BrightnessMirrorController;

.field private final mSeekListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

.field private mSlider:Landroid/widget/SeekBar;

.field private mToggle:Landroid/widget/CompoundButton;

.field private mTracking:Z

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
  .prologue
  .line 51
    const/4 v0, 0
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 52
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
  .prologue
  .line 55
    const/4 v0, 0
    invoke-direct { p0, p1, p2, v0 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 56
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 6
  .prologue
  .line 59
    invoke-direct { p0, p1, p2, p3 }, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 125
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$1;-><init>(Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->mCheckListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;
  .line 141
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$2;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$2;-><init>(Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->mSeekListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;
  .line 61
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$layout;->status_bar_toggle_slider:I
    invoke-static { p1, v0, p0 }, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;
  .line 63
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
  .line 66
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->toggle:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/CompoundButton;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->mToggle:Landroid/widget/CompoundButton;
  .line 67
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->mToggle:Landroid/widget/CompoundButton;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->mCheckListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;
    invoke-virtual { v0, v1 }, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V
  .line 69
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->slider:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/SeekBar;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->mSlider:Landroid/widget/SeekBar;
  .line 70
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->mSlider:Landroid/widget/SeekBar;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->mSeekListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;
    invoke-virtual { v0, v1 }, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V
  .line 72
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->label:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->mLabel:Landroid/widget/TextView;
  .line 76
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;)Landroid/widget/SeekBar;
  .registers 2
  .prologue
  .line 34
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->mSlider:Landroid/widget/SeekBar;
    return-object v0
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;)Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$Listener;
  .registers 2
  .prologue
  .line 34
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->mListener:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$Listener;
    return-object v0
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;)Z
  .registers 2
  .prologue
  .line 34
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->mTracking:Z
    return v0
.end method

.method static synthetic access$202(Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;Z)Z
  .registers 2
  .prologue
  .line 34
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->mTracking:Z
    return p1
.end method

.method static synthetic access$300(Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;)Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
  .registers 2
  .prologue
  .line 34
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->mMirror:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
    return-object v0
.end method

.method static synthetic access$400(Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;)Landroid/widget/CompoundButton;
  .registers 2
  .prologue
  .line 34
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->mToggle:Landroid/widget/CompoundButton;
    return-object v0
.end method

.method static synthetic access$500(Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BrightnessMirrorController;
  .registers 2
  .prologue
  .line 34
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->mMirrorController:Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BrightnessMirrorController;
    return-object v0
.end method

.method public isChecked()Z
  .registers 2
  .prologue
  .line 108
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->mToggle:Landroid/widget/CompoundButton;
    invoke-virtual { v0 }, Landroid/widget/CompoundButton;->isChecked()Z
    move-result v0
    return v0
.end method

.method protected onAttachedToWindow()V
  .registers 2
  .prologue
  .line 93
    invoke-super { p0 }, Landroid/widget/RelativeLayout;->onAttachedToWindow()V
  .line 94
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->mListener:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$Listener;
    if-eqz v0, :L0
  .line 95
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->mListener:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$Listener;
    invoke-interface { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$Listener;->onInit(Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;)V
  :L0
  .line 97
    return-void
.end method

.method public setChecked(Z)V
  .registers 3
  .prologue
  .line 104
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->mToggle:Landroid/widget/CompoundButton;
    invoke-virtual { v0, p1 }, Landroid/widget/CompoundButton;->setChecked(Z)V
  .line 105
    return-void
.end method

.method public setMax(I)V
  .registers 3
  .prologue
  .line 112
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->mSlider:Landroid/widget/SeekBar;
    invoke-virtual { v0, p1 }, Landroid/widget/SeekBar;->setMax(I)V
  .line 113
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->mMirror:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
    if-eqz v0, :L0
  .line 114
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->mMirror:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->setMax(I)V
  :L0
  .line 116
    return-void
.end method

.method public setMirror(Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;)V
  .registers 4
  .prologue
  .line 79
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->mMirror:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
  .line 80
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->mMirror:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
    if-eqz v0, :L0
  .line 81
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->mMirror:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->mToggle:Landroid/widget/CompoundButton;
    invoke-virtual { v1 }, Landroid/widget/CompoundButton;->isChecked()Z
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->setChecked(Z)V
  .line 82
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->mMirror:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->mSlider:Landroid/widget/SeekBar;
    invoke-virtual { v1 }, Landroid/widget/SeekBar;->getMax()I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->setMax(I)V
  .line 83
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->mMirror:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->mSlider:Landroid/widget/SeekBar;
    invoke-virtual { v1 }, Landroid/widget/SeekBar;->getProgress()I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->setValue(I)V
  :L0
  .line 85
    return-void
.end method

.method public setMirrorController(Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BrightnessMirrorController;)V
  .registers 2
  .prologue
  .line 88
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->mMirrorController:Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BrightnessMirrorController;
  .line 89
    return-void
.end method

.method public setOnChangedListener(Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$Listener;)V
  .registers 2
  .prologue
  .line 100
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->mListener:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$Listener;
  .line 101
    return-void
.end method

.method public setValue(I)V
  .registers 3
  .prologue
  .line 119
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->mSlider:Landroid/widget/SeekBar;
    invoke-virtual { v0, p1 }, Landroid/widget/SeekBar;->setProgress(I)V
  .line 120
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->mMirror:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
    if-eqz v0, :L0
  .line 121
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->mMirror:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->setValue(I)V
  :L0
  .line 123
    return-void
.end method
