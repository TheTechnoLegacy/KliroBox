.class public Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;
.super Landroid/view/ViewGroup;
.source "QSPanel.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$H;,
    Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Record;,
    Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Callback;,
    Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;
  }
.end annotation

.field private final static TILE_ASPECT:F = 1.2F

.field private mBrightnessController:Lcom/techno/technoui/themes/lollipop/panel/settings/BrightnessController;

.field private mBrightnessPaddingTop:I

.field private final mBrightnessView:Landroid/view/View;

.field private mCallback:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Callback;

.field private mCellHeight:I

.field private mCellWidth:I

.field private final mClipper:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;

.field private mClosingDetail:Z

.field private mColumns:I

.field private final mContext:Landroid/content/Context;

.field private final mDetail:Landroid/view/View;

.field private final mDetailContent:Landroid/view/ViewGroup;

.field private final mDetailDoneButton:Landroid/widget/TextView;

.field private mDetailRecord:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Record;

.field private final mDetailSettingsButton:Landroid/widget/TextView;

.field private mDualTileUnderlap:I

.field private mExpanded:Z

.field private mFooter:Lcom/techno/technoui/themes/lollipop/panel/qs/QSFooter;

.field private mGridContentVisible:Z

.field private mGridHeight:I

.field private final mHandler:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$H;

.field private final mHideGridContentWhenDone:Landroid/animation/AnimatorListenerAdapter;

.field private mHost:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/QSTileHost;

.field private mLargeCellHeight:I

.field private mLargeCellWidth:I

.field private mListening:Z

.field private mPanelPaddingBottom:I

.field private final mRecords:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;",
      ">;"
    }
  .end annotation
.end field

