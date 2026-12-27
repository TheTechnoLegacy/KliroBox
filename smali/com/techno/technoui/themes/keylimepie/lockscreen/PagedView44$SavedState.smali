.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$SavedState;
.super Landroid/view/View$BaseSavedState;
.source "PagedView44.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "SavedState"
.end annotation

.field public final static CREATOR:Landroid/os/Parcelable$Creator;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroid/os/Parcelable$Creator",
      "<",
      "Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$SavedState;",
      ">;"
    }
  .end annotation
.end field

.field currentPage:I

.method static constructor <clinit>()V
  .registers 1
  .prologue
  .line 1893
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$SavedState$1;
    invoke-direct { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$SavedState$1;-><init>()V
    sput-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$SavedState;->CREATOR:Landroid/os/Parcelable$Creator;
    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
  .registers 3
  .prologue
  .line 1883
    invoke-direct { p0, p1 }, Landroid/view/View$BaseSavedState;-><init>(Landroid/os/Parcel;)V
  .line 1876
    const/4 v0, -1
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$SavedState;->currentPage:I
  .line 1884
    invoke-virtual { p1 }, Landroid/os/Parcel;->readInt()I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$SavedState;->currentPage:I
  .line 1885
    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$1;)V
  .registers 3
  .prologue
  .line 1875
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$SavedState;-><init>(Landroid/os/Parcel;)V
    return-void
.end method

.method constructor <init>(Landroid/os/Parcelable;)V
  .registers 3
  .prologue
  .line 1879
    invoke-direct { p0, p1 }, Landroid/view/View$BaseSavedState;-><init>(Landroid/os/Parcelable;)V
  .line 1876
    const/4 v0, -1
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$SavedState;->currentPage:I
  .line 1880
    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
  .registers 4
  .prologue
  .line 1889
    invoke-super { p0, p1, p2 }, Landroid/view/View$BaseSavedState;->writeToParcel(Landroid/os/Parcel;I)V
  .line 1890
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$SavedState;->currentPage:I
    invoke-virtual { p1, v0 }, Landroid/os/Parcel;->writeInt(I)V
  .line 1891
    return-void
.end method
