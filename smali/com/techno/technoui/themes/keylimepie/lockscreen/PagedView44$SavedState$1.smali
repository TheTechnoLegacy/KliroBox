.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$SavedState$1;
.super Ljava/lang/Object;
.implements Landroid/os/Parcelable$Creator;
.source "PagedView44.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$SavedState;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Landroid/os/Parcelable$Creator",
    "<",
    "Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$SavedState;",
    ">;"
  }
.end annotation

.method constructor <init>()V
  .registers 1
  .prologue
  .line 1894
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public createFromParcel(Landroid/os/Parcel;)Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$SavedState;
  .registers 4
  .prologue
  .line 1896
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$SavedState;
    const/4 v1, 0
    invoke-direct { v0, p1, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$SavedState;-><init>(Landroid/os/Parcel;Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$1;)V
    return-object v0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
  .registers 3
  .prologue
  .line 1894
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$SavedState$1;->createFromParcel(Landroid/os/Parcel;)Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$SavedState;
    move-result-object v0
    return-object v0
.end method

.method public newArray(I)[Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$SavedState;
  .registers 3
  .prologue
  .line 1900
    new-array v0, p1, [Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$SavedState;
    return-object v0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
  .registers 3
  .prologue
  .line 1894
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$SavedState$1;->newArray(I)[Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$SavedState;
    move-result-object v0
    return-object v0
.end method
