.class public Lcom/techno/technoui/themes/gingerbread/statusbar/GbSignalCluster$2;
.super Landroid/telephony/PhoneStateListener;
.source "JbSignalCluster.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/techno/technoui/themes/gingerbread/statusbar/GbSignalCluster;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/GbSignalCluster;


# direct methods
.method constructor <init>(Lcom/techno/technoui/themes/gingerbread/statusbar/GbSignalCluster;)V
    .locals 0

    .prologue
    .line 315
    iput-object p1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/GbSignalCluster$2;->this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/GbSignalCluster;

    invoke-direct {p0}, Landroid/telephony/PhoneStateListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onDataActivity(I)V
    .locals 1

    .prologue
    .line 329
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/GbSignalCluster$2;->this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/GbSignalCluster;

    invoke-static {v0, p1}, Lcom/techno/technoui/themes/gingerbread/statusbar/GbSignalCluster;->access$802(Lcom/techno/technoui/themes/gingerbread/statusbar/GbSignalCluster;I)I

    .line 330
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/GbSignalCluster$2;->this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/GbSignalCluster;

    invoke-static {v0}, Lcom/techno/technoui/themes/gingerbread/statusbar/GbSignalCluster;->access$300(Lcom/techno/technoui/themes/gingerbread/statusbar/GbSignalCluster;)V

    .line 331
    return-void
.end method

.method public onDataConnectionStateChanged(II)V
    .locals 1

    .prologue
    .line 324
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/GbSignalCluster$2;->this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/GbSignalCluster;

    invoke-static {v0}, Lcom/techno/technoui/themes/gingerbread/statusbar/GbSignalCluster;->access$300(Lcom/techno/technoui/themes/gingerbread/statusbar/GbSignalCluster;)V

    .line 325
    return-void
.end method

.method public onSignalStrengthsChanged(Landroid/telephony/SignalStrength;)V
    .locals 2

    .prologue
    .line 318
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/GbSignalCluster$2;->this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/GbSignalCluster;

    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/GbSignalCluster$2;->this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/GbSignalCluster;

    invoke-static {v1, p1}, Lcom/techno/technoui/themes/gingerbread/statusbar/GbSignalCluster;->access$700(Lcom/techno/technoui/themes/gingerbread/statusbar/GbSignalCluster;Landroid/telephony/SignalStrength;)I

    move-result v1

    invoke-static {v0, v1}, Lcom/techno/technoui/themes/gingerbread/statusbar/GbSignalCluster;->access$602(Lcom/techno/technoui/themes/gingerbread/statusbar/GbSignalCluster;I)I

    .line 319
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/GbSignalCluster$2;->this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/GbSignalCluster;

    invoke-static {v0}, Lcom/techno/technoui/themes/gingerbread/statusbar/GbSignalCluster;->access$300(Lcom/techno/technoui/themes/gingerbread/statusbar/GbSignalCluster;)V

    .line 320
    return-void
.end method
