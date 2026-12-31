.class public Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SavedState;
.super Landroid/view/View$BaseSavedState;
.source "KeyguardHostView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "SavedState"
.end annotation

.field public final static CREATOR:Landroid/os/Parcelable$Creator;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroid/os/Parcelable$Creator",
      "<",
      "Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SavedState;",
      ">;"
    }
  .end annotation
.end field

.field appWidgetToShow:I

.field transportState:I

.method static constructor <clinit>()V
  .registers 1
  .prologue
  .line 679
    new-instance v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SavedState$1;
    invoke-direct { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SavedState$1;-><init>()V
    sput-object v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SavedState;->CREATOR:Landroid/os/Parcelable$Creator;
    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
  .registers 3
  .prologue
  .line 667
    invoke-direct { p0, p1 }, Landroid/view/View$BaseSavedState;-><init>(Landroid/os/Parcel;)V
  .line 660
    const/4 v0, 0
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SavedState;->appWidgetToShow:I
  .line 668
    invoke-virtual { p1 }, Landroid/os/Parcel;->readInt()I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SavedState;->transportState:I
  .line 669
    invoke-virtual { p1 }, Landroid/os/Parcel;->readInt()I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SavedState;->appWidgetToShow:I
  .line 670
    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$1;)V
  .registers 3
  .prologue
  .line 658
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SavedState;-><init>(Landroid/os/Parcel;)V
    return-void
.end method

.method constructor <init>(Landroid/os/Parcelable;)V
  .registers 3
  .prologue
  .line 663
    invoke-direct { p0, p1 }, Landroid/view/View$BaseSavedState;-><init>(Landroid/os/Parcelable;)V
  .line 660
    const/4 v0, 0
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SavedState;->appWidgetToShow:I
  .line 664
    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
  .registers 4
  .prologue
  .line 674
    invoke-super { p0, p1, p2 }, Landroid/view/View$BaseSavedState;->writeToParcel(Landroid/os/Parcel;I)V
  .line 675
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SavedState;->transportState:I
    invoke-virtual { p1, v0 }, Landroid/os/Parcel;->writeInt(I)V
  .line 676
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SavedState;->appWidgetToShow:I
    invoke-virtual { p1, v0 }, Landroid/os/Parcel;->writeInt(I)V
  .line 677
    return-void
.end method
