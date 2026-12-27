.class public Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView$Chk;
.super Ljava/lang/Object;
.source "IcsSettingsView.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# instance fields
.field final v:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;


# direct methods
.method constructor <init>(Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView$Chk;->v:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 1

    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView$Chk;->v:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;

    invoke-virtual {v0, p2}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->setAuto(Z)V

    return-void
.end method
