.class public Lcom/techno/technoui/themes/keylimepie/statusbar/KkTickerView;
.super Landroid/widget/TextSwitcher;
.source "JbTickerView.java"


# instance fields
.field private ticker:Lcom/techno/technoui/themes/keylimepie/statusbar/KkTicker;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .prologue
    .line 11
    invoke-direct {p0, p1}, Landroid/widget/TextSwitcher;-><init>(Landroid/content/Context;)V

    .line 12
    return-void
.end method


# virtual methods
.method protected onSizeChanged(IIII)V
    .locals 1

    .prologue
    .line 16
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/TextSwitcher;->onSizeChanged(IIII)V

    .line 17
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/statusbar/KkTickerView;->ticker:Lcom/techno/technoui/themes/keylimepie/statusbar/KkTicker;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/statusbar/KkTickerView;->ticker:Lcom/techno/technoui/themes/keylimepie/statusbar/KkTicker;

    invoke-virtual {v0}, Lcom/techno/technoui/themes/keylimepie/statusbar/KkTicker;->reflowText()V

    .line 18
    :cond_0
    return-void
.end method

.method public setTicker(Lcom/techno/technoui/themes/keylimepie/statusbar/KkTicker;)V
    .locals 0

    .prologue
    .line 21
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/statusbar/KkTickerView;->ticker:Lcom/techno/technoui/themes/keylimepie/statusbar/KkTicker;

    .line 22
    return-void
.end method
