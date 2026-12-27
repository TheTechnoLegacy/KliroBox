.class public Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView$Act;
.super Ljava/lang/Object;
.source "IcsSettingsView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field final k:I

.field final v:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;


# direct methods
.method constructor <init>(Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView$Act;->v:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;

    iput p2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView$Act;->k:I

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView$Act;->v:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;

    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView$Act;->k:I

    invoke-virtual {v0, v1}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->act(I)V

    return-void
.end method