.field private final mTeardownDetailWhenDone:Landroid/animation/AnimatorListenerAdapter;

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
  .prologue
  .line 84
    const/4 v0, 0
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 85
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 7
  .prologue
    const/4 v3, 1
    const/4 v2, 0
  .line 88
    invoke-direct { p0, p1, p2 }, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 53
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mRecords:Ljava/util/ArrayList;
  .line 60
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$H;
    const/4 v1, 0
    invoke-direct { v0, p0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$H;-><init>(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$1;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mHandler:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$H;
  .line 81
    iput-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mGridContentVisible:Z
  .line 550
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$7;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$7;-><init>(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mTeardownDetailWhenDone:Landroid/animation/AnimatorListenerAdapter;
  .line 558
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$8;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$8;-><init>(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mHideGridContentWhenDone:Landroid/animation/AnimatorListenerAdapter;
  .line 89
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mContext:Landroid/content/Context;
  .line 91
    invoke-static { p1 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$layout;->qs_detail:I
    invoke-virtual { v0, v1, p0, v2 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mDetail:Landroid/view/View;
  .line 92
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mDetail:Landroid/view/View;
    const v1, 16908290
    invoke-virtual { v0, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mDetailContent:Landroid/view/ViewGroup;
  .line 93
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mDetail:Landroid/view/View;
    const v1, 16908314
    invoke-virtual { v0, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mDetailSettingsButton:Landroid/widget/TextView;
  .line 94
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mDetail:Landroid/view/View;
    const v1, 16908313
    invoke-virtual { v0, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mDetailDoneButton:Landroid/widget/TextView;
  .line 95
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->updateDetailText()V
  .line 96
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mDetail:Landroid/view/View;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  .line 97
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mDetail:Landroid/view/View;
    invoke-virtual { v0, v3 }, Landroid/view/View;->setClickable(Z)V
  .line 98
    invoke-static { p1 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$layout;->quick_settings_brightness_dialog:I
    invoke-virtual { v0, v1, p0, v2 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mBrightnessView:Landroid/view/View;
  .line 100
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSFooter;
    invoke-direct { v0, p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSFooter;-><init>(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mFooter:Lcom/techno/technoui/themes/lollipop/panel/qs/QSFooter;
  .line 101
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mDetail:Landroid/view/View;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->addView(Landroid/view/View;)V
  .line 102
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mBrightnessView:Landroid/view/View;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->addView(Landroid/view/View;)V
  .line 103
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mFooter:Lcom/techno/technoui/themes/lollipop/panel/qs/QSFooter;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSFooter;->getView()Landroid/view/View;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->addView(Landroid/view/View;)V
  .line 104
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mDetail:Landroid/view/View;
    invoke-direct { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;-><init>(Landroid/view/View;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mClipper:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;
  .line 105
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->updateResources()V
  .line 107
    new-instance v2, Lcom/techno/technoui/themes/lollipop/panel/settings/BrightnessController;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->getContext()Landroid/content/Context;
    move-result-object v3
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->brightness_icon:I
  .line 108
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/ImageView;
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$id;->brightness_slider:I
  .line 109
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
    invoke-direct { v2, v3, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/settings/BrightnessController;-><init>(Landroid/content/Context;Landroid/widget/ImageView;Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;)V
    iput-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mBrightnessController:Lcom/techno/technoui/themes/lollipop/panel/settings/BrightnessController;
  .line 111
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mDetailDoneButton:Landroid/widget/TextView;
    new-instance v1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$1;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$1;-><init>(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;)V
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 117
    return-void
.end method

.method static synthetic access$1000(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Record;Z)V
  .registers 3
  .prologue
  .line 49
    invoke-direct { p0, p1, p2 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->handleShowDetail(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Record;Z)V
    return-void
.end method

.method static synthetic access$1100(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;Landroid/view/View;I)V
  .registers 3
  .prologue
  .line 49
    invoke-direct { p0, p1, p2 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->handleSetTileVisibility(Landroid/view/View;I)V
    return-void
.end method

.method static synthetic access$1200(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;)Landroid/view/ViewGroup;
  .registers 2
  .prologue
  .line 49
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mDetailContent:Landroid/view/ViewGroup;
    return-object v0
.end method

.method static synthetic access$1300(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Record;)V
  .registers 2
  .prologue
  .line 49
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->setDetailRecord(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Record;)V
    return-void
.end method

.method static synthetic access$1402(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;Z)Z
  .registers 2
  .prologue
  .line 49
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mClosingDetail:Z
    return p1
.end method

.method static synthetic access$1500(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;Z)V
  .registers 2
  .prologue
  .line 49
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->setGridContentVisibility(Z)V
    return-void
.end method

.method static synthetic access$300(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;)Z
  .registers 2
  .prologue
  .line 49
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mGridContentVisible:Z
    return v0
.end method

.method static synthetic access$400(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;Landroid/view/View;I)V
  .registers 3
  .prologue
  .line 49
    invoke-direct { p0, p1, p2 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->setTileVisibility(Landroid/view/View;I)V
    return-void
.end method

.method static synthetic access$500(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;ZLcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Record;)V
  .registers 3
  .prologue
  .line 49
    invoke-direct { p0, p1, p2 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->showDetail(ZLcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Record;)V
    return-void
.end method

.method static synthetic access$600(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;)Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Record;
  .registers 2
  .prologue
  .line 49
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mDetailRecord:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Record;
    return-object v0
.end method

.method static synthetic access$700(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;Z)V
  .registers 2
  .prologue
  .line 49
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->fireToggleStateChanged(Z)V
    return-void
.end method

.method static synthetic access$800(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;Z)V
  .registers 2
  .prologue
  .line 49
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->fireScanStateChanged(Z)V
    return-void
.end method

.method static synthetic access$900(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/QSTileHost;
  .registers 2
  .prologue
  .line 49
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mHost:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/QSTileHost;
    return-object v0
.end method

.method private addTile(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile",
      "<*>;)V"
    }
  .end annotation
  .registers 8
  .prologue
  .line 248
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;
    const/4 v1, 0
    invoke-direct { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;-><init>(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$1;)V
  .line 249
    iput-object p1, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;->tile:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;
  .line 250
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mContext:Landroid/content/Context;
    invoke-virtual { p1, v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->createTileView(Landroid/content/Context;)Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;
    move-result-object v1
    iput-object v1, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;->tileView:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;
  .line 251
    iget-object v1, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;->tileView:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;
    const/16 v2, 8
    invoke-virtual { v1, v2 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->setVisibility(I)V
  .line 252
    new-instance v1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$2;
    invoke-direct { v1, p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$2;-><init>(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;)V
  .line 288
    iget-object v2, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;->tile:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;
    invoke-virtual { v2, v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->setCallback(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Callback;)V
  .line 289
    new-instance v2, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$3;
    invoke-direct { v2, p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$3;-><init>(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;)V
  .line 295
    new-instance v3, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$4;
    invoke-direct { v3, p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$4;-><init>(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;)V
  .line 301
    new-instance v4, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$5;
    invoke-direct { v4, p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$5;-><init>(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;)V
  .line 308
    iget-object v5, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;->tileView:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;
    invoke-virtual { v5, v2, v3, v4 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->init(Landroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;Landroid/view/View$OnLongClickListener;)V
  .line 309
    iget-object v2, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;->tile:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mListening:Z
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->setListening(Z)V
  .line 310
    iget-object v2, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;->tile:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->getState()Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;
    move-result-object v2
    invoke-interface { v1, v2 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Callback;->onStateChanged(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;)V
  .line 311
    iget-object v1, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;->tile:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->refreshState()V
  .line 312
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mRecords:Ljava/util/ArrayList;
    invoke-virtual { v1, v0 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 314
    iget-object v0, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;->tileView:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->addView(Landroid/view/View;)V
  .line 315
    return-void
.end method

.method private static exactly(I)I
  .registers 2
  .prologue
  .line 447
    const/high16 v0, 0x40000000
    invoke-static { p0, v0 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v0
    return v0
.end method

.method private fireScanStateChanged(Z)V
  .registers 3
  .prologue
  .line 511
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mCallback:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Callback;
    if-eqz v0, :L0
  .line 512
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mCallback:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Callback;
    invoke-interface { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Callback;->onScanStateChanged(Z)V
  :L0
  .line 514
    return-void
.end method

.method private fireShowingDetail(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$DetailAdapter;)V
  .registers 3
  .prologue
  .line 499
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mCallback:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Callback;
    if-eqz v0, :L0
  .line 500
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mCallback:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Callback;
    invoke-interface { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Callback;->onShowingDetail(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$DetailAdapter;)V
  :L0
  .line 502
    return-void
.end method

.method private fireToggleStateChanged(Z)V
  .registers 3
  .prologue
  .line 505
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mCallback:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Callback;
    if-eqz v0, :L0
  .line 506
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mCallback:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Callback;
    invoke-interface { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Callback;->onToggleStateChanged(Z)V
  :L0
  .line 508
    return-void
.end method

.method private getColumnCount(I)I
  .registers 7
  .prologue
  .line 490
    const/4 v0, 0
  .line 491
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mRecords:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v2
    move v1, v0
  :L0
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L2
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;
  .line 492
    iget-object v3, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;->tileView:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->getVisibility()I
    move-result v3
    const/16 v4, 8
    if-eq v3, v4, :L0
  .line 493
    iget v0, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;->row:I
    if-ne v0, p1, :L3
    add-int/lit8 v0, v1, 1
  :L1
    move v1, v0
  .line 494
    goto :L0
  :L2
  .line 495
    return v1
  :L3
    move v0, v1
    goto :L1
.end method

.method private getRowTop(I)I
  .registers 5
  .prologue
  .line 484
    if-gtz p1, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mBrightnessView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v0
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mBrightnessPaddingTop:I
    add-int/2addr v0, v1
  :L0
  .line 485
    return v0
  :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mBrightnessView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v0
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mBrightnessPaddingTop:I
    add-int/2addr v0, v1
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mLargeCellHeight:I
    add-int/2addr v0, v1
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mDualTileUnderlap:I
    sub-int/2addr v0, v1
    add-int/lit8 v1, p1, -1
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mCellHeight:I
    mul-int/2addr v1, v2
    add-int/2addr v0, v1
    goto :L0
.end method

.method private handleSetTileVisibility(Landroid/view/View;I)V
  .registers 4
  .prologue
  .line 230
    invoke-virtual { p1 }, Landroid/view/View;->getVisibility()I
    move-result v0
    if-ne p2, v0, :L1
  :L0
  .line 232
    return-void
  :L1
  .line 231
    invoke-virtual { p1, p2 }, Landroid/view/View;->setVisibility(I)V
    goto :L0
.end method

.method private handleShowDetail(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Record;Z)V
  .registers 5
  .prologue
  .line 334
    instance-of v0, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;
    if-eqz v0, :L1
  .line 335
    check-cast p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;
    invoke-direct { p0, p1, p2 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->handleShowDetailTile(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;Z)V
  :L0
  .line 339
    return-void
  :L1
  .line 337
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->getWidth()I
    move-result v0
    const/4 v1, 0
    invoke-direct { p0, p1, p2, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->handleShowDetailImpl(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Record;ZII)V
    goto :L0
.end method

.method private handleShowDetailImpl(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Record;ZII)V
  .registers 11
  .prologue
    const/4 v3, 0
    const/4 v2, 1
    const/4 v0, 0
  .line 354
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mDetailRecord:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Record;
    if-eqz v1, :L2
    move v1, v2
  :L0
    if-ne v1, p2, :L3
  :L1
  .line 385
    return-void
  :L2
    move v1, v0
  .line 354
    goto :L0
  :L3
  .line 357
    if-eqz p2, :L9
  .line 358
    iget-object v1, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Record;->detailAdapter:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$DetailAdapter;
  .line 359
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mContext:Landroid/content/Context;
    iget-object v4, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Record;->detailView:Landroid/view/View;
    iget-object v5, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mDetailContent:Landroid/view/ViewGroup;
    invoke-interface { v1, v2, v4, v5 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$DetailAdapter;->createDetailView(Landroid/content/Context;Landroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    move-result-object v2
    iput-object v2, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Record;->detailView:Landroid/view/View;
  .line 360
    iget-object v2, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Record;->detailView:Landroid/view/View;
    if-nez v2, :L4
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "Must return detail view"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
  :L4
  .line 362
    invoke-interface { v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$DetailAdapter;->getSettingsIntent()Landroid/content/Intent;
    move-result-object v2
  .line 363
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mDetailSettingsButton:Landroid/widget/TextView;
    if-eqz v2, :L8
  :L5
    invoke-virtual { v4, v0 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 364
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mDetailSettingsButton:Landroid/widget/TextView;
    new-instance v4, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$6;
    invoke-direct { v4, p0, v2 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$6;-><init>(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;Landroid/content/Intent;)V
    invoke-virtual { v0, v4 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 371
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mDetailContent:Landroid/view/ViewGroup;
    invoke-virtual { v0 }, Landroid/view/ViewGroup;->removeAllViews()V
  .line 372
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mDetail:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->bringToFront()V
  .line 373
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mDetailContent:Landroid/view/ViewGroup;
    iget-object v2, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Record;->detailView:Landroid/view/View;
    invoke-virtual { v0, v2 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  .line 374
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->setDetailRecord(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Record;)V
  .line 375
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mHideGridContentWhenDone:Landroid/animation/AnimatorListenerAdapter;
    move-object v2, v1
  :L6
  .line 382
    const/16 v1, 32
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->sendAccessibilityEvent(I)V
  .line 383
    if-eqz p2, :L10
  :L7
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->fireShowingDetail(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$DetailAdapter;)V
  .line 384
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mClipper:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;
    invoke-virtual { v1, p3, p4, p2, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;->animateCircularClip(IIZLandroid/animation/Animator$AnimatorListener;)V
    goto :L1
  :L8
  .line 363
    const/16 v0, 8
    goto :L5
  :L9
  .line 377
    iput-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mClosingDetail:Z
  .line 378
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->setGridContentVisibility(Z)V
  .line 379
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mTeardownDetailWhenDone:Landroid/animation/AnimatorListenerAdapter;
  .line 380
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->fireScanStateChanged(Z)V
    move-object v0, v1
    move-object v2, v3
    goto :L6
  :L10
    move-object v2, v3
  .line 383
    goto :L7
.end method

.method private handleShowDetailTile(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;Z)V
  .registers 6
  .prologue
  .line 342
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mDetailRecord:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Record;
    if-eqz v0, :L2
    const/4 v0, 1
  :L0
    if-ne v0, p2, :L3
  :L1
  .line 351
    return-void
  :L2
  .line 342
    const/4 v0, 0
    goto :L0
  :L3
  .line 344
    if-eqz p2, :L4
  .line 345
    iget-object v0, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;->tile:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->getDetailAdapter()Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$DetailAdapter;
    move-result-object v0
    iput-object v0, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;->detailAdapter:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$DetailAdapter;
  .line 346
    iget-object v0, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;->detailAdapter:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$DetailAdapter;
    if-eqz v0, :L1
  :L4
  .line 348
    iget-object v0, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;->tileView:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->getLeft()I
    move-result v0
    iget-object v1, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;->tileView:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->getWidth()I
    move-result v1
    div-int/lit8 v1, v1, 2
    add-int/2addr v0, v1
  .line 349
    iget-object v1, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;->tileView:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->getTop()I
    move-result v1
    iget-object v2, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;->tileView:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->getHeight()I
    move-result v2
    div-int/lit8 v2, v2, 2
    add-int/2addr v1, v2
  .line 350
    invoke-direct { p0, p1, p2, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->handleShowDetailImpl(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Record;ZII)V
    goto :L1
.end method

.method private setDetailRecord(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Record;)V
  .registers 3
  .prologue
  .line 517
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mDetailRecord:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Record;
    if-ne p1, v0, :L1
  :L0
  .line 522
    return-void
  :L1
  .line 518
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mDetailRecord:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Record;
  .line 519
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mDetailRecord:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Record;
    instance-of v0, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;
    if-eqz v0, :L3
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mDetailRecord:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Record;
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;
    iget-boolean v0, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;->scanState:Z
    if-eqz v0, :L3
    const/4 v0, 1
  :L2
  .line 521
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->fireScanStateChanged(Z)V
    goto :L0
  :L3
  .line 519
    const/4 v0, 0
    goto :L2
.end method

.method private setGridContentVisibility(Z)V
  .registers 7
  .prologue
    const/4 v0, 0
  .line 388
    if-eqz p1, :L3
    move v1, v0
  :L0
    move v2, v0
  :L1
  .line 389
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mRecords:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-ge v2, v0, :L4
  .line 390
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mRecords:Ljava/util/ArrayList;
    invoke-virtual { v0, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;
  .line 391
    iget-object v3, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;->tileView:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->getVisibility()I
    move-result v3
    const/16 v4, 8
    if-eq v3, v4, :L2
  .line 392
    iget-object v0, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;->tileView:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->setVisibility(I)V
  :L2
  .line 389
    add-int/lit8 v0, v2, 1
    move v2, v0
    goto :L1
  :L3
  .line 388
    const/4 v1, 4
    goto :L0
  :L4
  .line 395
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mBrightnessView:Landroid/view/View;
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  .line 396
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mGridContentVisible:Z
  .line 397
    return-void
.end method

.method private setTileVisibility(Landroid/view/View;I)V
  .registers 6
  .prologue
  .line 226
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mHandler:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$H;
    const/4 v1, 2
    const/4 v2, 0
    invoke-virtual { v0, v1, p2, v2, p1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$H;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/os/Message;->sendToTarget()V
  .line 227
    return-void
.end method

.method private showDetail(ZLcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Record;)V
  .registers 7
  .prologue
    const/4 v1, 1
    const/4 v2, 0
  .line 222
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mHandler:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$H;
    if-eqz p1, :L1
    move v0, v1
  :L0
    invoke-virtual { v3, v1, v0, v2, p2 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$H;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/os/Message;->sendToTarget()V
  .line 223
    return-void
  :L1
    move v0, v2
  .line 222
    goto :L0
.end method

.method private updateDetailText()V
  .registers 3
  .prologue
  .line 120
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mDetailDoneButton:Landroid/widget/TextView;
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$string;->quick_settings_done:I
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(I)V
  .line 121
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mDetailSettingsButton:Landroid/widget/TextView;
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$string;->quick_settings_more_settings:I
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(I)V
  .line 122
    return-void
.end method

.method public closeDetail()V
  .registers 3
  .prologue
  .line 322
    const/4 v0, 0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mDetailRecord:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Record;
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->showDetail(ZLcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Record;)V
  .line 323
    return-void
.end method

.method public getGridHeight()I
  .registers 2
  .prologue
  .line 330
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mGridHeight:I
    return v0
.end method

.method public getHost()Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/QSTileHost;
  .registers 2
  .prologue
  .line 142
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mHost:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/QSTileHost;
    return-object v0
.end method

.method public isClosingDetail()Z
  .registers 2
  .prologue
  .line 326
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mClosingDetail:Z
    return v0
.end method

.method public isShowingDetail()Z
  .registers 2
  .prologue
  .line 318
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mDetailRecord:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Record;
    if-eqz v0, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
  .registers 5
  .prologue
  .line 167
    invoke-super { p0, p1 }, Landroid/view/ViewGroup;->onConfigurationChanged(Landroid/content/res/Configuration;)V
  .line 168
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mDetailDoneButton:Landroid/widget/TextView;
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->qs_detail_button_text_size:I
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/FontSizeUtils;->updateFontSize(Landroid/widget/TextView;I)V
  .line 169
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mDetailSettingsButton:Landroid/widget/TextView;
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->qs_detail_button_text_size:I
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/FontSizeUtils;->updateFontSize(Landroid/widget/TextView;I)V
  .line 173
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mRecords:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v2
  .line 174
    const/4 v0, 0
    move v1, v0
  :L0
    if-ge v1, v2, :L2
  .line 175
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mRecords:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;
    iget-object v0, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;->detailView:Landroid/view/View;
  .line 176
    if-eqz v0, :L1
  .line 177
    invoke-virtual { v0, p1 }, Landroid/view/View;->dispatchConfigurationChanged(Landroid/content/res/Configuration;)V
  :L1
  .line 174
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L2
  .line 180
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mFooter:Lcom/techno/technoui/themes/lollipop/panel/qs/QSFooter;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSFooter;->onConfigurationChanged()V
  .line 181
    return-void
.end method

.method protected onLayout(ZIIII)V
  .registers 15
  .prologue
    const/4 v0, 1
    const/4 v2, 0
  .line 452
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->getWidth()I
    move-result v5
  .line 453
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mBrightnessView:Landroid/view/View;
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mBrightnessPaddingTop:I
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mBrightnessView:Landroid/view/View;
  .line 454
    invoke-virtual { v4 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v4
    iget v6, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mBrightnessPaddingTop:I
    iget-object v7, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mBrightnessView:Landroid/view/View;
  .line 455
    invoke-virtual { v7 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v7
    add-int/2addr v6, v7
  .line 453
    invoke-virtual { v1, v2, v3, v4, v6 }, Landroid/view/View;->layout(IIII)V
  .line 456
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->getLayoutDirection()I
    move-result v1
    if-ne v1, v0, :L4
    move v1, v0
  :L0
  .line 457
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mRecords:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v6
  :L1
    invoke-interface { v6 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L7
    invoke-interface { v6 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;
  .line 458
    iget-object v3, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;->tileView:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->getVisibility()I
    move-result v3
    const/16 v4, 8
    if-eq v3, v4, :L1
  .line 459
    iget v3, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;->row:I
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->getColumnCount(I)I
    move-result v4
  .line 460
    iget v3, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;->row:I
    if-nez v3, :L5
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mLargeCellWidth:I
  :L2
  .line 461
    mul-int v7, v3, v4
    sub-int v7, v5, v7
    add-int/lit8 v4, v4, 1
    div-int v4, v7, v4
  .line 462
    iget v7, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;->col:I
    mul-int/2addr v3, v7
    iget v7, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;->col:I
    add-int/lit8 v7, v7, 1
    mul-int/2addr v4, v7
    add-int/2addr v4, v3
  .line 463
    iget v3, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;->row:I
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->getRowTop(I)I
    move-result v7
  .line 465
    iget-object v3, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;->tileView:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->getMeasuredWidth()I
    move-result v8
  .line 466
    if-eqz v1, :L6
  .line 467
    sub-int v3, v5, v4
  .line 468
    sub-int v4, v3, v8
  :L3
  .line 472
    iget-object v8, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;->tileView:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;
    iget-object v0, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;->tileView:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->getMeasuredHeight()I
    move-result v0
    add-int/2addr v0, v7
    invoke-virtual { v8, v4, v7, v3, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->layout(IIII)V
    goto :L1
  :L4
    move v1, v2
  .line 456
    goto :L0
  :L5
  .line 460
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mCellWidth:I
    goto :L2
  :L6
  .line 470
    add-int v3, v4, v8
    goto :L3
  :L7
  .line 474
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mDetail:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->getMeasuredHeight()I
    move-result v1
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(II)I
    move-result v0
  .line 475
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mDetail:Landroid/view/View;
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mDetail:Landroid/view/View;
    invoke-virtual { v3 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v3
    invoke-virtual { v1, v2, v2, v3, v0 }, Landroid/view/View;->layout(IIII)V
  .line 476
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mFooter:Lcom/techno/technoui/themes/lollipop/panel/qs/QSFooter;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSFooter;->hasFooter()Z
    move-result v0
    if-eqz v0, :L8
  .line 477
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mFooter:Lcom/techno/technoui/themes/lollipop/panel/qs/QSFooter;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSFooter;->getView()Landroid/view/View;
    move-result-object v0
  .line 478
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->getMeasuredHeight()I
    move-result v1
    invoke-virtual { v0 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v3
    sub-int/2addr v1, v3
  .line 479
    invoke-virtual { v0 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v3
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->getMeasuredHeight()I
    move-result v4
  .line 478
    invoke-virtual { v0, v2, v1, v3, v4 }, Landroid/view/View;->layout(IIII)V
  :L8
  .line 481
    return-void
.end method

.method protected onMeasure(II)V
  .registers 15
  .prologue
    const/16 v11, 8
    const/4 v5, -1
    const/4 v2, 0
  .line 401
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v8
  .line 402
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mBrightnessView:Landroid/view/View;
    invoke-static { v8 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->exactly(I)I
    move-result v1
    invoke-virtual { v0, v1, v2 }, Landroid/view/View;->measure(II)V
  .line 403
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mBrightnessView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v0
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mBrightnessPaddingTop:I
    add-int v7, v0, v1
  .line 404
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mFooter:Lcom/techno/technoui/themes/lollipop/panel/qs/QSFooter;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSFooter;->getView()Landroid/view/View;
    move-result-object v0
    invoke-static { v8 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->exactly(I)I
    move-result v1
    invoke-virtual { v0, v1, v2 }, Landroid/view/View;->measure(II)V
  .line 409
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mRecords:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v9
    move v1, v2
    move v3, v2
    move v4, v5
    move v6, v5
  :L0
    invoke-interface { v9 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L4
    invoke-interface { v9 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;
  .line 410
    iget-object v10, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;->tileView:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;
    invoke-virtual { v10 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->getVisibility()I
    move-result v10
    if-eq v10, v11, :L0
  .line 413
    if-eq v6, v5, :L1
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mColumns:I
    add-int/lit8 v3, v3, -1
    if-eq v4, v3, :L1
    iget-object v3, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;->tile:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->supportsDualTargets()Z
    move-result v3
    if-eq v1, v3, :L3
  :L1
  .line 414
    add-int/lit8 v6, v6, 1
  .line 416
    iget-object v1, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;->tile:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->supportsDualTargets()Z
    move-result v1
    move v4, v2
  :L2
  .line 420
    iput v6, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;->row:I
  .line 421
    iput v4, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;->col:I
  .line 422
    add-int/lit8 v0, v6, 1
    move v3, v0
  .line 423
    goto :L0
  :L3
  .line 418
    add-int/lit8 v4, v4, 1
    goto :L2
  :L4
  .line 425
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mRecords:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v5
  :L5
    invoke-interface { v5 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L11
    invoke-interface { v5 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;
  .line 426
    iget-object v1, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;->tileView:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;
    iget-object v4, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;->tile:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;
    invoke-virtual { v4 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->supportsDualTargets()Z
    move-result v4
    invoke-virtual { v1, v4 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->setDual(Z)Z
    move-result v1
    if-eqz v1, :L6
  .line 427
    iget-object v1, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;->tileView:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;
    iget-object v4, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;->tile:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;
    invoke-virtual { v4 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->getState()Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;
    move-result-object v4
    invoke-virtual { v1, v4 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->handleStateChanged(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;)V
  :L6
  .line 429
    iget-object v1, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;->tileView:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->getVisibility()I
    move-result v1
    if-eq v1, v11, :L5
  .line 430
    iget v1, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;->row:I
    if-nez v1, :L9
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mLargeCellWidth:I
  :L7
  .line 431
    iget v4, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;->row:I
    if-nez v4, :L10
    iget v4, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mLargeCellHeight:I
  :L8
  .line 432
    iget-object v0, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;->tileView:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;
    invoke-static { v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->exactly(I)I
    move-result v1
    invoke-static { v4 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->exactly(I)I
    move-result v4
    invoke-virtual { v0, v1, v4 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->measure(II)V
    goto :L5
  :L9
  .line 430
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mCellWidth:I
    goto :L7
  :L10
  .line 431
    iget v4, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mCellHeight:I
    goto :L8
  :L11
  .line 434
    if-nez v3, :L15
    move v0, v7
  :L12
  .line 435
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mFooter:Lcom/techno/technoui/themes/lollipop/panel/qs/QSFooter;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSFooter;->hasFooter()Z
    move-result v1
    if-eqz v1, :L13
  .line 436
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mFooter:Lcom/techno/technoui/themes/lollipop/panel/qs/QSFooter;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSFooter;->getView()Landroid/view/View;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v1
    add-int/2addr v0, v1
  :L13
  .line 438
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mDetail:Landroid/view/View;
    invoke-static { v8 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->exactly(I)I
    move-result v3
    invoke-virtual { v1, v3, v2 }, Landroid/view/View;->measure(II)V
  .line 439
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mDetail:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v1
    if-ge v1, v0, :L14
  .line 440
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mDetail:Landroid/view/View;
    invoke-static { v8 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->exactly(I)I
    move-result v2
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->exactly(I)I
    move-result v3
    invoke-virtual { v1, v2, v3 }, Landroid/view/View;->measure(II)V
  :L14
  .line 442
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mGridHeight:I
  .line 443
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mDetail:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v1
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(II)I
    move-result v0
    invoke-virtual { p0, v8, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->setMeasuredDimension(II)V
  .line 444
    return-void
  :L15
  .line 434
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->getRowTop(I)I
    move-result v0
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mPanelPaddingBottom:I
    add-int/2addr v0, v1
    goto :L12
.end method

.method public refreshAllTiles()V
  .registers 3
  .prologue
  .line 209
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mRecords:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;
  .line 210
    iget-object v0, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;->tile:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->refreshState()V
    goto :L0
  :L1
  .line 212
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mFooter:Lcom/techno/technoui/themes/lollipop/panel/qs/QSFooter;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSFooter;->refreshState()V
  .line 213
    return-void
.end method

.method public setBrightnessMirror(Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BrightnessMirrorController;)V
  .registers 5
  .prologue
  .line 125
    invoke-super { p0 }, Landroid/view/ViewGroup;->onFinishInflate()V
  .line 126
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->brightness_slider:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
  .line 127
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BrightnessMirrorController;->getMirror()Landroid/view/View;
    move-result-object v1
    sget v2, Lcom/techno/technoui/themes/lollipop/panel/R$id;->brightness_slider:I
    invoke-virtual { v1, v2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
  .line 128
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->setMirror(Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;)V
  .line 129
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->setMirrorController(Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BrightnessMirrorController;)V
  .line 130
    return-void
.end method

.method public setCallback(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Callback;)V
  .registers 2
  .prologue
  .line 133
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mCallback:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Callback;
  .line 134
    return-void
.end method

.method public setExpanded(Z)V
  .registers 3
  .prologue
  .line 184
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mExpanded:Z
    if-ne v0, p1, :L1
  :L0
  .line 189
    return-void
  :L1
  .line 185
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mExpanded:Z
  .line 186
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mExpanded:Z
    if-nez v0, :L0
  .line 187
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->closeDetail()V
    goto :L0
.end method

.method public setHost(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/QSTileHost;)V
  .registers 3
  .prologue
  .line 137
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mHost:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/QSTileHost;
  .line 138
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mFooter:Lcom/techno/technoui/themes/lollipop/panel/qs/QSFooter;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSFooter;->setHost(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/QSTileHost;)V
  .line 139
    return-void
.end method

.method public setListening(Z)V
  .registers 5
  .prologue
  .line 192
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mListening:Z
    if-ne v0, p1, :L1
  :L0
  .line 206
    return-void
  :L1
  .line 193
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mListening:Z
  .line 194
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mRecords:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L2
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L3
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;
  .line 195
    iget-object v0, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;->tile:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;
    iget-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mListening:Z
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->setListening(Z)V
    goto :L2
  :L3
  .line 197
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mFooter:Lcom/techno/technoui/themes/lollipop/panel/qs/QSFooter;
    iget-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mListening:Z
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSFooter;->setListening(Z)V
  .line 198
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mListening:Z
    if-eqz v0, :L4
  .line 199
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->refreshAllTiles()V
  :L4
  .line 201
    if-eqz p1, :L5
  .line 202
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mBrightnessController:Lcom/techno/technoui/themes/lollipop/panel/settings/BrightnessController;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/settings/BrightnessController;->registerCallbacks()V
    goto :L0
  :L5
  .line 204
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mBrightnessController:Lcom/techno/technoui/themes/lollipop/panel/settings/BrightnessController;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/settings/BrightnessController;->unregisterCallbacks()V
    goto :L0
.end method

.method public setTiles(Ljava/util/Collection;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Collection",
      "<",
      "Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile",
      "<*>;>;)V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 235
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mRecords:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;
  .line 236
    iget-object v0, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;->tileView:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->removeView(Landroid/view/View;)V
    goto :L0
  :L1
  .line 238
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mRecords:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  .line 239
    invoke-interface { p1 }, Ljava/util/Collection;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L2
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L3
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;
  .line 240
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->addTile(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;)V
    goto :L2
  :L3
  .line 242
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->isShowingDetail()Z
    move-result v0
    if-eqz v0, :L4
  .line 243
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mDetail:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->bringToFront()V
  :L4
  .line 245
    return-void
.end method

.method public showDetailAdapter(ZLcom/techno/technoui/themes/lollipop/panel/qs/QSTile$DetailAdapter;)V
  .registers 5
  .prologue
  .line 216
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Record;
    const/4 v1, 0
    invoke-direct { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Record;-><init>(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$1;)V
  .line 217
    iput-object p2, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Record;->detailAdapter:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$DetailAdapter;
  .line 218
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->showDetail(ZLcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Record;)V
  .line 219
    return-void
.end method

.method public updateResources()V
  .registers 5
  .prologue
    const v3, 1067030938
  .line 146
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mContext:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
  .line 147
    const/4 v1, 1
    sget v2, Lcom/techno/technoui/themes/lollipop/panel/R$integer;->quick_settings_num_columns:I
    invoke-virtual { v0, v2 }, Landroid/content/res/Resources;->getInteger(I)I
    move-result v2
    invoke-static { v1, v2 }, Ljava/lang/Math;->max(II)I
    move-result v1
  .line 148
    sget v2, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->qs_tile_height:I
    invoke-virtual { v0, v2 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v2
    iput v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mCellHeight:I
  .line 149
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mCellHeight:I
    int-to-float v2, v2
    mul-float/2addr v2, v3
    float-to-int v2, v2
    iput v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mCellWidth:I
  .line 150
    sget v2, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->qs_dual_tile_height:I
    invoke-virtual { v0, v2 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v2
    iput v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mLargeCellHeight:I
  .line 151
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mLargeCellHeight:I
    int-to-float v2, v2
    mul-float/2addr v2, v3
    float-to-int v2, v2
    iput v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mLargeCellWidth:I
  .line 152
    sget v2, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->qs_panel_padding_bottom:I
    invoke-virtual { v0, v2 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v2
    iput v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mPanelPaddingBottom:I
  .line 153
    sget v2, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->qs_dual_tile_padding_vertical:I
    invoke-virtual { v0, v2 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v2
    iput v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mDualTileUnderlap:I
  .line 154
    sget v2, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->qs_brightness_padding_top:I
    invoke-virtual { v0, v2 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mBrightnessPaddingTop:I
  .line 155
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mColumns:I
    if-eq v0, v1, :L0
  .line 156
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mColumns:I
  .line 157
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->postInvalidate()V
  :L0
  .line 159
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->mListening:Z
    if-eqz v0, :L1
  .line 160
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->refreshAllTiles()V
  :L1
  .line 162
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->updateDetailText()V
  .line 163
    return-void
.end method
